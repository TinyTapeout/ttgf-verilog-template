`default_nettype none
`timescale 1ns / 1ps

/* Simulation of the FPGA harness without the Xilinx clock primitives:
   the bridge and the chip, with the chip clock gated the way a BUFGCE would. */
module tb_fpga ();

  initial begin
    $dumpfile("tb_fpga.fst");
    $dumpvars(0, tb_fpga);
    #1;
  end

  reg  clk;
  reg  rst;
  reg  uart_rx;
  wire uart_tx;
  wire core_ce;
  wire [1:0] led;

  // Clock gate: the enable is captured while clk is low, so clk_core never glitches.
  reg ce_l;
  always @* if (!clk) ce_l = core_ce;
  wire clk_core = clk & ce_l;

  // The two PIO pins with pull-ups and an optional external driver (1 = not driving).
  reg  ext0, ext1;
  wire pin0, pin1;
  pullup (pin0);
  pullup (pin1);
  assign pin0 = ext0 ? 1'bz : 1'b0;
  assign pin1 = ext1 ? 1'bz : 1'b0;

  piolite_fpga #(
      .CLKS_PER_BIT(8)  // fast serial for simulation
  ) dut (
      .clk     (clk),
      .rst     (rst),
      .core_ce (core_ce),
      .clk_core(clk_core),
      .uart_rx (uart_rx),
      .uart_tx (uart_tx),
      .pin0    (pin0),
      .pin1    (pin1),
      .led     (led)
  );

endmodule
