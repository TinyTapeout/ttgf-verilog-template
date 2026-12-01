/*
 * SPDX-License-Identifier: Apache-2.0
 *
 * piolite_fpga: the chip's top module (tt_um_piolite, exactly as it will be taped out)
 * wired to the serial bridge. Board-independent; the board file supplies the clocks.
 * FPGA test harness only; this file is not part of the chip.
 */

`default_nettype none

module piolite_fpga #(
    parameter CLKS_PER_BIT = 208
) (
    input  wire clk,        // bridge clock (24 MHz on the Cmod A7)
    input  wire rst,        // synchronous, active high
    output wire core_ce,    // enable for the chip clock buffer
    input  wire clk_core,   // clk gated by core_ce
    input  wire uart_rx,
    output wire uart_tx,
    inout  wire pin0,
    inout  wire pin1,
    output wire [1:0] led   // led[0] follows PIN0, led[1] follows PIN1
);

  wire [7:0] bus, uo_out, uio_out, uio_oe;
  wire [1:0] mode;
  wire wr, run, core_rst_n;

  // The two PIO pins are bidirectional: drive them only when the chip asks to.
  assign pin0 = uio_oe[0] ? uio_out[0] : 1'bz;
  assign pin1 = uio_oe[1] ? uio_out[1] : 1'bz;
  assign led  = {pin1, pin0};

  piolite_bridge #(
      .CLKS_PER_BIT(CLKS_PER_BIT)
  ) bridge (
      .clk       (clk),
      .rst       (rst),
      .uart_rx   (uart_rx),
      .uart_tx   (uart_tx),
      .core_ce   (core_ce),
      .core_rst_n(core_rst_n),
      .bus       (bus),
      .wr        (wr),
      .mode      (mode),
      .run       (run),
      .uo        (uo_out),
      .tx_taken  (uio_out[5]),
      .rx_valid  (uio_out[6]),
      .pin0      (pin0),
      .pin1      (pin1)
  );

  tt_um_ducttaperobotics_piolite chip (
      .ui_in  (bus),
      .uo_out (uo_out),
      .uio_in ({run, 2'b00, mode, wr, pin1, pin0}),
      .uio_out(uio_out),
      .uio_oe (uio_oe),
      .ena    (1'b1),
      .clk    (clk_core),
      .rst_n  (core_rst_n)
  );

  wire _unused = &{uio_out[7], uio_out[4:2], uio_oe[7:2], 1'b0};

endmodule
