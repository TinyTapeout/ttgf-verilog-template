/*
 * SPDX-License-Identifier: Apache-2.0
 *
 * piolite_bridge: lets a PC play the part of the host microcontroller over a serial port.
 * FPGA test harness only; this file is not part of the chip.
 *
 * Serial format: 8 data bits, no parity, 1 stop bit. Every command gets a reply.
 *
 *   00            ping                               -> 5A
 *   01 b          set control lines: b[1:0] = MODE, b[2] = RUN    -> 4B ('K')
 *   02 b          strobe: put b on the bus and pulse WR           -> 4B
 *   03 b          send a TX byte (MODE must be 0)                 -> 4B, or 46 ('F') if the FIFO stayed full
 *   04            read                               -> uo_out, then {0000, PIN1, PIN0, RX_VALID, TX_TAKEN}
 *   05 lo mid hi  set the clock divider: chip clock = clk / divider  -> 4B
 *   06            reset the chip and the control lines            -> 4B
 *   07 n          wait n chip clocks                              -> 4B
 *   anything else                                    -> 3F ('?')
 */

`default_nettype none

module piolite_bridge #(
    parameter CLKS_PER_BIT = 208  // clk frequency / baud rate: 24 MHz / 115200
) (
    input  wire       clk,
    input  wire       rst,         // synchronous, active high
    input  wire       uart_rx,
    output wire       uart_tx,
    output reg        core_ce,     // one clk-wide pulse for every chip clock
    output reg        core_rst_n,
    output reg  [7:0] bus,         // chip host pins
    output reg        wr,
    output reg  [1:0] mode,
    output reg        run,
    input  wire [7:0] uo,
    input  wire       tx_taken,
    input  wire       rx_valid,
    input  wire       pin0,
    input  wire       pin1
);

  // ---------------------------------------------------------------- input synchronisers
  reg [1:0] rx_sy, taken_sy, rxv_sy, p0_sy, p1_sy;
  reg [7:0] uo_r;
  always @(posedge clk) begin
    rx_sy    <= {rx_sy[0], uart_rx};
    taken_sy <= {taken_sy[0], tx_taken};
    rxv_sy   <= {rxv_sy[0], rx_valid};
    p0_sy    <= {p0_sy[0], pin0};
    p1_sy    <= {p1_sy[0], pin1};
    uo_r     <= uo;
  end
  wire rxd     = rx_sy[1];
  wire taken_s = taken_sy[1];

  // ---------------------------------------------------------------- serial receiver
  reg [15:0] rx_cnt;
  reg [3:0]  rx_bit;
  reg        rx_busy;
  reg [7:0]  rx_sh, rx_byte;
  reg        rx_stb;  // high for one clock when rx_byte holds a new byte
  always @(posedge clk) begin
    rx_stb <= 1'b0;
    if (rst) begin
      rx_busy <= 1'b0;
    end else if (!rx_busy) begin
      if (!rxd) begin  // start bit: come back in the middle of it
        rx_busy <= 1'b1;
        rx_cnt  <= CLKS_PER_BIT / 2;
        rx_bit  <= 4'd0;
      end
    end else if (rx_cnt != 16'd0) begin
      rx_cnt <= rx_cnt - 16'd1;
    end else begin
      rx_cnt <= CLKS_PER_BIT - 1;
      if (rx_bit == 4'd0) begin
        if (rxd) rx_busy <= 1'b0;  // it was a glitch
        else rx_bit <= 4'd1;
      end else if (rx_bit <= 4'd8) begin
        rx_sh  <= {rxd, rx_sh[7:1]};
        rx_bit <= rx_bit + 4'd1;
      end else begin  // stop bit
        rx_busy <= 1'b0;
        if (rxd) begin
          rx_byte <= rx_sh;
          rx_stb  <= 1'b1;
        end
      end
    end
  end

  // ---------------------------------------------------------------- serial transmitter
  reg [15:0] tx_cnt;
  reg [3:0]  tx_bit;
  reg [9:0]  tx_sh;
  reg        tx_busy;
  reg        tx_start;
  reg [7:0]  tx_data;
  assign uart_tx = tx_busy ? tx_sh[0] : 1'b1;
  always @(posedge clk) begin
    if (rst) begin
      tx_busy <= 1'b0;
    end else if (!tx_busy) begin
      if (tx_start) begin
        tx_sh   <= {1'b1, tx_data, 1'b0};  // stop, data, start
        tx_bit  <= 4'd0;
        tx_cnt  <= CLKS_PER_BIT - 1;
        tx_busy <= 1'b1;
      end
    end else if (tx_cnt != 16'd0) begin
      tx_cnt <= tx_cnt - 16'd1;
    end else begin
      tx_cnt <= CLKS_PER_BIT - 1;
      tx_sh  <= {1'b1, tx_sh[9:1]};
      if (tx_bit == 4'd9) tx_busy <= 1'b0;
      else tx_bit <= tx_bit + 4'd1;
    end
  end

  // ---------------------------------------------------------------- chip clock divider
  reg [23:0] div;  // chip clock = clk / div
  reg [23:0] div_cnt;
  always @(posedge clk) begin
    if (rst) begin
      div_cnt <= 24'd0;
      core_ce <= 1'b0;
    end else if (div_cnt == 24'd0) begin
      core_ce <= 1'b1;
      div_cnt <= div - 24'd1;
    end else begin
      core_ce <= 1'b0;
      div_cnt <= div_cnt - 24'd1;
    end
  end

  // ---------------------------------------------------------------- command handler
  localparam S_IDLE = 3'd0, S_ARGS = 3'd1, S_RUN = 3'd2, S_WAIT = 3'd3, S_UNTIL = 3'd4,
             S_REPLY = 3'd5, S_SENT = 3'd6;
  localparam OK = 8'h4B, FULL = 8'h46, WHAT = 8'h3F, PONG = 8'h5A;

  reg [2:0] state;
  reg [2:0] phase;
  reg [7:0] cmd, a0, a1, a2;
  reg [1:0] need, got;
  reg [8:0] wcnt;        // chip clocks left to wait
  reg       until_level;
  reg       hit;
  reg [7:0] reply0, reply1;
  reg       two;         // the reply has a second byte

  always @(posedge clk) begin
    tx_start <= 1'b0;
    if (rst) begin
      state      <= S_IDLE;
      core_rst_n <= 1'b0;  // the chip stays in reset until the PC sends command 06
      bus        <= 8'd0;
      wr         <= 1'b0;
      mode       <= 2'd0;
      run        <= 1'b0;
      div        <= 24'd3;  // 8 MHz from 24 MHz
    end else begin
      case (state)
        S_IDLE:
        if (rx_stb) begin
          cmd   <= rx_byte;
          got   <= 2'd0;
          phase <= 3'd0;
          two   <= 1'b0;
          case (rx_byte)
            8'h01, 8'h02, 8'h03, 8'h07: begin
              need  <= 2'd1;
              state <= S_ARGS;
            end
            8'h05: begin
              need  <= 2'd3;
              state <= S_ARGS;
            end
            8'h00, 8'h04, 8'h06: state <= S_RUN;
            default: begin
              reply0 <= WHAT;
              state  <= S_REPLY;
            end
          endcase
        end

        S_ARGS:
        if (rx_stb) begin
          case (got)
            2'd0: a0 <= rx_byte;
            2'd1: a1 <= rx_byte;
            default: a2 <= rx_byte;
          endcase
          got <= got + 2'd1;
          if (got + 2'd1 == need) state <= S_RUN;
        end

        S_RUN:
        case (cmd)
          8'h00: begin
            reply0 <= PONG;
            state  <= S_REPLY;
          end

          8'h01: begin
            mode   <= a0[1:0];
            run    <= a0[2];
            reply0 <= OK;
            state  <= S_REPLY;
          end

          8'h02:  // strobe: bus settles, WR high for 6 chip clocks, low for 4
          case (phase)
            3'd0: begin bus <= a0;   wcnt <= 9'd2; phase <= 3'd1; state <= S_WAIT; end
            3'd1: begin wr  <= 1'b1; wcnt <= 9'd6; phase <= 3'd2; state <= S_WAIT; end
            3'd2: begin wr  <= 1'b0; wcnt <= 9'd4; phase <= 3'd3; state <= S_WAIT; end
            default: begin reply0 <= OK; state <= S_REPLY; end
          endcase

          8'h03:  // TX byte: raise WR, wait for TX_TAKEN, drop WR, wait for it to fall
          case (phase)
            3'd0: begin bus <= a0; wcnt <= 9'd2; phase <= 3'd1; state <= S_WAIT; end
            3'd1: begin
              wr <= 1'b1; until_level <= 1'b1; wcnt <= 9'd64; phase <= 3'd2; state <= S_UNTIL;
            end
            3'd2: begin
              a1 <= {7'd0, hit};
              wr <= 1'b0; until_level <= 1'b0; wcnt <= 9'd64; phase <= 3'd3; state <= S_UNTIL;
            end
            3'd3: begin wcnt <= 9'd4; phase <= 3'd4; state <= S_WAIT; end
            default: begin reply0 <= a1[0] ? OK : FULL; state <= S_REPLY; end
          endcase

          8'h04: begin
            reply0 <= uo_r;
            reply1 <= {4'd0, p1_sy[1], p0_sy[1], rxv_sy[1], taken_s};
            two    <= 1'b1;
            state  <= S_REPLY;
          end

          8'h05: begin
            div    <= ({a2, a1, a0} == 24'd0) ? 24'd1 : {a2, a1, a0};
            reply0 <= OK;
            state  <= S_REPLY;
          end

          8'h06:
          case (phase)
            3'd0: begin
              core_rst_n <= 1'b0;
              bus <= 8'd0; wr <= 1'b0; mode <= 2'd0; run <= 1'b0;
              wcnt <= 9'd12; phase <= 3'd1; state <= S_WAIT;
            end
            3'd1: begin core_rst_n <= 1'b1; wcnt <= 9'd4; phase <= 3'd2; state <= S_WAIT; end
            default: begin reply0 <= OK; state <= S_REPLY; end
          endcase

          8'h07:
          if (phase == 3'd0 && a0 != 8'd0) begin
            wcnt <= {1'b0, a0}; phase <= 3'd1; state <= S_WAIT;
          end else begin
            reply0 <= OK; state <= S_REPLY;
          end

          default: begin
            reply0 <= WHAT;
            state  <= S_REPLY;
          end
        endcase

        S_WAIT:  // let wcnt chip clocks pass
        if (core_ce) begin
          if (wcnt <= 9'd1) state <= S_RUN;
          else wcnt <= wcnt - 9'd1;
        end

        S_UNTIL:  // wait for TX_TAKEN to reach until_level, at most wcnt chip clocks
        if (taken_s == until_level) begin
          hit   <= 1'b1;
          state <= S_RUN;
        end else if (core_ce) begin
          if (wcnt <= 9'd1) begin
            hit   <= 1'b0;
            state <= S_RUN;
          end else wcnt <= wcnt - 9'd1;
        end

        S_REPLY:
        if (!tx_busy) begin
          tx_data  <= reply0;
          tx_start <= 1'b1;
          state    <= S_SENT;
        end

        S_SENT:
        if (!tx_start && !tx_busy) begin
          if (two) begin
            reply0 <= reply1;
            two    <= 1'b0;
            state  <= S_REPLY;
          end else state <= S_IDLE;
        end

        default: state <= S_IDLE;
      endcase
    end
  end

endmodule
