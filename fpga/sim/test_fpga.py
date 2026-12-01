# SPDX-License-Identifier: Apache-2.0
#
# Runs the PC-side driver (fpga/fpga_host.py) against a simulation of the FPGA harness,
# with the serial port replaced by a bit-level UART model.

import os
import sys

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge, RisingEdge

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, os.path.join(HERE, "..", "..", "tools"))

from fpga_host import ST_EMPTY, ST_STALL, FpgaHost                # noqa: E402
from piolite_asm import assemble_file                              # noqa: E402
from piolite_host import uart_decode, uart_wave                    # noqa: E402

CPB = 8          # bridge clocks per serial bit in tb_fpga.v


def program(name):
    return assemble_file(os.path.join(HERE, "..", "..", "programs", name + ".asm"))


class SimLink:
    """A serial port made of simulator signals."""

    def __init__(self, dut):
        self.dut = dut

    async def xfer(self, data, reply_length):
        d = self.dut
        for byte in data:
            for bit in [0] + [(byte >> i) & 1 for i in range(8)] + [1]:
                d.uart_rx.value = bit
                await ClockCycles(d.clk, CPB)
        reply = []
        for _ in range(reply_length):
            for _ in range(200000):
                await FallingEdge(d.clk)
                if d.uart_tx.value == 0:
                    break
            else:
                raise AssertionError("no reply from the bridge")
            await ClockCycles(d.clk, CPB + CPB // 2)       # middle of data bit 0
            value = 0
            for i in range(8):
                # an undefined bit (uo_out before any byte has been received) reads as 0
                value |= (1 if str(d.uart_tx.value) == "1" else 0) << i
                await ClockCycles(d.clk, CPB)
            assert d.uart_tx.value == 1, "bad stop bit from the bridge"
            reply.append(value)
        return bytes(reply)


async def start(dut):
    cocotb.start_soon(Clock(dut.clk, 40, unit="ns").start())
    dut.rst.value = 1
    dut.uart_rx.value = 1
    dut.ext0.value = 1
    dut.ext1.value = 1
    await ClockCycles(dut.clk, 10)
    dut.rst.value = 0
    await ClockCycles(dut.clk, 4)
    host = FpgaHost(SimLink(dut), base_hz=24_000_000)
    assert await host.ping()
    await host.reset()
    return host


async def record_pins(dut, log0, log1):
    """Sample the two pins once per chip clock, like the pin-level tests do."""
    while True:
        await RisingEdge(dut.clk_core)
        await FallingEdge(dut.clk)
        log0.append(int(dut.pin0.value))
        log1.append(int(dut.pin1.value))


@cocotb.test()
async def test_uart_tx_over_bridge(dut):
    host = await start(dut)
    assert await host.set_clock(8_000_000) == 8_000_000        # divider 3
    await host.load(program("uart_tx"))
    log0, log1 = [], []
    cocotb.start_soon(record_pins(dut, log0, log1))
    await host.run(True)
    msg = list(b"Hi!")
    for b in msg:
        assert await host.tx(b)
    await host.wait(10 * 8 * len(msg) + 40)
    got, _, ok = uart_decode(log0)
    dut._log.info("PIN0 decoded as UART: %s", bytes(got))
    assert got == msg and ok
    st = await host.status()
    assert st & ST_EMPTY and st & ST_STALL


@cocotb.test()
async def test_blink_and_pin_readback(dut):
    host = await start(dut)
    await host.set_clock(24_000_000 / 5)
    await host.load(program("blink"))
    log0, log1 = [], []
    cocotb.start_soon(record_pins(dut, log0, log1))
    await host.run(True)
    seen = set()
    for _ in range(12):
        seen.add((await host.read())[4])                        # PIN1 as the PC sees it
    rises = [i for i in range(1, len(log1)) if log1[i - 1] == 0 and log1[i] == 1]
    assert len(rises) >= 4 and all(b - a == 16 for a, b in zip(rises, rises[1:]))
    assert seen == {0, 1}, "the PC should see PIN1 both high and low"
    assert int(dut.led.value) & 2 == int(dut.pin1.value) << 1


@cocotb.test()
async def test_uart_rx_over_bridge(dut):
    host = await start(dut)
    await host.set_clock(8_000_000)
    await host.load(program("uart_rx"))
    await host.run(True)
    msg = [0x55, 0xA3, 0x00]
    got = []
    for b in msg:                                               # one byte at a time: polling over
        for level in uart_wave([b], lead=4, tail=4):            # serial is slow next to the chip clock
            dut.ext0.value = level
            await RisingEdge(dut.clk_core)
        dut.ext0.value = 1
        for _ in range(4):
            v = await host.rx()
            if v is not None:
                got.append(v)
                break
    assert got == msg, f"received {got}"


@cocotb.test()
async def test_tx_fifo_full_is_reported(dut):
    host = await start(dut)
    await host.set_clock(8_000_000)
    await host.load(program("uart_tx"))                         # loaded but not started
    for b in range(4):
        assert await host.tx(b)
    assert not await host.tx(4), "a fifth byte should be refused while the FIFO is full"
    assert (await dut_reply(host, 0x09)) == 0x3F                # unknown command


async def dut_reply(host, opcode):
    return (await host.link.xfer(bytes([opcode]), 1))[0]
