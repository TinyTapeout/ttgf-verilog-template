# SPDX-License-Identifier: Apache-2.0
#
# Playground: run any program on the real Verilog (Icarus Verilog through cocotb) and
# print what the pins did. From the test folder:
#
#   make -B COCOTB_TEST_MODULES=play PROGRAM=../programs/blink.asm
#   make -B COCOTB_TEST_MODULES=play PROGRAM=../programs/uart_tx.asm TEXT=Hi
#   make -B COCOTB_TEST_MODULES=play PROGRAM=../programs/ws2812.asm TX="0xFF 0x00 0x80" CLOCKS=320
#   make -B COCOTB_TEST_MODULES=play PROGRAM=../programs/uart_rx.asm UART_IN="0x55 0xA3"
#
# The full waveform of every signal is written to tb.fst (open it with Surfer or GTKWave).

import os

import cocotb

from piolite_cocotb import HERE, assemble_file, start
from piolite_host import describe_status, run_program, uart_decode, wave_text


@cocotb.test()
async def play(dut):
    path = os.environ.get("PROGRAM", os.path.join(HERE, "..", "programs", "blink.asm"))
    tx = [int(b, 0) & 0xFF for b in os.environ.get("TX", "").replace(",", " ").split()]
    tx += list(os.environ.get("TEXT", "").encode())
    uart_in = [int(b, 0) & 0xFF for b in os.environ.get("UART_IN", "").replace(",", " ").split()]
    clocks = int(os.environ.get("CLOCKS", "300"))
    tpb = int(os.environ.get("CLOCKS_PER_BIT", "8"))

    prog = assemble_file(path)
    h = await start(dut)
    result = await run_program(h, prog, tx, uart_in, clocks, tpb)

    lines = ["", prog.listing(), "", wave_text(h.log0, h.log1, begin=result["mark"]), ""]
    if tx:
        lines.append("host sent:      " + " ".join(f"{b:02X}" for b in tx)
                     + ("   (stopped early: TX FIFO stayed full)" if result["dropped"] else ""))
    if uart_in:
        lines.append("on pin0 (UART): " + " ".join(f"{b:02X}" for b in uart_in))
    if result["received"]:
        lines.append("program pushed: " + " ".join(f"{b:02X}" for b in result["received"]))
    if prog.cfg & 1 and prog.cfg & 8:
        got, _, ok = uart_decode(h.log0, result["mark"], tpb)
        if got:
            lines.append("pin0 as UART:   " + " ".join(f"{b:02X}" for b in got)
                         + ("" if ok else "   (framing error)"))
    lines.append("final status:   " + describe_status(result["status"]))
    print("\n".join(lines))
