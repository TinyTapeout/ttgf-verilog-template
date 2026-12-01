# SPDX-License-Identifier: Apache-2.0
#
# cocotb tests for piolite. Each test assembles a program from ../programs, loads it over
# the host pins exactly as an external microcontroller would, and checks the protocol on
# the two PIO pins.
#
# Every test also runs the Python model (tools/piolite_model.py) next to the Verilog and
# compares the outputs on every clock.

import cocotb

from piolite_cocotb import program, start
from piolite_host import (CMD_ACK, CMD_CLR, CMD_FLUSH, ST_EMPTY, ST_OVR, ST_RXV, ST_STALL,
                          spi_decode, uart_decode, uart_wave, ws_decode)


# ----------------------------------------------------------------------------- tests
@cocotb.test()
async def test_blink(dut):
    h = await start(dut)
    await h.load(program("blink"))
    h.run = 1
    await h.tick(20)
    mark = len(h.log1)
    await h.tick(80)
    w = h.log1[mark:]
    rises = [i for i in range(1, len(w)) if w[i - 1] == 0 and w[i] == 1]
    assert len(rises) >= 4 and all(b - a == 16 for a, b in zip(rises, rises[1:]))
    assert all(w[r:r + 8] == [1] * 8 for r in rises[:-1]), "expected 8 clocks high, 8 low"


@cocotb.test()
async def test_uart_tx(dut):
    h = await start(dut)
    await h.load(program("uart_tx"))
    h.run = 1
    await h.tick(20)
    mark = len(h.log0)
    msg = [0x55, 0xA3, 0x00, 0xFF, 0x3C]
    for b in msg:                        # more than the FIFO holds: tx() waits when it is full
        assert await h.tx(b)
    await h.tick(10 * 8 * len(msg) + 40)
    got, starts, ok = uart_decode(h.log0, mark)
    dut._log.info("UART TX decoded %s", [hex(v) for v in got])
    assert got == msg and ok
    assert all(b - a == 80 for a, b in zip(starts, starts[1:])), "frames are not back to back"


@cocotb.test()
async def test_uart_rx_slow_host(dut):
    """The holding register gives the host most of a frame to collect each byte."""
    h = await start(dut)
    await h.load(program("uart_rx"))
    msg = [0x55, 0xA3, 0x00, 0xFF, 0x81]
    wave = uart_wave(msg)
    pos = [0]

    def drive(x):
        x.ext0 = wave[pos[0]] if pos[0] < len(wave) else 1
        pos[0] += 1

    h.hook = drive
    h.run = 1
    got = [await h.rx(react=50) for _ in msg]     # host takes 50 clocks (6 bit times) to react
    dut._log.info("UART RX received %s", [hex(v) if v is not None else None for v in got])
    assert got == msg
    assert not (await h.status()) & ST_OVR


@cocotb.test()
async def test_uart_rx_overrun(dut):
    h = await start(dut)
    await h.load(program("uart_rx"))
    wave = uart_wave([0x55, 0xA3, 0x00], tail=300) + uart_wave([0x3C], lead=0)
    pos = [0]

    def drive(x):
        x.ext0 = wave[pos[0]] if pos[0] < len(wave) else 1
        pos[0] += 1

    h.hook = drive
    h.run = 1
    await h.tick(40 + 3 * 80 + 20)                # three frames arrive, nobody reads
    st = await h.status()
    assert st & ST_RXV and st & ST_OVR, "overrun was not flagged"
    assert h.uo() == 0x55, "first byte should be kept, later ones dropped"
    await h.cmd(CMD_ACK | CMD_CLR)
    st = await h.status()
    assert not st & (ST_RXV | ST_OVR)
    assert await h.rx() == 0x3C, "reception did not recover after the overrun"


async def ws_send(h, data, pause_at, pause):
    prog = program("ws2812")
    t1, t2 = prog.defines["T1"], prog.defines["T2"]
    await h.load(prog)
    h.run = 1
    await h.tick(20)
    mark = len(h.log1)
    for k, b in enumerate(data):
        if k == pause_at:
            await h.tick(pause)                   # the host goes away for a while
        assert await h.tx(b)
    await h.tick(80 * 6 + 40)
    highs, rises, gap = ws_decode(h.log1, mark)
    value = 0
    for n in highs:
        assert n in (t1, t1 + t2), f"bad pulse width {n}"
        value = (value << 1) | (n == t1 + t2)
    return value, len(highs), rises, gap


@cocotb.test()
async def test_ws2812_host_hiccup(dut):
    """A 300-clock host pause (37 us at 8 MHz) is absorbed by the FIFO: no stretched bit."""
    h = await start(dut)
    data = [0xA5, 0x0F, 0xC3, 0x00, 0xFF, 0x12, 0x34, 0x56, 0x78, 0x9A, 0xBC, 0xDE]
    value, nbits, rises, gap = await ws_send(h, data, pause_at=7, pause=300)
    assert nbits == 96 and value == int.from_bytes(bytes(data), "big")
    assert all(b - a == 10 for a, b in zip(rises, rises[1:])), "a bit period was stretched"


@cocotb.test()
async def test_ws2812_starved(dut):
    """A pause longer than the FIFO covers stalls with the line low; the data stays intact."""
    h = await start(dut)
    data = [0xA5, 0x0F, 0xC3, 0x00, 0xFF, 0x12, 0x34, 0x56, 0x78, 0x9A, 0xBC, 0xDE]
    value, nbits, rises, gap = await ws_send(h, data, pause_at=7, pause=700)
    dut._log.info("WS2812 starved: longest low gap %d clocks", gap)
    assert nbits == 96 and value == int.from_bytes(bytes(data), "big")
    assert gap > 100, "expected the line to be held low while starved"


@cocotb.test()
async def test_spi_tx(dut):
    h = await start(dut)
    await h.load(program("spi_tx"))
    h.run = 1
    await h.tick(20)
    mark = len(h.log0)
    msg = [0xA5, 0x3C, 0x00, 0xFF, 0x81, 0x7E]
    for b in msg:
        assert await h.tx(b)
    await h.tick(4 * 8 * len(msg) + 40)
    got = spi_decode(h.log0, h.log1, mark)
    dut._log.info("SPI decoded %s", [hex(v) for v in got])
    assert got == msg
    assert h.l1 == 0, "the clock should rest low when out of data"


@cocotb.test()
async def test_tx_fifo_backpressure_and_flush(dut):
    h = await start(dut)
    await h.load(program("uart_tx"))
    for b in (1, 2, 3, 4):                        # halted: four bytes fit
        assert await h.tx(b, timeout=40)
    assert not await h.tx(5, timeout=60), "fifth byte should not be accepted while full"
    assert not (await h.status()) & ST_EMPTY
    await h.cmd(CMD_FLUSH)
    assert (await h.status()) & ST_EMPTY
    msg = [0x11, 0x22, 0x44, 0x88]                # refill while halted, then let it drain in order
    for b in msg:
        assert await h.tx(b, timeout=40)
    mark = len(h.log0)
    h.run = 1
    await h.tick(10 * 8 * 4 + 60)
    got, _, ok = uart_decode(h.log0, mark)
    assert got == msg and ok
    st = await h.status()
    assert st & ST_EMPTY and st & ST_STALL and (st & 0x0F) == 0, "should be parked on PULL at 0"


class I2CSlave:
    """Minimal open-drain slave: ACKs its address, stores writes, returns `rdata` on reads."""

    def __init__(self, addr=0x50, rdata=0xC5):
        self.addr, self.rdata = addr, rdata
        self.pscl = self.psda = 1
        self.bit, self.sh, self.rd, self.addressed, self.drive = -1, 0, 0, 0, 1
        self.wrote, self.starts, self.stops, self.master_ack = [], 0, 0, None

    def __call__(self, x):
        scl, sda = x.l1, x.l0
        if scl and self.pscl and self.psda and not sda:          # START
            self.starts += 1
            self.bit, self.sh, self.addressed, self.rd, self.drive = 0, 0, 0, 0, 1
        elif scl and self.pscl and not self.psda and sda:        # STOP
            self.stops += 1
            self.bit, self.drive = -1, 1
        elif scl and not self.pscl and self.bit >= 0:            # rising edge: sample
            if self.bit < 8:
                self.sh = (self.sh << 1) | sda
            elif self.rd and self.addressed == 2:
                self.master_ack = sda
            self.bit += 1
        elif not scl and self.pscl and self.bit >= 0:            # falling edge: drive
            self.drive = 1
            if self.bit == 8:
                if self.addressed == 0:
                    if (self.sh >> 1) == self.addr:
                        self.addressed, self.rd, self.drive = 1, self.sh & 1, 0
                    else:
                        self.bit = -1
                elif not self.rd:
                    self.wrote.append(self.sh)
                    self.drive = 0
            elif self.bit == 9:
                self.bit, self.sh = 0, 0
                if self.addressed == 1:
                    self.addressed = 2
                if self.rd and self.addressed == 2:
                    self.drive = (self.rdata >> 7) & 1
            elif self.rd and self.addressed == 2 and self.bit < 8:
                self.drive = (self.rdata >> (7 - self.bit)) & 1
        self.pscl, self.psda = scl, sda
        x.sl0 = self.drive


@cocotb.test()
async def test_i2c_master(dut):
    h = await start(dut)
    await h.load(program("i2c"))
    s = I2CSlave()
    h.hook = s
    h.run = 1
    await h.tick(10)

    async def parked():                           # wait until the SM sits on PULL at address 0
        for _ in range(200):
            st = await h.status()
            if st & ST_STALL and (st & 0x0F) == 0:
                return
            await h.tick(2)
        assert False, "state machine never parked"

    async def i2c_start():
        await parked()
        await h.exec(0x64)                        # set pin0, 0: SDA low while SCL is high
        await h.exec(0x68)                        # set pin1, 0: SCL low

    async def i2c_stop():
        await parked()
        await h.exec(0x64)                        # SDA low
        await h.exec(0x6A)                        # set pin1, 1: SCL high
        await h.exec(0x65)                        # set pin0, 1: SDA high

    async def xfer(data, ackctl=0xFF):
        """One bus byte. Returns (byte seen on the bus, ACK bit: 0 = acknowledged)."""
        assert await h.tx(data)
        seen = await h.rx()
        assert await h.tx(ackctl)                 # bit 7: 1 = release SDA, 0 = drive ACK
        ack = await h.rx()
        return seen, ack & 1

    await i2c_start()                             # write 0x3C to device 0x50
    _, a1 = await xfer(0xA0)
    _, a2 = await xfer(0x3C)
    await i2c_stop()
    assert (a1, a2) == (0, 0) and s.wrote == [0x3C]
    assert (s.starts, s.stops) == (1, 1)

    await i2c_start()                             # read one byte and NACK it
    _, a3 = await xfer(0xA1)
    byte, _ = await xfer(0xFF, ackctl=0xFF)
    await i2c_stop()
    dut._log.info("I2C read back 0x%02X", byte)
    assert a3 == 0 and byte == 0xC5 and s.master_ack == 1
    assert (s.starts, s.stops) == (2, 2)

    await i2c_start()                             # nobody at this address
    _, a4 = await xfer(0x46)
    await i2c_stop()
    assert a4 == 1
    assert not (await h.status()) & ST_OVR
