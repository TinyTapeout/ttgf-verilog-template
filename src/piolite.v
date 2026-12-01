/*
 * Copyright (c) 2024 Erik Fast & Petri Fast
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

// piolite: one small state machine in the style of the RP2040/RP2350 PIO block.
// The host loads a program of up to 8 instructions over the pins; that program then
// drives two pins. It is enough to run UART TX, UART RX, WS2812 and an I2C master.
// All storage is ordinary flip-flops on the one clock.
//
// Instruction word (12 bits):  [11:9] delay   [8] side_en   [7] side_val   [6:0] op
//   op 0ccaaaa  JMP  cond,addr   cc: 0 always, 1 !X, 2 X-- (taken if X!=0, X decrements), 3 PIN
//   op 100vvvv  SET  X, v
//   op 101vvvv  SET  CFG, v      cfg[0] pin0 drive, cfg[1] pin1 drive, cfg[2] open-drain, cfg[3] LSB first
//   op 110mmvv  SET  PINS        for each pin: if m then pin <= v  (mm = 00 is NOP)
//   op 111x000  OUT  PINS        pin0 <= next OSR bit   (auto-pull when OSR is empty)
//   op 111x001  OUT  X           X    <= next OSR bit
//   op 111x010  IN   PINS        ISR  <= pin0 sample    (every 8th IN pushes the ISR)
//   op 111x011  PULL             blocking: make OSR a fresh, untouched byte (no-op if it already is)
//   op 111x100  PUSH             push the ISR now and restart the IN bit count
// Side-set drives pin1 and applies even while the instruction is stalled.
// One instruction runs per clock, plus its delay.
//
// Host side
//   TX   4-byte FIFO. MODE 0: hold the byte on the bus and raise WR. TX_TAKEN rises once the
//        byte is stored (straight away unless the FIFO is full). Drop WR; TX_TAKEN falls.
//   RX   A push copies the ISR into a holding register and raises RX_VALID. A push while
//        RX_VALID is still high is dropped and sets the sticky overrun flag.
//   MODE 1 / 2 strobe (RUN low): write low byte / high nibble of the program word at pc;
//        the MODE 2 strobe also advances pc.
//   MODE 3 strobe, bus[7]=0: execute bus[6:0] as an instruction (no delay, no side-set).
//   MODE 3 strobe, bus[7]=1: command. bus[0] release the RX holding register,
//        bus[1] clear overrun, bus[2] flush the TX FIFO and OSR.
//   The rx port shows the holding register in MODE 0 and a status byte in any other mode:
//        {overrun, rx_valid, tx_fifo_empty, stalled, pc (4 bits)}
//   Change MODE and the bus only while WR is low; hold them until WR is low again.
module piolite #(
    parameter AW   = 3,  // log2(program words): 3 = 8 words
    parameter LSBF = 1   // 1 = build the LSB-first shift option (cfg[3])
) (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [7:0] bus,       // host -> chip data
    output wire [7:0] rx,        // chip -> host: RX holding register, or status when mode != 0
    input  wire       wr,        // host strobe / TX-valid level
    input  wire [1:0] mode,      // 0 TX data, 1 load low byte, 2 load high nibble + pc++, 3 exec / command
    input  wire       run,
    output wire       tx_taken,
    output wire       rx_valid,
    input  wire       pin0_i,
    output wire [1:0] pin_o,
    output wire [1:0] pin_oe
);
  localparam N = 1 << AW;

  // ---------------------------------------------------------------- synchronisers
  // WR, RUN and PIN0 come from outside and are not aligned to clk, so each passes
  // through two flip-flops before the logic looks at it. MODE and the bus are only
  // read after the synchronised WR has been seen, by which time they are steady.
  reg [1:0] wr_sy, run_sy, p0_sy;
  reg       wr_d;
  always @(posedge clk) begin
    wr_sy  <= {wr_sy[0], wr};
    run_sy <= {run_sy[0], run};
    p0_sy  <= {p0_sy[0], pin0_i};
    wr_d   <= wr_sy[1];
  end
  wire wr_s    = wr_sy[1];
  wire run_s   = run_sy[1];
  wire pin     = p0_sy[1];
  wire wr_rise = wr_s & ~wr_d;  // high for one clock when WR goes up

  wire load_lo = wr_rise & (mode == 2'd1);
  wire load_hi = wr_rise & (mode == 2'd2);
  wire strobe3 = wr_rise & (mode == 2'd3);
  wire exec    = strobe3 & ~bus[7];
  wire cmd     = strobe3 & bus[7];
  wire cmd_ack = cmd & bus[0];
  wire cmd_clr = cmd & bus[1];
  wire cmd_fl  = cmd & bus[2];

  // ---------------------------------------------------------------- program store
  // Written at the address in pc (the state machine is halted while loading),
  // so there is no separate write pointer.
  reg [AW-1:0] pc;
  reg [11:0] mem[0:N-1];
  always @(posedge clk) begin
    if (load_lo) mem[pc][7:0] <= bus;
    if (load_hi) mem[pc][11:8] <= bus[3:0];
  end
  wire [11:0] mem_q = mem[pc];

  // ---------------------------------------------------------------- TX FIFO (4 bytes)
  reg [2:0] wp, rp;  // one bit wider than the address, to tell full from empty
  reg       taken;
  reg [7:0] fifo[0:3];
  wire f_empty = (wp == rp);
  wire f_full  = (wp[1:0] == rp[1:0]) & (wp[2] != rp[2]);
  wire f_wr    = wr_s & (mode == 2'd0) & ~taken & ~f_full;
  always @(posedge clk) if (f_wr) fifo[wp[1:0]] <= bus;
  wire [7:0] fifo_q = fifo[rp[1:0]];
  wire       txv    = ~f_empty;

  // ---------------------------------------------------------------- decode
  wire [11:0] ir    = exec ? {5'b0, bus[6:0]} : mem_q;
  wire [2:0]  f_dly = ir[11:9];
  wire        f_sen = ir[8];
  wire        f_sv  = ir[7];
  wire [6:0]  op    = ir[6:0];

  wire is_jmp  = ~op[6];
  wire is_setx = (op[6:4] == 3'b100);
  wire is_cfg  = (op[6:4] == 3'b101);
  wire is_pins = (op[6:4] == 3'b110);
  wire is_misc = (op[6:4] == 3'b111);
  wire is_outp = is_misc & (op[2:0] == 3'd0);
  wire is_outx = is_misc & (op[2:0] == 3'd1);
  wire is_in   = is_misc & (op[2:0] == 3'd2);
  wire is_pull = is_misc & (op[2:0] == 3'd3);
  wire is_push = is_misc & (op[2:0] == 3'd4);
  wire is_out  = is_outp | is_outx;

  // ---------------------------------------------------------------- state
  reg [2:0] dly;   // clocks left to wait after the last instruction
  reg [3:0] x;     // scratch counter
  reg [7:0] osr;   // output shift register
  reg [7:0] isr;   // input shift register
  reg [7:0] hold;  // RX holding register
  reg [3:0] ocnt;  // bits shifted out of the OSR so far; 8 = empty
  reg [2:0] icnt;  // bits shifted into the ISR so far
  reg       rxv, ovr;
  reg [1:0] pins;
  reg [3:0] cfg;

  wire lsb    = LSBF ? cfg[3] : 1'b0;
  wire active = exec | (run_s & (dly == 3'd0));  // an instruction is presented
  wire need   = (is_pull & (ocnt != 4'd0)) | (is_out & ocnt[3]);  // OSR must be loaded first
  wire done   = active & ~(need & ~(is_pull & txv));  // instruction completes this cycle
  wire do_out = done & is_out;
  wire do_in  = done & is_in;
  wire do_psh = done & is_push;
  // load on PULL, on OUT-with-empty-OSR (the OUT then runs next cycle), or top up in
  // the same cycle as the 8th shift when the FIFO already has the next byte
  wire do_ld   = (active & need & txv) | (do_out & (ocnt == 4'd7) & txv);
  wire obit    = lsb ? osr[0] : osr[7];
  wire stalled = active & ~exec & need & ~txv;

  wire [7:0] isr_n   = lsb ? {pin, isr[7:1]} : {isr[6:0], pin};
  wire       push    = do_psh | (do_in & (icnt == 3'd7));
  wire       take_rx = push & (~rxv | cmd_ack);

  wire xz = (x == 4'd0);
  reg  cond;
  always @*
    case (op[5:4])
      2'd0: cond = 1'b1;
      2'd1: cond = xz;
      2'd2: cond = ~xz;
      2'd3: cond = pin;
    endcase
  wire take = done & is_jmp & cond;

  // Data registers. Functionally each is written before it is read, but at power-up
  // they hold X, and in gate-level simulation that X propagates into pc/cfg/pins and
  // out through uio_out/uio_oe (and through hold to uo_out). Reset them to a known
  // value so the outputs are defined from the first clock.
  always @(posedge clk) begin
    if (!rst_n) begin
      osr  <= 8'd0;
      isr  <= 8'd0;
      hold <= 8'd0;
      x    <= 4'd0;
    end else begin
      if (do_ld) osr <= fifo_q;
      else if (do_out) osr <= lsb ? {1'b0, osr[7:1]} : {osr[6:0], 1'b0};

      if (do_in) isr <= isr_n;
      if (take_rx) hold <= do_in ? isr_n : isr;

      if (done) begin
        if (is_setx) x <= op[3:0];
        else if (is_outx) x <= {3'b0, obit};
        else if (is_jmp & (op[5:4] == 2'd2)) x <= x - 4'd1;
      end
    end
  end

  // Control registers: reset to a known state.
  always @(posedge clk) begin
    if (!rst_n) begin
      pc    <= 0;
      dly   <= 0;
      ocnt  <= 4'd8;
      icnt  <= 0;
      pins  <= 2'b11;
      cfg   <= 0;
      wp    <= 0;
      rp    <= 0;
      taken <= 0;
      rxv   <= 0;
      ovr   <= 0;
    end else begin
      // program counter
      if (take) pc <= op[AW-1:0];
      else if (load_hi | (done & ~exec)) pc <= pc + 1'b1;

      // delay counter
      if (done & ~exec) dly <= f_dly;
      else if (run_s & (dly != 3'd0)) dly <= dly - 3'd1;

      // TX FIFO pointers and handshake
      if (cmd_fl) begin
        wp <= 0;
        rp <= 0;
      end else begin
        if (f_wr) wp <= wp + 3'd1;
        if (do_ld) rp <= rp + 3'd1;
      end
      if (f_wr) taken <= 1'b1;
      else if (!wr_s) taken <= 1'b0;

      // OSR bit count
      if (cmd_fl) ocnt <= 4'd8;
      else if (do_ld) ocnt <= 4'd0;
      else if (do_out) ocnt <= ocnt + 4'd1;

      // ISR bit count, RX holding register flags
      if (do_psh) icnt <= 3'd0;
      else if (do_in) icnt <= icnt + 3'd1;
      if (take_rx) rxv <= 1'b1;
      else if (cmd_ack) rxv <= 1'b0;
      if (push & ~take_rx) ovr <= 1'b1;
      else if (cmd_clr) ovr <= 1'b0;

      // pins
      if (active & f_sen) pins[1] <= f_sv;
      if (done & is_pins) begin
        if (op[2]) pins[0] <= op[0];
        if (op[3]) pins[1] <= op[1];
      end
      if (do_out & is_outp) pins[0] <= obit;

      if (done & is_cfg) cfg <= op[3:0];
    end
  end

  wire [3:0] pc4 = {{(4 - AW) {1'b0}}, pc};  // zero-extended for the status byte
  assign rx       = (mode != 2'd0) ? {ovr, rxv, f_empty, stalled, pc4} : hold;
  assign tx_taken = taken;
  assign rx_valid = rxv;
  assign pin_o    = cfg[2] ? 2'b00 : pins;  // open-drain: only ever pull low
  assign pin_oe   = cfg[2] ? ~pins : cfg[1:0];

endmodule
