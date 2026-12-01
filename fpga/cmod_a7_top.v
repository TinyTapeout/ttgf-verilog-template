/*
 * SPDX-License-Identifier: Apache-2.0
 *
 * Digilent Cmod A7 top level for trying piolite on an FPGA.
 * FPGA test harness only; this file is not part of the chip.
 *
 *   USB serial port  <->  bridge  <->  chip host pins
 *   DIP pin 1 (pio1) = PIN0, DIP pin 2 (pio2) = PIN1, both with weak pull-ups
 *   LED1 follows PIN0, LED2 follows PIN1, BTN0 resets everything
 */

`default_nettype none

module cmod_a7_top (
    input  wire       sysclk,        // 12 MHz oscillator
    input  wire [1:0] btn,
    output wire [1:0] led,
    input  wire       uart_txd_in,   // from the PC
    output wire       uart_rxd_out,  // to the PC
    inout  wire       pio1,          // PIN0
    inout  wire       pio2           // PIN1
);

  // 12 MHz -> 24 MHz. 24 MHz divides to exactly 8 MHz (WS2812) and 1.2 MHz (I2C),
  // and to within 0.2% of 921.6 kHz (115200 baud UART).
  wire clk_fb, clk24, locked, clk, clk_core, core_ce;
  MMCME2_BASE #(
      .CLKIN1_PERIOD   (83.333),
      .CLKFBOUT_MULT_F (62.5),    // VCO = 750 MHz
      .DIVCLK_DIVIDE   (1),
      .CLKOUT0_DIVIDE_F(31.25)    // 750 / 31.25 = 24 MHz
  ) mmcm (
      .CLKIN1  (sysclk),
      .CLKFBIN (clk_fb),
      .CLKFBOUT(clk_fb),
      .CLKOUT0 (clk24),
      .LOCKED  (locked),
      .PWRDWN  (1'b0),
      .RST     (1'b0)
  );
  BUFG   clk_buf  (.I(clk24), .O(clk));
  BUFGCE core_buf (.I(clk24), .CE(core_ce), .O(clk_core));  // the chip's clock

  // Hold reset until the clock is stable; BTN0 resets too.
  reg [3:0] rst_sr = 4'hF;
  always @(posedge clk) rst_sr <= {rst_sr[2:0], ~locked | btn[0]};

  piolite_fpga #(
      .CLKS_PER_BIT(208)  // 24 MHz / 115200 baud
  ) harness (
      .clk     (clk),
      .rst     (rst_sr[3]),
      .core_ce (core_ce),
      .clk_core(clk_core),
      .uart_rx (uart_txd_in),
      .uart_tx (uart_rxd_out),
      .pin0    (pio1),
      .pin1    (pio2),
      .led     (led)
  );

  wire _unused = &{btn[1], 1'b0};

endmodule
