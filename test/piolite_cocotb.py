# SPDX-License-Identifier: Apache-2.0
#
# Shared by test.py and play.py: finds the tools and programs folders, and connects the
# host driver (tools/piolite_host.py) to the Verilog running in the simulator.

import os
import sys

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import FallingEdge, RisingEdge

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "tools"))
PROGRAMS = os.path.join(HERE, "..", "programs")

from piolite_asm import assemble_file                                    # noqa: E402
from piolite_host import PinHost                                         # noqa: E402
from piolite_model import PioliteModel                                   # noqa: E402


def program(name):
    return assemble_file(os.path.join(PROGRAMS, name + ".asm"))


class CocotbBackend:
    """Steps the Verilog one clock at a time and, in step, the Python model."""

    def __init__(self, dut):
        self.dut = dut
        self.model = PioliteModel()
        self.clock = 0
        self.hold_known = False    # the RX holding register is undefined until a byte arrives

    @staticmethod
    def _read(sig):
        v = sig.value
        return v.to_unsigned() if v.is_resolvable else None

    async def step(self, ui_in, uio_in, rst_n=1):
        d = self.dut
        d.ena.value = 1
        d.ui_in.value = ui_in
        d.uio_in.value = uio_in
        d.rst_n.value = rst_n
        await RisingEdge(d.clk)
        await FallingEdge(d.clk)
        self.clock += 1
        uo, uio_out, uio_oe = self._read(d.uo_out), self._read(d.uio_out), self._read(d.uio_oe)
        m_uo, m_uio_out, m_uio_oe = self.model.step(ui_in, uio_in, rst_n)
        mode = (uio_in >> 3) & 3
        self.hold_known = bool(rst_n) and (self.hold_known or bool(self.model.rxv))
        if rst_n:
            where = f"clock {self.clock}"
            assert uio_out is not None and uio_oe is not None, f"{where}: uio outputs undefined"
            assert uio_out == m_uio_out, f"{where}: uio_out {uio_out:#04x}, model {m_uio_out:#04x}"
            assert uio_oe == m_uio_oe, f"{where}: uio_oe {uio_oe:#04x}, model {m_uio_oe:#04x}"
            if uo is not None and (mode != 0 or self.hold_known):
                assert uo == m_uo, f"{where}: uo_out {uo:#04x}, model {m_uo:#04x}"
        return uo, (uio_out or 0), (uio_oe or 0)


async def start(dut):
    cocotb.start_soon(Clock(dut.clk, 100, unit="ns").start())
    h = PinHost(CocotbBackend(dut))
    await h.reset()
    return h
