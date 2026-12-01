#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""Drive piolite on an FPGA from a PC, through the serial bridge (fpga/piolite_bridge.v).

Needs pyserial:  pip install pyserial

Examples (from the repository root; replace the port with yours):

    python3 fpga/fpga_host.py --port /dev/ttyUSB1 programs/blink.asm --clock 16 --watch 5
    python3 fpga/fpga_host.py --port COM5 programs/uart_tx.asm --clock 921600 --text Hello
    python3 fpga/fpga_host.py --port COM5 programs/ws2812.asm --clock 8000000 --tx 0x20 0x00 0x00
    python3 fpga/fpga_host.py --port COM5 programs/uart_rx.asm --clock 76800 --watch 20

The program is loaded with the chip clock at 8 MHz, then the clock is switched to --clock
and the program is started.
"""

import argparse
import asyncio
import os
import sys
import time

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tools"))

from piolite_asm import MAX_WORDS, AsmError, assemble_file          # noqa: E402

BASE_HZ = 24_000_000          # bridge clock on the Cmod A7
OK, FULL, PONG = 0x4B, 0x46, 0x5A
CMD_ACK, CMD_CLR, CMD_FLUSH = 1, 2, 4
ST_OVR, ST_RXV, ST_EMPTY, ST_STALL = 0x80, 0x40, 0x20, 0x10


class BridgeError(Exception):
    pass


class FpgaHost:
    """The same operations as tools/piolite_host.PinHost, sent as bridge commands.

    `link` needs one method:  async xfer(data: bytes, reply_length: int) -> bytes
    """

    def __init__(self, link, base_hz=BASE_HZ):
        self.link = link
        self.base_hz = base_hz
        self.mode = 0
        self.running = 0

    async def _ok(self, data):
        reply = (await self.link.xfer(bytes(data), 1))[0]
        if reply != OK:
            raise BridgeError(f"command {data[0]:02X} answered {reply:02X}, expected {OK:02X}")

    async def ping(self):
        return (await self.link.xfer(b"\x00", 1))[0] == PONG

    async def reset(self):
        self.mode, self.running = 0, 0
        await self._ok([0x06])

    async def set_clock(self, hz):
        """Set the chip clock; returns the frequency actually used."""
        div = max(1, min((1 << 24) - 1, round(self.base_hz / hz)))
        await self._ok([0x05, div & 0xFF, (div >> 8) & 0xFF, (div >> 16) & 0xFF])
        return self.base_hz / div

    async def _ctrl(self, mode=None, run=None):
        self.mode = self.mode if mode is None else mode
        self.running = self.running if run is None else int(run)
        await self._ok([0x01, self.mode | (self.running << 2)])

    async def run(self, on=True):
        await self._ctrl(run=on)

    async def strobe(self, mode, byte):
        await self._ctrl(mode=mode)
        await self._ok([0x02, byte & 0xFF])
        await self._ctrl(mode=0)

    async def exec(self, op):
        """Run one instruction now (no delay, no side-set)."""
        await self.strobe(3, op & 0x7F)

    async def cmd(self, bits):
        await self.strobe(3, 0x80 | bits)

    async def read(self):
        """(uo_out, tx_taken, rx_valid, pin0, pin1)"""
        uo, flags = await self.link.xfer(b"\x04", 2)
        return uo, flags & 1, (flags >> 1) & 1, (flags >> 2) & 1, (flags >> 3) & 1

    async def status(self):
        await self._ctrl(mode=3)
        uo = (await self.read())[0]
        await self._ctrl(mode=0)
        return uo

    async def load(self, prog):
        """Halt, write all program slots, run the program's init instructions and config."""
        await self.run(False)
        await self.exec(0x00)                       # jmp 0
        for w in prog.padded(MAX_WORDS):
            await self.strobe(1, w & 0xFF)
            await self.strobe(2, w >> 8)
        await self.exec(0x00)
        for op in prog.init:
            await self.exec(op)
        await self.exec(0x50 | prog.cfg)

    async def tx(self, byte):
        """Queue one byte. Returns False if the FIFO stayed full."""
        reply = (await self.link.xfer(bytes([0x03, byte & 0xFF]), 1))[0]
        if reply not in (OK, FULL):
            raise BridgeError(f"TX answered {reply:02X}")
        return reply == OK

    async def rx(self):
        """The received byte if one is waiting (and release it), else None."""
        uo, _, rx_valid, _, _ = await self.read()
        if not rx_valid:
            return None
        await self.cmd(CMD_ACK)
        return uo

    async def wait(self, clocks):
        while clocks > 0:
            n = min(clocks, 255)
            await self._ok([0x07, n])
            clocks -= n


class SerialLink:
    def __init__(self, port, baud=115200, timeout=10.0):
        import serial                    # pyserial
        self.ser = serial.Serial(port, baud, timeout=timeout)
        self.ser.reset_input_buffer()

    async def xfer(self, data, reply_length):
        self.ser.write(data)
        reply = self.ser.read(reply_length)
        if len(reply) != reply_length:
            raise BridgeError("no answer from the FPGA (wrong port, or bitstream not loaded?)")
        return reply


async def main_async(args):
    try:
        prog = assemble_file(args.program)
    except (AsmError, OSError) as err:
        sys.exit(f"error: {err}")
    tx = [int(b, 0) & 0xFF for b in args.tx] + list(args.text.encode())

    host = FpgaHost(SerialLink(args.port))
    if not await host.ping():
        sys.exit("error: the FPGA did not answer the ping")
    await host.reset()
    await host.set_clock(8_000_000)                 # load quickly
    await host.load(prog)
    actual = await host.set_clock(args.clock)
    print(prog.listing())
    print(f"\nchip clock: {actual:,.1f} Hz")
    await host.run(True)

    for b in tx:
        while not await host.tx(b):
            pass                                     # FIFO full: try again
    if tx:
        print("host sent:      " + " ".join(f"{b:02X}" for b in tx))

    end = time.time() + args.watch
    last_pins = None
    while time.time() < end:
        uo, _, rx_valid, pin0, pin1 = await host.read()
        if rx_valid:
            await host.cmd(CMD_ACK)
            print(f"program pushed: {uo:02X}")
        if (pin0, pin1) != last_pins:
            print(f"pins:           PIN0={pin0} PIN1={pin1}")
            last_pins = (pin0, pin1)
    st = await host.status()
    flags = [n for bit, n in ((ST_OVR, "overrun"), (ST_RXV, "rx_valid"),
                              (ST_EMPTY, "tx_fifo_empty"), (ST_STALL, "stalled")) if st & bit]
    print(f"final status:   pc={st & 0x0F} " + (" ".join(flags) if flags else "(no flags)"))


def main():
    ap = argparse.ArgumentParser(description="Run a piolite program on the FPGA.")
    ap.add_argument("program", help="assembly file, e.g. programs/blink.asm")
    ap.add_argument("--port", required=True, help="serial port of the board, e.g. COM5 or /dev/ttyUSB1")
    ap.add_argument("--clock", type=float, default=8_000_000, help="chip clock in Hz while running")
    ap.add_argument("--tx", nargs="*", default=[], metavar="BYTE", help="bytes to send to the program")
    ap.add_argument("--text", default="", help="text to send to the program, as bytes")
    ap.add_argument("--watch", type=float, default=2.0,
                    help="seconds to keep reporting pin changes and pushed bytes")
    asyncio.run(main_async(ap.parse_args()))


if __name__ == "__main__":
    main()
