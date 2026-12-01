#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""Run a piolite program on the pure-Python model. Needs only Python 3.

Examples (from the repository root):

    python3 tools/pysim.py programs/blink.asm
    python3 tools/pysim.py programs/uart_tx.asm --text Hi
    python3 tools/pysim.py programs/ws2812.asm --tx 0xFF 0x00 0x80 --clocks 320
    python3 tools/pysim.py programs/uart_rx.asm --uart-in 0x55 0xA3
    python3 tools/pysim.py programs/spi_tx.asm --tx 0xA5 --vcd spi.vcd

It prints the assembled program, the two pins drawn one character per clock, and any
bytes the program pushed back to the host.
"""

import argparse
import asyncio
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from piolite_asm import AsmError, assemble_file            # noqa: E402
from piolite_host import (ModelBackend, PinHost, describe_status, run_program,  # noqa: E402
                          uart_decode, wave_text)


def write_vcd(path, log0, log1, begin):
    with open(path, "w") as f:
        f.write("$timescale 1ns $end\n$scope module piolite $end\n")
        f.write("$var wire 1 ! pin0 $end\n$var wire 1 \" pin1 $end\n$upscope $end\n$enddefinitions $end\n")
        last = (None, None)
        for t in range(begin, len(log0)):
            now = (log0[t], log1[t])
            if now != last:
                f.write(f"#{t - begin}\n")
                if now[0] != last[0]:
                    f.write(f"{now[0]}!\n")
                if now[1] != last[1]:
                    f.write(f"{now[1]}\"\n")
                last = now
        f.write(f"#{len(log0) - begin}\n")


def main():
    ap = argparse.ArgumentParser(description="Run a piolite program on the Python model.")
    ap.add_argument("program", help="assembly file, e.g. programs/uart_tx.asm")
    ap.add_argument("--tx", nargs="*", default=[], metavar="BYTE",
                    help="bytes for the host to send to the program (e.g. 0x48 105)")
    ap.add_argument("--text", default="", help="text for the host to send, as bytes")
    ap.add_argument("--uart-in", nargs="*", default=[], metavar="BYTE",
                    help="bytes arriving on pin0 as a UART signal (for receiver programs)")
    ap.add_argument("--clocks-per-bit", type=int, default=8, help="for --uart-in and the UART decode")
    ap.add_argument("--clocks", type=int, default=300, help="how long to run after the start")
    ap.add_argument("--vcd", help="also write the pin waveform to this VCD file")
    args = ap.parse_args()

    try:
        prog = assemble_file(args.program)
    except (AsmError, OSError) as err:
        sys.exit(f"error: {err}")
    tx = [int(b, 0) & 0xFF for b in args.tx] + list(args.text.encode())
    uart_in = [int(b, 0) & 0xFF for b in args.uart_in]

    host = PinHost(ModelBackend())
    result = asyncio.run(run_program(host, prog, tx, uart_in, args.clocks, args.clocks_per_bit))

    print(prog.listing())
    print()
    print(wave_text(host.log0, host.log1, begin=result["mark"]))
    print()
    if tx:
        print("host sent:      " + " ".join(f"{b:02X}" for b in tx)
              + ("   (stopped early: TX FIFO stayed full)" if result["dropped"] else ""))
    if uart_in:
        print("on pin0 (UART): " + " ".join(f"{b:02X}" for b in uart_in))
    if result["received"]:
        print("program pushed: " + " ".join(f"{b:02X}" for b in result["received"]))
    if prog.cfg & 1 and prog.cfg & 8:          # drives pin0, low bit first: try a UART decode
        got, _, ok = uart_decode(host.log0, result["mark"], args.clocks_per_bit)
        if got:
            print("pin0 as UART:   " + " ".join(f"{b:02X}" for b in got)
                  + ("" if ok else "   (framing error)"))
    print("final status:   " + describe_status(result["status"]))
    if args.vcd:
        write_vcd(args.vcd, host.log0, host.log1, result["mark"])
        print(f"waveform written to {args.vcd}")


if __name__ == "__main__":
    main()
