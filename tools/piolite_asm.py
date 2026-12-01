#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""Assembler for piolite programs.

Run it on a file to see the machine words:

    python3 tools/piolite_asm.py programs/uart_tx.asm

Source format, one instruction per line (see programs/README.md for the full list):

    ; comment
    .program uart_tx          ; optional name
    .define  BITS 8           ; a named number, usable in any expression
    .config  pin0 lsb         ; pin and shift setup applied before the program starts
    .init    set pin1, 0      ; an instruction to execute once before the program starts
    start:                    ; a label
        pull
        set pin0, 0   [6]     ; [n] waits n extra clocks after the instruction
        jmp x-- start side 1  ; side 0|1 sets pin1 at the same time
"""

import ast
import keyword
import operator
import re
import sys
from dataclasses import dataclass, field

MAX_WORDS = 8          # program slots in the chip
MAX_DELAY = 7
JMP0 = 0x000           # "jmp 0", used to fill unused slots

CONDITIONS = {"!x": 1, "x--": 2, "pin": 3}
CFG_FLAGS = {"pin0": 1, "pin1": 2, "opendrain": 4, "lsb": 8, "msb": 0}
MNEMONICS = {"nop", "jmp", "set", "out", "in", "pull", "push"}

_OPS = {
    ast.Add: operator.add, ast.Sub: operator.sub, ast.Mult: operator.mul,
    ast.FloorDiv: operator.floordiv, ast.LShift: operator.lshift,
    ast.RShift: operator.rshift, ast.BitOr: operator.or_, ast.BitAnd: operator.and_,
}


class AsmError(Exception):
    pass


@dataclass
class Program:
    name: str
    words: list                                   # 12-bit instruction words
    init: list = field(default_factory=list)      # 7-bit ops to execute before RUN
    cfg: int = 0                                  # value for "set cfg" before RUN
    defines: dict = field(default_factory=dict)
    labels: dict = field(default_factory=dict)
    source: list = field(default_factory=list)    # source text of each word
    init_source: list = field(default_factory=list)

    def padded(self, n=MAX_WORDS):
        """All n slots, unused ones filled with "jmp 0" so nothing is left undefined."""
        return self.words + [JMP0] * (n - len(self.words))

    def cfg_names(self):
        names = [k for k, v in CFG_FLAGS.items() if v and self.cfg & v]
        return " ".join(names) if names else "none"

    def listing(self):
        out = [f"{self.name}: {len(self.words)} of {MAX_WORDS} words", "  addr  word  source"]
        by_addr = {}
        for label, addr in self.labels.items():
            by_addr.setdefault(addr, []).append(label)
        for addr, (word, text) in enumerate(zip(self.words, self.source)):
            for label in by_addr.get(addr, []):
                out.append(f"              {label}:")
            out.append(f"  {addr}     {word:03X}       {text}")
        for op, text in zip(self.init, self.init_source):
            out.append(f"  before run: execute {op:02X}   ({text})")
        out.append(f"  before run: execute {0x50 | self.cfg:02X}   (set cfg: {self.cfg_names()})")
        out.append("  hex: " + " ".join(f"{w:03X}" for w in self.words))
        return "\n".join(out)


def _evaluate(expr, names, where):
    """A number, a name, or simple arithmetic on them."""
    try:
        tree = ast.parse(expr.strip(), mode="eval")
    except SyntaxError:
        raise AsmError(f"{where}: cannot read '{expr.strip()}' as a number or expression") from None

    def ev(node):
        if isinstance(node, ast.Expression):
            return ev(node.body)
        if isinstance(node, ast.Constant) and type(node.value) is int:
            return node.value
        if isinstance(node, ast.Name):
            if node.id in names:
                return names[node.id]
            raise AsmError(f"{where}: unknown name '{node.id}'")
        if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
            return -ev(node.operand)
        if isinstance(node, ast.BinOp) and type(node.op) in _OPS:
            return _OPS[type(node.op)](ev(node.left), ev(node.right))
        raise AsmError(f"{where}: unsupported expression '{expr.strip()}'")

    return ev(tree)


def _in_range(value, low, high, what, where):
    if not low <= value <= high:
        raise AsmError(f"{where}: {what} must be {low}..{high}, got {value}")
    return value


def _encode_op(text, names, where):
    """Encode the instruction part (no side-set, no delay) to its 7-bit op."""
    parts = text.split(None, 1)
    mnem = parts[0].lower()
    rest = parts[1] if len(parts) > 1 else ""
    args = [a.strip() for a in rest.split(",") if a.strip()]

    def want(n):
        if len(args) != n:
            raise AsmError(f"{where}: '{mnem}' takes {n} operand(s), got {len(args)}: '{text}'")

    if mnem == "nop":
        want(0)
        return 0x60
    if mnem == "pull":
        want(0)
        return 0x73
    if mnem == "push":
        want(0)
        return 0x74
    if mnem == "out":
        if len(args) == 2 and args[1] == "1":
            args.pop()
        want(1)
        dest = args[0].lower()
        if dest == "pins":
            return 0x70
        if dest == "x":
            return 0x71
        raise AsmError(f"{where}: 'out' goes to 'pins' or 'x', not '{args[0]}'")
    if mnem == "in":
        if len(args) == 2 and args[1] == "1":
            args.pop()
        want(1)
        if args[0].lower() != "pins":
            raise AsmError(f"{where}: 'in' reads 'pins', not '{args[0]}'")
        return 0x72
    if mnem == "set":
        want(2)
        dest = args[0].lower()
        if dest == "x":
            return 0x40 | _in_range(_evaluate(args[1], names, where), 0, 15, "set x value", where)
        if dest == "cfg":
            flags = dict(names, **CFG_FLAGS)
            return 0x50 | _in_range(_evaluate(args[1], flags, where), 0, 15, "set cfg value", where)
        if dest == "pin0":
            return 0x64 | _in_range(_evaluate(args[1], names, where), 0, 1, "pin value", where)
        if dest == "pin1":
            return 0x68 | (_in_range(_evaluate(args[1], names, where), 0, 1, "pin value", where) << 1)
        if dest == "pins":
            return 0x6C | _in_range(_evaluate(args[1], names, where), 0, 3, "pins value", where)
        raise AsmError(f"{where}: 'set' targets x, pin0, pin1, pins or cfg, not '{args[0]}'")
    if mnem == "jmp":
        # "jmp target", "jmp !x target", "jmp x-- target", "jmp pin target" (comma optional)
        tokens = rest.replace(",", " ").split()
        if len(tokens) == 1:
            cond, target = 0, tokens[0]
        elif len(tokens) == 2 and tokens[0].lower() in CONDITIONS:
            cond, target = CONDITIONS[tokens[0].lower()], tokens[1]
        else:
            raise AsmError(f"{where}: expected 'jmp [!x | x-- | pin] target', got '{text}'")
        addr = _in_range(_evaluate(target, names, where), 0, MAX_WORDS - 1, "jump target", where)
        return (cond << 4) | addr
    raise AsmError(f"{where}: unknown instruction '{parts[0]}'")


def _split_instruction(text, names, where):
    """Pull the optional "[delay]" and "side n" off an instruction line."""
    delay, side = 0, None
    m = re.search(r"\[([^\]]*)\]", text)
    if m:
        delay = _in_range(_evaluate(m.group(1), names, where), 0, MAX_DELAY, "delay", where)
        text = text[:m.start()] + " " + text[m.end():]
    m = re.search(r"\bside\s+(\S+)", text, re.IGNORECASE)
    if m:
        side = _in_range(_evaluate(m.group(1), names, where), 0, 1, "side value", where)
        text = text[:m.start()] + " " + text[m.end():]
    return text.strip(), side, delay


def assemble(text, name="program", filename="<text>"):
    defines, labels = {}, {}
    instructions, inits, config = [], [], []

    # pass 1: find labels, directives and instruction lines
    for number, raw in enumerate(text.splitlines(), 1):
        where = f"{filename}:{number}"
        line = raw.split(";", 1)[0].strip()
        while True:                                   # labels, possibly followed by code
            m = re.match(r"^([A-Za-z_]\w*)\s*:\s*(.*)$", line)
            if not m:
                break
            label = m.group(1)
            if label.lower() in MNEMONICS or keyword.iskeyword(label) or label in CFG_FLAGS:
                raise AsmError(f"{where}: '{label}' cannot be used as a label name")
            if label in labels or label in defines:
                raise AsmError(f"{where}: name '{label}' is already defined")
            labels[label] = len(instructions)
            line = m.group(2).strip()
        if not line:
            continue
        if line.startswith("."):
            parts = line.split(None, 1)
            directive, rest = parts[0].lower(), (parts[1] if len(parts) > 1 else "")
            if directive == ".program":
                name = rest.strip() or name
            elif directive == ".define":
                bits = rest.split(None, 1)
                if len(bits) != 2 or not re.match(r"^[A-Za-z_]\w*$", bits[0]):
                    raise AsmError(f"{where}: expected '.define NAME value'")
                if bits[0] in defines or bits[0] in labels:
                    raise AsmError(f"{where}: name '{bits[0]}' is already defined")
                defines[bits[0]] = _evaluate(bits[1], defines, where)
            elif directive == ".config":
                for flag in re.split(r"[\s,|]+", rest.strip().lower()):
                    if flag and flag not in CFG_FLAGS:
                        raise AsmError(f"{where}: unknown .config flag '{flag}' "
                                       f"(use {', '.join(CFG_FLAGS)})")
                    if flag:
                        config.append(flag)
            elif directive == ".init":
                inits.append((rest.strip(), where))
            else:
                raise AsmError(f"{where}: unknown directive '{parts[0]}'")
            continue
        instructions.append((line, where))

    if len(instructions) > MAX_WORDS:
        raise AsmError(f"{filename}: program has {len(instructions)} instructions; "
                       f"the chip holds {MAX_WORDS}")
    if not instructions:
        raise AsmError(f"{filename}: no instructions found")

    # pass 2: encode
    names = dict(defines, **labels)
    prog = Program(name=name, words=[], defines=defines, labels=labels)
    for line, where in instructions:
        body, side, delay = _split_instruction(line, names, where)
        op = _encode_op(body, names, where)
        word = (delay << 9) | ((0x100 | (side << 7)) if side is not None else 0) | op
        prog.words.append(word)
        prog.source.append(" ".join(line.split()))
    for line, where in inits:
        body, side, delay = _split_instruction(line, names, where)
        if side is not None or delay:
            raise AsmError(f"{where}: .init instructions cannot use side-set or delay")
        prog.init.append(_encode_op(body, names, where))
        prog.init_source.append(" ".join(line.split()))
    for flag in config:
        prog.cfg |= CFG_FLAGS[flag]
    return prog


def assemble_file(path):
    path = str(path)
    with open(path) as fh:
        text = fh.read()
    default_name = re.sub(r"\.[^.]*$", "", path.replace("\\", "/").rsplit("/", 1)[-1])
    return assemble(text, name=default_name, filename=path)


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 2
    status = 0
    for path in argv[1:]:
        try:
            print(assemble_file(path).listing())
        except (AsmError, OSError) as err:
            print(f"error: {err}", file=sys.stderr)
            status = 1
    return status


if __name__ == "__main__":
    sys.exit(main(sys.argv))
