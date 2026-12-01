/*
 * Copyright (c) 2026 Erik Fast & Petri Fast
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_ducttaperobotics_piolite (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  // Pin map
  //   ui_in[7:0]   byte from the host (TX data, program byte, instruction or command)
  //   uo_out[7:0]  received byte in MODE 0, status byte in any other mode
  //   uio[0]  PIN0      in/out  UART TX or RX, I2C SDA
  //   uio[1]  PIN1      out     WS2812 data, I2C SCL
  //   uio[2]  WR        in      host strobe
  //   uio[3]  MODE0     in
  //   uio[4]  MODE1     in
  //   uio[5]  TX_TAKEN  out
  //   uio[6]  RX_VALID  out
  //   uio[7]  RUN       in
  wire [7:0] rx;
  wire [1:0] pin_o;
  wire [1:0] pin_oe;
  wire       tx_taken;
  wire       rx_valid;

  // The state machine itself lives in piolite.v
  piolite core (
      .clk     (clk),
      .rst_n   (rst_n),
      .bus     (ui_in),
      .rx      (rx),
      .wr      (uio_in[2]),
      .mode    (uio_in[4:3]),
      .run     (uio_in[7]),
      .tx_taken(tx_taken),
      .rx_valid(rx_valid),
      .pin0_i  (uio_in[0]),
      .pin_o   (pin_o),
      .pin_oe  (pin_oe)
  );

  // All output pins must be assigned. If not used, assign to 0.
  assign uo_out  = rx;
  assign uio_out = {1'b0, rx_valid, tx_taken, 3'b000, pin_o};
  assign uio_oe  = {1'b0, 2'b11, 3'b000, pin_oe};

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, uio_in[6:5], uio_in[1], 1'b0};

endmodule
