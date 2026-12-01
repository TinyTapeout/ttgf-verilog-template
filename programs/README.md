# piolite programs

Each `.asm` file here is one program for the chip. Assemble one to see its machine words:

    python3 tools/piolite_asm.py programs/uart_tx.asm

| File | What it does | Clock to use |
|---|---|---|
| `blink.asm` | Square wave on PIN1 | 16 x the frequency you want |
| `uart_tx.asm` | Serial transmitter on PIN0 | 8 x baud rate |
| `uart_rx.asm` | Serial receiver on PIN0 | 8 x baud rate |
| `ws2812.asm` | WS2812 LED driver on PIN1 | 8 MHz |
| `spi_tx.asm` | SPI transmitter, data PIN0, clock PIN1 | 4 x bit rate |
| `i2c.asm` | I2C master, SDA PIN0, SCL PIN1 | 12 x bus rate |

## The machine

- A program is at most **8 instructions**. They run one per clock, in order.
- Two pins: **pin0** (data: can be driven, read, and tested by `jmp pin`) and **pin1** (set by side-set).
- **X**: a 4-bit counter for loops.
- **OSR**: an 8-bit shift register holding the byte being sent. It refills from the host's
  4-byte queue when empty; if the queue is empty too, the program waits.
- **ISR**: an 8-bit shift register collecting received bits. Every 8th bit, the byte is
  handed to the host.

## Source format

One instruction per line. `;` starts a comment. A name followed by `:` is a label.

    label:  instruction  [side 0|1]  [[delay]]

- `side 0` or `side 1` sets pin1 at the same moment the instruction runs.
- `[n]` waits n more clocks (0 to 7) after the instruction, so it takes n + 1 clocks in total.

| Instruction | Effect |
|---|---|
| `nop` | Nothing (useful with `side` and a delay) |
| `jmp target` | Go to a label |
| `jmp !x target` | Go there if X is zero |
| `jmp x-- target` | Go there if X is not zero; X counts down by one either way |
| `jmp pin target` | Go there if pin0 is high |
| `set x, n` | X = n (0 to 15) |
| `set pin0, v` / `set pin1, v` | Set one pin to 0 or 1 |
| `set pins, v` | Set both: bit 0 of v is pin0, bit 1 is pin1 |
| `out pins` | Send the next bit of the OSR to pin0 |
| `out x` | Put the next bit of the OSR in X (to branch on it) |
| `in pins` | Shift the level of pin0 into the ISR |
| `pull` | Wait until the OSR holds a fresh byte from the host |
| `push` | Hand the ISR to the host now |

Directives:

| Directive | Meaning |
|---|---|
| `.program name` | Names the program (optional) |
| `.define NAME value` | A named number; simple arithmetic like `[T1 - 1]` works anywhere a number does |
| `.config flags` | Pin setup applied before the program starts: `pin0` and `pin1` make that pin an output, `opendrain` makes both pins pull-low-only (for I2C), `lsb` shifts the low bit first (default is high bit first) |
| `.init instruction` | An instruction run once before the program starts, e.g. `.init set pin1, 0` |

Unused program slots are filled with `jmp 0`.
