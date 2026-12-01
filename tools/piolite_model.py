# SPDX-License-Identifier: Apache-2.0
"""A pure-Python, clock-by-clock model of the chip (src/project.v + src/piolite.v).

It has the same pins as the Verilog top module and is stepped one clock at a time:

    model = PioliteModel()
    uo_out, uio_out, uio_oe = model.step(ui_in, uio_in)

The cocotb tests run this model next to the real Verilog and compare the outputs on
every clock, so the two cannot drift apart unnoticed.
"""

AW = 3                 # log2(program words)
N = 1 << AW


class PioliteModel:
    def __init__(self):
        # Registers the hardware resets
        self.pc = 0
        self.dly = 0
        self.ocnt = 8          # bits shifted out of the OSR; 8 = empty
        self.icnt = 0
        self.pins = 0b11
        self.cfg = 0
        self.wp = 0
        self.rp = 0
        self.taken = 0
        self.rxv = 0
        self.ovr = 0
        # Registers it does not reset (real hardware powers up with unknown values here)
        self.wr_sy = 0
        self.run_sy = 0
        self.p0_sy = 0
        self.wr_d = 0
        self.x = 0
        self.osr = 0
        self.isr = 0
        self.hold = 0
        self.mem = [0] * N
        self.fifo = [0] * 4

    # ------------------------------------------------------------------ combinational
    def _comb(self, bus, mode):
        """Everything the Verilog computes with wires, from the current registers and inputs."""
        c = {}
        wr_s = (self.wr_sy >> 1) & 1
        c["wr_s"] = wr_s
        c["run_s"] = (self.run_sy >> 1) & 1
        c["pin"] = (self.p0_sy >> 1) & 1
        wr_rise = bool(wr_s) and not self.wr_d
        c["load_lo"] = wr_rise and mode == 1
        c["load_hi"] = wr_rise and mode == 2
        strobe3 = wr_rise and mode == 3
        c["exec"] = strobe3 and not (bus & 0x80)
        cmd = strobe3 and bool(bus & 0x80)
        c["cmd_ack"] = cmd and bool(bus & 1)
        c["cmd_clr"] = cmd and bool(bus & 2)
        c["cmd_fl"] = cmd and bool(bus & 4)

        c["f_empty"] = self.wp == self.rp
        f_full = (self.wp & 3) == (self.rp & 3) and (self.wp >> 2) != (self.rp >> 2)
        c["f_wr"] = bool(wr_s) and mode == 0 and not self.taken and not f_full
        c["fifo_q"] = self.fifo[self.rp & 3]
        txv = not c["f_empty"]

        ir = (bus & 0x7F) if c["exec"] else self.mem[self.pc]
        c["f_dly"] = (ir >> 9) & 7
        c["f_sen"] = (ir >> 8) & 1
        c["f_sv"] = (ir >> 7) & 1
        op = ir & 0x7F
        c["op"] = op
        group, low = op >> 4, op & 7
        c["is_jmp"] = not (op & 0x40)
        c["is_setx"] = group == 4
        c["is_cfg"] = group == 5
        c["is_pins"] = group == 6
        is_misc = group == 7
        c["is_outp"] = is_misc and low == 0
        c["is_outx"] = is_misc and low == 1
        c["is_in"] = is_misc and low == 2
        is_pull = is_misc and low == 3
        c["is_push"] = is_misc and low == 4
        is_out = c["is_outp"] or c["is_outx"]

        lsb = bool(self.cfg & 8)
        active = c["exec"] or (bool(c["run_s"]) and self.dly == 0)
        need = (is_pull and self.ocnt != 0) or (is_out and bool(self.ocnt & 8))
        done = active and not (need and not (is_pull and txv))
        c["active"], c["done"] = active, done
        c["do_out"] = done and is_out
        c["do_in"] = done and c["is_in"]
        c["do_psh"] = done and c["is_push"]
        c["do_ld"] = (active and need and txv) or (c["do_out"] and self.ocnt == 7 and txv)
        c["obit"] = (self.osr & 1) if lsb else (self.osr >> 7) & 1
        c["stalled"] = active and not c["exec"] and need and not txv

        if lsb:
            c["isr_n"] = (c["pin"] << 7) | (self.isr >> 1)
            c["osr_shift"] = self.osr >> 1
        else:
            c["isr_n"] = ((self.isr << 1) & 0xFF) | c["pin"]
            c["osr_shift"] = (self.osr << 1) & 0xFF
        c["push"] = c["do_psh"] or (c["do_in"] and self.icnt == 7)
        c["take_rx"] = c["push"] and (not self.rxv or c["cmd_ack"])

        cond = (True, self.x == 0, self.x != 0, bool(c["pin"]))[(op >> 4) & 3]
        c["take"] = done and c["is_jmp"] and cond
        return c

    # ------------------------------------------------------------------ one clock
    def step(self, ui_in, uio_in, rst_n=1):
        bus = ui_in & 0xFF
        pin0_i = uio_in & 1
        wr = (uio_in >> 2) & 1
        mode = (uio_in >> 3) & 3
        run = (uio_in >> 7) & 1

        c = self._comb(bus, mode)
        op = c["op"]

        # Work out every register's next value from the current ones, then commit.
        n_pc, n_dly, n_ocnt, n_icnt = self.pc, self.dly, self.ocnt, self.icnt
        n_wp, n_rp, n_taken, n_rxv, n_ovr = self.wp, self.rp, self.taken, self.rxv, self.ovr
        n_pins, n_cfg = self.pins, self.cfg
        n_x, n_osr, n_isr, n_hold = self.x, self.osr, self.isr, self.hold

        # program store and TX FIFO
        if c["load_lo"]:
            mem_next = (self.pc, (self.mem[self.pc] & 0xF00) | bus)
        elif c["load_hi"]:
            mem_next = (self.pc, (self.mem[self.pc] & 0x0FF) | ((bus & 0xF) << 8))
        else:
            mem_next = None
        fifo_next = (self.wp & 3, bus) if c["f_wr"] else None

        # data registers
        if c["do_ld"]:
            n_osr = c["fifo_q"]
        elif c["do_out"]:
            n_osr = c["osr_shift"]
        if c["do_in"]:
            n_isr = c["isr_n"]
        if c["take_rx"]:
            n_hold = c["isr_n"] if c["do_in"] else self.isr
        if c["done"]:
            if c["is_setx"]:
                n_x = op & 0xF
            elif c["is_outx"]:
                n_x = c["obit"]
            elif c["is_jmp"] and ((op >> 4) & 3) == 2:
                n_x = (self.x - 1) & 0xF

        # control registers
        if c["take"]:
            n_pc = op & (N - 1)
        elif c["load_hi"] or (c["done"] and not c["exec"]):
            n_pc = (self.pc + 1) & (N - 1)

        if c["done"] and not c["exec"]:
            n_dly = c["f_dly"]
        elif c["run_s"] and self.dly != 0:
            n_dly = self.dly - 1

        if c["cmd_fl"]:
            n_wp, n_rp = 0, 0
        else:
            if c["f_wr"]:
                n_wp = (self.wp + 1) & 7
            if c["do_ld"]:
                n_rp = (self.rp + 1) & 7
        if c["f_wr"]:
            n_taken = 1
        elif not c["wr_s"]:
            n_taken = 0

        if c["cmd_fl"]:
            n_ocnt = 8
        elif c["do_ld"]:
            n_ocnt = 0
        elif c["do_out"]:
            n_ocnt = (self.ocnt + 1) & 0xF

        if c["do_psh"]:
            n_icnt = 0
        elif c["do_in"]:
            n_icnt = (self.icnt + 1) & 7
        if c["take_rx"]:
            n_rxv = 1
        elif c["cmd_ack"]:
            n_rxv = 0
        if c["push"] and not c["take_rx"]:
            n_ovr = 1
        elif c["cmd_clr"]:
            n_ovr = 0

        p0, p1 = self.pins & 1, (self.pins >> 1) & 1
        if c["active"] and c["f_sen"]:
            p1 = c["f_sv"]
        if c["done"] and c["is_pins"]:
            if op & 4:
                p0 = op & 1
            if op & 8:
                p1 = (op >> 1) & 1
        if c["do_out"] and c["is_outp"]:
            p0 = c["obit"]
        n_pins = (p1 << 1) | p0

        if c["done"] and c["is_cfg"]:
            n_cfg = op & 0xF

        if not rst_n:
            n_pc, n_dly, n_ocnt, n_icnt = 0, 0, 8, 0
            n_pins, n_cfg = 0b11, 0
            n_wp, n_rp, n_taken, n_rxv, n_ovr = 0, 0, 0, 0, 0
            n_x, n_osr, n_isr, n_hold = 0, 0, 0, 0

        # commit (the clock edge)
        if mem_next:
            self.mem[mem_next[0]] = mem_next[1]
        if fifo_next:
            self.fifo[fifo_next[0]] = fifo_next[1]
        self.wr_d = (self.wr_sy >> 1) & 1
        self.wr_sy = ((self.wr_sy << 1) | wr) & 3
        self.run_sy = ((self.run_sy << 1) | run) & 3
        self.p0_sy = ((self.p0_sy << 1) | pin0_i) & 3
        self.pc, self.dly, self.ocnt, self.icnt = n_pc, n_dly, n_ocnt, n_icnt
        self.wp, self.rp, self.taken, self.rxv, self.ovr = n_wp, n_rp, n_taken, n_rxv, n_ovr
        self.pins, self.cfg = n_pins, n_cfg
        self.x, self.osr, self.isr, self.hold = n_x, n_osr, n_isr, n_hold

        return self.outputs(ui_in, uio_in)

    # ------------------------------------------------------------------ pins
    def outputs(self, ui_in, uio_in):
        """(uo_out, uio_out, uio_oe) for the current registers and inputs."""
        mode = (uio_in >> 3) & 3
        c = self._comb(ui_in & 0xFF, mode)
        if self.cfg & 4:                       # open-drain: only ever pull low
            pin_o, pin_oe = 0, (~self.pins) & 3
        else:
            pin_o, pin_oe = self.pins, self.cfg & 3
        uio_out = (self.rxv << 6) | (self.taken << 5) | pin_o
        uio_oe = 0b0110_0000 | pin_oe
        if mode != 0:
            uo_out = ((self.ovr << 7) | (self.rxv << 6) | (int(c["f_empty"]) << 5)
                      | (int(c["stalled"]) << 4) | self.pc)
        else:
            uo_out = self.hold
        return uo_out, uio_out, uio_oe
