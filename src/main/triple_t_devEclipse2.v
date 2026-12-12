/*

        new register/buffer


        ui 0 is a mode switch to switch to pure interface mode when high, with the uio acting as 8 bit wide micro op intake and the same 3 paramed opcode    1111 : write from register space to staging buffer param 0 : buffer index (read 3 entries), param 1,2: register locations
        acts as a transmission stage with uio as primary data bus and uo 0 , ui 1 as handshakes
        so transmission side assert their handshake pin first when bus is ready, and receiving side assert handshake once done reading
        on seeing rcv handshake, transmission de asserts handshake, and rcv on transmission side deassert also deassert, marking it ready for the next transaction

            staging buffer : 16 entries, 2 bytes = 32 bytes
            #since the length of each command is known, we can pack them slightly tighter
                up to 2 0 param (1 byte ops)
                up to 1 any other param count
        interface connects the multiple possible command intake pathes into one, and also helps cross the clock domain
        spi 0 flash (1/2 clock or possibly full)
        spi 1 (1/2 clock or possibly full)
        qspi (2 of them at 1/2 clock)
        ospi octalram (1/4 clock quad pump)
        brains (1/4 clock)

        
        normal trits
        (msb to lsb)
        12 trits A{a2,a1,a0}
        a0-2 are 8 byte 4 trit nibbles
        12 trits B{b2,b1,b0}
        b0-2 are 8 byte 4 trit nibbles

        but when packed into memory it's stored like
        {a2,a1} <- 2 byte word
        {a0,b0} <- notice how the lsbs are packed together
        {b2,b1}
        this would theoretically* get about the same unpacking complexity for both

        #all chip selects are driven by gpio

        device addresses
        0 : spi 1
        1 : qspi 0 (usually used for ssram)
        2 : qspi 1 (usually used for screen)
        3 : ospi  (when applicable) (octalram psram)
        4 : spi 0 (when applicable) (boot flash)

        

        since octalram reads 2 byte bursts, it effectively delivers 1 operation per read
        qspi ssram needs to run 4 times to get the data

        since the flash has a set jump point, we can use part of it as a device routine.


        the bridge chipset runs at full clock

        !new key feature! : the 0th register now exists, as the old stack pc

        0 param
        0100 : end chipset work (pop stack)
        1001 : hold until ospi/ ospi state machine finishes current job (can be read, write or refresh)
        1110 : octalram refresh
        1111 : bank switch

        1 param (some of them can be intercepted by the bridge chipset)
        *remember chip select is driven separately as any normal gpio event
        0100 : switch command intake path, param is device id
        1001 : take in next 24 bits as a 12 trit imm, store it at register index
        1010 : spi 0 stream information from 12 trit address
        1011 : wait device idle/ ready or send data (3 bits address + 1 bit idle or data ready),to see if a device routine has finished and it can allow the brains to do it's thing from it's command intake
            0000 : spi  1   wait idle
            0001 : spi  1   wait ready
            0010 : qspi 0   wait idle
            0011 : qspi 0   wait ready
            0100 : qspi 1   wait idle
            0101 : qspi 1   wait ready
            0110 : ospi     wait idle
            0111 : ospi     wait ready
            1000 : spi  0   wait idle
            1001 : spi  0   wait ready
            
            1010 : spi  1   transmit data
            1011 : spi  1   transmit data
            1100 : qspi 0   transmit data
            1101 : qspi 0   transmit data
            1110 : qspi 1   transmit data
            1111 : qspi 1   transmit data
        1100 : hold 12 trits as extended memory address for ospi psram read
        1101 : read staging buffer as commands starting from index
        1110 : set pin modes (this takes priority over pin read/set stuff)
                0000: uio 7:0 to ospi
                0001: uio 7:0 to all gpio
                0010: uio 7:0 : qspi 1 active
                0011: uio 7:0 : qspi 0 active
                010x: bank switch between gpio input and bus inputs 
                        bank switch:
                        ui_1 switch between gpio input and bus_data_in_0 (which directly feeds 4 bit bus data into staging buffer) (x = 0 : gpio inout, x = 1 : bus data in )
                        ui_2 switch between gpio input and bus_data_in_1 
                        ui_3 switch between gpio input and bus_data_in_2
                        ui_4 switch between gpio input and bus_data_in_3
                        ui_5 switch between gpio input and bus_data_ready (when ui_5 is high and it's mode is bus data ready, ui_1-4 input data is dropped inside staging buffer)
                        ui_6 switch between spi1 miso  and bus_data_addr (when ui_6 is high and it's mode is bus data addr, ui_1-4 input data acts as staging buffer address for next input data to drop inside)
                        for this input system, when the data finishes writing to staging buffer, bus data ready must fall low and go back up before it is latched again
                        combined with the allowed reading of ui_in in any mode, a software handshake can be designed
                        the 4 bit feed needs to be properly expanded into 16 bit, with each valid transaction filling it up slightly, filling it 4 bits at a time
                        every time the bank switches, the counter resets to 0
                        stall bridge for 1 clock while this executes
                011x: uo_7 switch between gpio output and spi1 mosi
                100x: uo_1 switch between gpio output and dedicated octalram chip select
                101x: uo_3 switch between spi 0 cs and gpio
                110x: uio 7:0 : qspi 1 active, qspi 0 (uio 3:0) used as bus_data_in_4-7 (doubles the data bus! (in exchange for 1 less qspi device))
                111x: uo_4 switch between gpio and data bus acknowlege
                
        1111 : begin chipset work (pc incremented and sent to 0th register with another operation beforehand), source pc from param 1


        2 param
        1000 : io protocols
        for io protocols, param 1 :
            0000 : qspi 0 latch data with 12 trit register (ternary 1 as binary 1 ,bias ternary 0 as binary 0, ternary -1 as binary 0)
            0001 : qspi 1 latch data with 12 trit register (ternary 1 as binary 1 ,bias ternary 0 as binary 0, ternary -1 as binary 0)
            0010 : qspi 0 latch data with 16 bit immediate (used by spi 0, aka flash read)
            0011 : qspi 1 latch data with 16 bit immediate (used by spi 0)
            0100 : qspi 0 latch data with 4 bit immediate (used by spi 0)
            0101 : qspi 1 latch data with 4 bit immediate (used by spi 0)
            0110 : spi  1 latch data with 4 trit register (ternary 1 as binary 1 ,bias ternary 0 as binary 0, ternary -1 as binary 0)
            0111 : spi  1 latch data with 4 bit immediate immediate
            1000 : qspi 0 latch data with 16 bit staging buffer
            1001 : qspi 1 latch data with 16 bit staging buffer
            1010 : spi  1 latch data with 16 bit staging buffer
        1001 : memory read/write to address (param 1 is 4 trit register id of write address used in conj with latched 12 trits, lsb is r/w toggle), (param2 is 4 bit staging buffer address)
        1010 : pin read/set, param 1: pin index, param 2: 1 trit address to save result/read from, lsb: read/set 
                since its 24 pins with 8 dedicated inputs and outputs, they drop into 16 perfectly (ui_in can be read perfectly even if it's mode is not actively set )
                use pin set on uio[i] sets uio_oe[i] = 1 (output) and writes the bit; pin read on uio[i] sets uio_oe[i] = 0 (input) first
        1011 : spi device read data to staging buffer (3 bit address, lsb is non blocking/ blocking transmit),  4 bit staging buffer address
        1110 : 

        3 param
        0111 : conditional 3 way jump, param 0 is {3 trit address,1 bit use mask}, param 1 is pc switch if it's unknown, param 2 is pc switch if it's false, and the program proceeds normally if it's true
        1101 : write from staging buffer to register space param 0 : buffer index (read 3 entries), param 1,2: save to register locations
        1110 : memory read/write from address (param 0 4 trits + r/w toggle) plus cached extended memory address, 12 t addr (param 1), 12 t addr (param 2) (for this you can call the invalid address 15 to silently drop the write/read)
        1111 : write from register space to staging buffer param 0 : buffer index (read 3 entries), param 1,2: register locations

        alternate bank stuff

        (on alt bank lock)
        spudreg_read
        spudreg_write 

    */

`default_nettype none

module tt_um_triple_t_devEclipse2 (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,    // 50 MHz master clock
    input  wire       rst_n
);

//clock wall
//like the blackwall
wire        sys_rst_n, clk_div4;
wire        host_hsk_sync, bus_rdy_sync, bus_rdy_rise;
wire        latch_psram_base;
wire [2:0]  meta_stride;
wire [19:0] bin_addr_20b;
wire [23:0] psram_addr_24b, flash_addr_24b;

wire [23:0] sb_rd_12t_data_a;
wire [7:0]  sb_rd_4t_data;

wire core_ce_brain;
wire core_ce_bridge;
wire sclk_phase;


reg select_design;
always@(posedge clk) begin
    if(!rst_n) begin
       select_design <= ui_in[0]; 
    end
end

clock_addr_wall u_wall (
    .clk              (clk),
    .rst_n            (rst_n),
    .ui0_raw          (select_design),
    .ui1_raw          (ui_in[1]),
    .ui5_raw          (ui_in[5]),
    .sys_rst_n        (sys_rst_n),
    .clk_div4         (clk_div4),
    .pure_if_mode     (),
    .host_hsk_sync    (host_hsk_sync),
    .bus_rdy_sync     (bus_rdy_sync),
    .bus_rdy_rise     (bus_rdy_rise),
    .base_addr_12t    (sb_rd_12t_data_a),
    .latch_psram_base (latch_psram_base),
    .offset_addr_4t   (sb_rd_4t_data),
    .flash_stride     (meta_stride),
    .bin_addr_20b     (bin_addr_20b),
    .psram_addr_24b   (psram_addr_24b),
    .flash_addr_24b   (flash_addr_24b),
    .core_ce_brains(core_ce_brain),
    .core_ce_bridge(core_ce_bridge),
    .sclk_phase (sclk_phase)
);

// Synchronous 25 MHz half-clock for t3_harness
    reg clk_div2;
    always @(posedge clk) begin
        if (!sys_rst_n) clk_div2 <= 1'b0;
        else            clk_div2 <= ~clk_div2;
    end

    wire imux_sel = select_design; //active means select his not mine
    wire [7:0] t3_uo_out, t3_uio_out, t3_uio_oe;
    wire [7:0] spud_uo_out, spud_uio_out, spud_uio_oe;
    assign uo_out  = imux_sel ? spud_uo_out : t3_uo_out;
    assign uio_out = imux_sel ? spud_uio_out: t3_uio_out;
    assign uio_oe  = imux_sel ? spud_uio_oe : t3_uio_oe;

    // Route u_pinmux to t3_uo_out / t3_uio_out / t3_uio_oe, then mux with u_harness
    wire [7:0] spud_A;
    wire [7:0] spud_B;
    wire  [7:0] harness_read;
    wire       t3_update, spudx_update;

    wire       ms0w0, ms0w1, ms1w0, ms1w1, ss0w0, ss0w1, ss1w0, ss1w1;
    wire [6:0] ms0a0, ms0a1, ms1a0, ms1a1, ss0a0, ss0a1, ss1a0, ss1a1;
    wire [7:0] ms0i0, ms0i1, ms1i0, ms1i1, ss0i0, ss0i1, ss1i0, ss1i1;
    wire [7:0] ms0o0, ms0o1, ms1o0, ms1o1, ss0o0, ss0o1, ss1o0, ss1o1;
    wire spud_o_unused;


    t3_harness u_harness (
        .clk     (clk_div2),
        .rst_n   (sys_rst_n && select_design), // Held in reset when Triple-T is active (select_design == 0)
        .ui_in   (ui_in),
        .uo_out  (spud_uo_out),
        .uio_in  (uio_in),
        .uio_out (spud_uio_out),
        .uio_oe  (spud_uio_oe),

        // T3 Handshake & Data Interface
        .t3_a    (spud_A),
        .t3_b    (spud_B),
        .t3_q    (harness_read),
        .t3ps    (t3_update),                  // Slave handshake (T3 -> Harness)
        .t3pm    (spudx_update),               // Master handshake (Harness -> T3)

        .ms0w0 (ms0w0), .ms0a0 (ms0a0), .ms0i0 (ms0i0), .ms0o0 (ms0o0),
        .ms0w1 (ms0w1), .ms0a1 (ms0a1), .ms0i1 (ms0i1), .ms0o1 (ms0o1),
        .ms1w0 (ms1w0), .ms1a0 (ms1a0), .ms1i0 (ms1i0), .ms1o0 (ms1o0),
        .ms1w1 (ms1w1), .ms1a1 (ms1a1), .ms1i1 (ms1i1), .ms1o1 (ms1o1),

        .ss0w0 (ss0w0), .ss0a0 (ss0a0), .ss0i0 (ss0i0), .ss0o0 (ss0o0),
        .ss0w1 (ss0w1), .ss0a1 (ss0a1), .ss0i1 (ss0i1), .ss0o1 (ss0o1),
        .ss1w0 (ss1w0), .ss1a0 (ss1a0), .ss1i0 (ss1i0), .ss1o0 (ss1o0),
        .ss1w1 (ss1w1), .ss1a1 (ss1a1), .ss1i1 (ss1i1), .ss1o1 (ss1o1)
    );
    //sram macros
    //2xdp, 1xsp

    //single port
    wire        sram_mode;
    //theres less flexability on this to save clock cycles
    //alternate mode : 2 12 trit banks, 2 command banks
    //for the 12 trit banks, use a consecutive read to get 4 bytes and ignore the 4th one for 12 trits
    //since we are running at half clock this does not matter a lot

    //t3 sram control 
    // wire [6:0]  t3_sram_addr;      //address 1
    // wire [6:0]  t3_sram_addr_p2 = t3_sram_addr + 7'd1; //the nezt addresss
    // wire        t3_sram_we;        // 12 trit we 
    // wire        t3_sram3_we;       // 4th bank we
    // wire [23:0] t3_sram_wdata;     // {ss0, ms1, ms0}
    // wire [7:0]  t3_sram3_wdata;    // 4th bank (ss1) write data

    //you can read 2 at basically the same time
    wire [23:0] t3_sram_rdata   = {ss0o0, ms1o0, ms0o0};    //12 trit 1
    wire [23:0] t3_sram_rdata_p2 = {ss0o1, ms1o1, ms0o1};   //12 trit 2
    wire [15:0] t3_sram3_code   = {ss1o0, ss1o1};           //16 bit instr fetch
    //the instruction port is fed thru the same bank
    //uses additional commands to switch intake to here and switch back out

    //chipset bridge stuffs
    wire [6:0]  t3_data_addr;    // 0..63 (64 x 12-trit words across ms0 + ms1)
    wire        t3_data_we;      // Active-high write enable from chipset_bridge
    wire [23:0] t3_data_wdata;   // 12-trit write data

    wire [6:0]  t3_code_addr;    // 0..127 (128 x 16-bit instructions across ss0 + ss1)
    wire        t3_code_we;      // Active-high write enable (for loading code into SRAM)
    wire [15:0] t3_code_wdata;   // 16-bit instruction write data


    wire periph_rst_n = sys_rst_n && !select_design;
    //data bank 0

    // Readout muxes (connect to chipset_bridge)
    wire [23:0] t3_data_rdata = sram_mode ? {ss0o0, ms1o0, ms0o0}  // Mode 1: 3-bank (128 x 12t)
                                          : {ms0o1, ms1o0, ms0o0}; // Mode 0: 2-bank (64 x 12t)

    wire [15:0] t3_code_rdata = sram_mode ? {ss1o0, ss1o1}         // Mode 1: 1-bank (64 x 16b)
                                          : {ss0o0, ss1o0};        // Mode 0: 2-bank (128 x 16b)
    DP8TRBlock_128x8 u_sram_ms0 (
        .a1   (imux_sel ? ms0a0 : (sram_mode ? t3_data_addr : {t3_data_addr[5:0], 1'b0})),
        .d1   (imux_sel ? ms0i0 : t3_data_wdata[7:0]),
        .we1  (imux_sel ? ms0w0 : t3_data_we),
        .clk1 (clk_div2),
        .q1   (ms0o0),

        .a2   (imux_sel ? ms0a1 : {t3_data_addr[5:0], 1'b1}),
        .d2   (imux_sel ? ms0i1 : t3_data_wdata[23:16]),
        .we2  (imux_sel ? ms0w1 : (!sram_mode && t3_data_we)),
        .clk2 (clk_div2),
        .q2   (ms0o1)
    );

    // Bank 1: ms1 (Data [15:8] on P1; P2 idle for T3)
    DP8TRBlock_128x8 u_sram_ms1 (
        .a1   (imux_sel ? ms1a0 : (sram_mode ? t3_data_addr : {t3_data_addr[5:0], 1'b0})),
        .d1   (imux_sel ? ms1i0 : t3_data_wdata[15:8]),
        .we1  (imux_sel ? ms1w0 : t3_data_we),
        .clk1 (clk_div2),
        .q1   (ms1o0),

        .a2   (imux_sel ? ms1a1 : 7'd0),
        .d2   (imux_sel ? ms1i1 : 8'hAA),
        .we2  (imux_sel ? ms1w1 : 1'b0),
        .clk2 (clk_div2),
        .q2   (ms1o1)
    );

    // Bank 2: ss0 (Mode-0 Code [15:8] on P1; Mode-1 Data [23:16] on P1)
    DP8TRBlock_128x8 u_sram_ss0 (
        .a1   (imux_sel ? ss0a0 : (sram_mode ? t3_data_addr        : t3_code_addr)),
        .d1   (imux_sel ? ss0i0 : (sram_mode ? t3_data_wdata[23:16] : t3_code_wdata[15:8])),
        .we1  (imux_sel ? ss0w0 : (sram_mode ? t3_data_we          : t3_code_we)),
        .clk1 (clk_div2),
        .q1   (ss0o0),

        .a2   (imux_sel ? ss0a1 : 7'd0),
        .d2   (imux_sel ? ss0i1 : 8'h00),
        .we2  (imux_sel ? ss0w1 : 1'b0),
        .clk2 (clk_div2),
        .q2   (ss0o1)
    );

    // Bank 3: ss1 (Mode-0 Code [7:0] on P1; Mode-1 Code [15:8] on P1 & [7:0] on P2)
    DP8TRBlock_128x8 u_sram_ss1 (
        .a1   (imux_sel ? ss1a0 : (sram_mode ? {t3_code_addr[5:0], 1'b0} : t3_code_addr)),
        .d1   (imux_sel ? ss1i0 : (sram_mode ? t3_code_wdata[15:8]       : t3_code_wdata[7:0])),
        .we1  (imux_sel ? ss1w0 : t3_code_we),
        .clk1 (clk_div2),
        .q1   (ss1o0),

        .a2   (imux_sel ? ss1a1 : {t3_code_addr[5:0], 1'b1}),
        .d2   (imux_sel ? ss1i1 : t3_code_wdata[7:0]),
        .we2  (imux_sel ? ss1w1 : (sram_mode && t3_code_we)),
        .clk2 (clk_div2),
        .q2   (ss1o1)
    );
    //spud stuff

    /*
        spudding about
        new alt bank command
        spud register read
        spud register write
    */
    //hate working on this one
    wire        opi_req, opi_rw, opi_short_2b, opi_done;
    wire [23:0] opi_addr;
    wire [47:0] opi_wdata, opi_rdata;
    wire [2:0]  opi_status;
    wire        opi_cs_n, opi_sclk, opi_sio_oe, opi_dqsm_out, opi_dqsm_oe;
    wire [7:0]  opi_sio_in, opi_sio_out;

    octalram_opi_ctrl u_opi (
        .clk          (clk),
        .rst_n        (periph_rst_n),
        .req          (opi_req),
        .rw           (opi_rw),
        .short_2b     (opi_short_2b),
        .addr_in      (opi_addr),
        .data_in      (opi_wdata),
        .data_out     (opi_rdata),
        .data_ready   (opi_done),
        .status       (opi_status),
        .opi_cs_n     (opi_cs_n),
        .opi_sclk     (opi_sclk),
        .opi_sio_in   (opi_sio_in),
        .opi_sio_out  (opi_sio_out),
        .opi_sio_oe   (opi_sio_oe),
        .opi_dqsm_in  (1'b1), // Fixed 2LC safe default when DQSM is pulled down on PCB
        .opi_dqsm_out (opi_dqsm_out),
        .opi_dqsm_oe  (opi_dqsm_oe)
    );

    //spi 0 control *very important*
    wire        flash_jump_req, flash_byte_req, flash_byte_valid, flash_busy, meta_valid;
    wire [23:0] flash_jump_addr;
    wire [7:0]  flash_byte_data;
    wire        spi0_cs_n, spi0_sclk, spi0_mosi, spi0_miso;

    spi0_flash_ctrl u_flash (
        .clk         (clk),
        .rst_n       (periph_rst_n),
        .enable      (~select_design),
        .jump_req    (flash_jump_req),
        .jump_addr   (flash_jump_addr),
        .byte_req    (flash_byte_req),
        .byte_data   (flash_byte_data),
        .byte_valid  (flash_byte_valid),
        .busy        (flash_busy),
        .meta_stride (meta_stride),
        .meta_valid  (meta_valid),
        .spi_cs_n    (spi0_cs_n),
        .spi_sclk    (spi0_sclk),
        .spi_mosi    (spi0_mosi),
        .spi_miso    (spi0_miso)
    );

    
    //the other ones
    wire        q0_latch_en, q0_tx_start, q0_rx_start, q0_clr_rdy, q0_busy, q0_ready, q0_sclk, q0_io_oe;
    wire [15:0] q0_latch_data, q0_rx_data;
    wire [2:0]  q0_latch_nibs;
    wire [3:0]  q0_io_in, q0_io_out;

    wire        q1_latch_en, q1_tx_start, q1_rx_start, q1_clr_rdy, q1_busy, q1_ready, q1_sclk, q1_io_oe;
    wire [15:0] q1_latch_data, q1_rx_data;
    wire [2:0]  q1_latch_nibs;
    wire [3:0]  q1_io_in, q1_io_out;

    wire        s1_latch_en, s1_tx_start, s1_rx_start, s1_clr_rdy, s1_busy, s1_ready, s1_sclk, s1_mosi, s1_mosi_oe, s1_miso;
    wire [15:0] s1_latch_data, s1_rx_data;
    wire [4:0]  s1_latch_bits;

    serial_io_engine u_sio (
        .clk           (clk),
        .rst_n         (periph_rst_n),
        .q0_latch_en   (q0_latch_en), .q0_latch_data (q0_latch_data), .q0_latch_nibs (q0_latch_nibs),
        .q0_tx_start   (q0_tx_start), .q0_rx_start   (q0_rx_start),   .q0_clr_rdy    (q0_clr_rdy),
        .q0_busy       (q0_busy),     .q0_ready      (q0_ready),      .q0_rx_data    (q0_rx_data),
        .q0_sclk       (q0_sclk),     .q0_io_in      (q0_io_in),      .q0_io_out     (q0_io_out), .q0_io_oe (q0_io_oe),
        .q1_latch_en   (q1_latch_en), .q1_latch_data (q1_latch_data), .q1_latch_nibs (q1_latch_nibs),
        .q1_tx_start   (q1_tx_start), .q1_rx_start   (q1_rx_start),   .q1_clr_rdy    (q1_clr_rdy),
        .q1_busy       (q1_busy),     .q1_ready      (q1_ready),      .q1_rx_data    (q1_rx_data),
        .q1_sclk       (q1_sclk),     .q1_io_in      (q1_io_in),      .q1_io_out     (q1_io_out), .q1_io_oe (q1_io_oe),
        .s1_latch_en   (s1_latch_en), .s1_latch_data (s1_latch_data), .s1_latch_bits (s1_latch_bits),
        .s1_tx_start   (s1_tx_start), .s1_rx_start   (s1_rx_start),   .s1_clr_rdy    (s1_clr_rdy),
        .s1_busy       (s1_busy),     .s1_ready      (s1_ready),      .s1_rx_data    (s1_rx_data),
        .s1_sclk       (s1_sclk),     .s1_mosi       (s1_mosi),       .s1_mosi_oe    (s1_mosi_oe), .s1_miso (s1_miso),
        .sclk_phase (sclk_phase)
    );

   
    //pin muxer
    wire        mode_set_en, gpio_op_en, gpio_is_set, gpio_wr_bit, gpio_rd_bit;
    wire [3:0]  mode_set_val, gpio_pin_idx;
    wire        bus_stg_we;
    wire [3:0]  bus_stg_addr;
    wire [15:0] bus_stg_wdata;

    pin_gpio_mux u_pinmux (
        .clk           (clk),
        .rst_n         (periph_rst_n),
        .pure_if_mode  (select_design),
        .clk_div4      (clk_div4),
        .bus_rdy_sync  (bus_rdy_sync),
        .bus_rdy_rise  (bus_rdy_rise),
        .mode_set_en   (mode_set_en),
        .mode_set_val  (mode_set_val),
        .gpio_op_en    (gpio_op_en),
        .gpio_is_set   (gpio_is_set),
        .gpio_pin_idx  (gpio_pin_idx),
        .gpio_wr_bit   (gpio_wr_bit),
        .gpio_rd_bit   (gpio_rd_bit),
        .bus_stg_we    (bus_stg_we),
        .bus_stg_addr  (bus_stg_addr),
        .bus_stg_wdata (bus_stg_wdata),
        .pif_hsk_out   (1'b0),
        .pif_uio_out   (8'd0),
        .pif_uio_oe    (1'b0),
        .spi0_cs_n     (spi0_cs_n), .spi0_sclk (spi0_sclk), .spi0_mosi (spi0_mosi), .spi0_miso (spi0_miso),
        .opi_active    (opi_status[0]), .opi_cs_n (opi_cs_n), .opi_sclk (opi_sclk),
        .opi_sio_out   (opi_sio_out), .opi_sio_oe (opi_sio_oe), .opi_sio_in (opi_sio_in),
        .q0_sclk       (q0_sclk), .q0_io_out (q0_io_out), .q0_io_oe (q0_io_oe), .q0_io_in (q0_io_in),
        .q1_sclk       (q1_sclk), .q1_io_out (q1_io_out), .q1_io_oe (q1_io_oe), .q1_io_in (q1_io_in),
        .s1_sclk       (s1_sclk), .s1_mosi (s1_mosi), .s1_miso (s1_miso),
        .ui_in         (ui_in), .uo_out (t3_uo_out), .uio_in (uio_in), .uio_out (t3_uio_out), .uio_oe (t3_uio_oe)
    );

    
    //north bridge and buffer
    wire [3:0]  br_cmd, br_p0, br_p1, br_p2;
    wire        br_cmd_valid, br_cmd_done;
    wire [3:0]  sb_rd_12t_addr_a;
    wire [2:0]  sb_rd_4t_addr, sb_rd_1t_addr;
    wire        sb_rd_4t_use_mask, sb_rd_1t_use_mask;
    wire [1:0]  sb_rd_1t_data;
    wire        sb_wr_12t_en, sb_wr_1t_en, sb_pc_push_jump, sb_pc_pop, sb_pc_load, sb_pc_inc;
    wire [3:0]  sb_wr_12t_addr;
    wire [23:0] sb_wr_12t_data;
    wire [2:0]  sb_wr_1t_addr;
    wire [1:0]  sb_wr_1t_data;
    wire cmd_bank;

    chipset_bridge u_bridge (
        .clk               (clk),
        .rst_n             (sys_rst_n),
        .core_ce           (core_ce_bridge),
        .harness_mode      (select_design),
        .spudx_update      (spudx_update),
        .t3_update         (t3_update),
        .spud_A            (spud_A),
        .spud_B            (spud_B),
        .sram_clk_div2     (clk_div2),
        .sram_mode         (sram_mode),
        .t3_data_addr      (t3_data_addr),
        .t3_data_we        (t3_data_we),
        .t3_data_wdata     (t3_data_wdata),
        .t3_data_rdata     (t3_data_rdata),
        .t3_code_addr      (t3_code_addr),
        .t3_code_we        (t3_code_we),
        .t3_code_wdata     (t3_code_wdata),
        .t3_code_rdata     (t3_code_rdata),
        .bus_stg_we        (bus_stg_we),
        .bus_stg_addr      (bus_stg_addr),
        .bus_stg_wdata     (bus_stg_wdata),
        .mode_set_en       (mode_set_en),
        .mode_set_val      (mode_set_val),
        .gpio_op_en        (gpio_op_en),
        .gpio_is_set       (gpio_is_set),
        .gpio_pin_idx      (gpio_pin_idx),
        .gpio_wr_bit       (gpio_wr_bit),
        .gpio_rd_bit       (gpio_rd_bit),
        .latch_psram_base  (latch_psram_base),
        .psram_addr_24b    (psram_addr_24b),
        .flash_addr_24b    (flash_addr_24b),
        .br_cmd            (br_cmd),
        .br_p0             (br_p0),
        .br_p1             (br_p1),
        .br_p2             (br_p2),
        .br_cmd_valid      (br_cmd_valid),
        .br_cmd_done       (br_cmd_done),
        .sb_rd_12t_addr_a  (sb_rd_12t_addr_a),
        .sb_rd_12t_data_a  (sb_rd_12t_data_a),
        .sb_rd_4t_addr     (sb_rd_4t_addr),
        .sb_rd_4t_use_mask (sb_rd_4t_use_mask),
        .sb_rd_4t_data     (sb_rd_4t_data),
        .sb_rd_1t_addr     (sb_rd_1t_addr),
        .sb_rd_1t_use_mask (sb_rd_1t_use_mask),
        .sb_rd_1t_data     (sb_rd_1t_data),
        .sb_wr_12t_en      (sb_wr_12t_en),
        .sb_wr_12t_addr    (sb_wr_12t_addr),
        .sb_wr_12t_data    (sb_wr_12t_data),
        .sb_wr_1t_en       (sb_wr_1t_en),
        .sb_wr_1t_addr     (sb_wr_1t_addr),
        .sb_wr_1t_data     (sb_wr_1t_data),
        .sb_pc_push_jump   (sb_pc_push_jump),
        .sb_pc_pop         (sb_pc_pop),
        .sb_pc_load        (sb_pc_load),
        .sb_pc_inc         (sb_pc_inc),
        .flash_jump_req    (flash_jump_req),
        .flash_jump_addr   (flash_jump_addr),
        .flash_byte_req    (flash_byte_req),
        .flash_byte_data   (flash_byte_data),
        .flash_byte_valid  (flash_byte_valid),
        .flash_busy        (flash_busy),
        .meta_valid        (meta_valid),
        .opi_req           (opi_req),
        .opi_rw            (opi_rw),
        .opi_short_2b      (opi_short_2b),
        .opi_addr          (opi_addr),
        .opi_wdata         (opi_wdata),
        .opi_rdata         (opi_rdata),
        .opi_done          (opi_done),
        .opi_status        (opi_status),
        .q0_latch_en       (q0_latch_en), .q0_latch_data (q0_latch_data), .q0_latch_nibs (q0_latch_nibs),
        .q0_tx_start       (q0_tx_start), .q0_rx_start   (q0_rx_start),   .q0_clr_rdy    (q0_clr_rdy),
        .q0_busy           (q0_busy),     .q0_ready      (q0_ready),      .q0_rx_data    (q0_rx_data),
        .q1_latch_en       (q1_latch_en), .q1_latch_data (q1_latch_data), .q1_latch_nibs (q1_latch_nibs),
        .q1_tx_start       (q1_tx_start), .q1_rx_start   (q1_rx_start),   .q1_clr_rdy    (q1_clr_rdy),
        .q1_busy           (q1_busy),     .q1_ready      (q1_ready),      .q1_rx_data    (q1_rx_data),
        .s1_latch_en       (s1_latch_en), .s1_latch_data (s1_latch_data), .s1_latch_bits (s1_latch_bits),
        .s1_tx_start       (s1_tx_start), .s1_rx_start   (s1_rx_start),   .s1_clr_rdy    (s1_clr_rdy),
        .s1_busy           (s1_busy),     .s1_ready      (s1_ready),      .s1_rx_data    (s1_rx_data),
        .alt_bank          (cmd_bank),
        .bin_addr_20b (bin_addr_20b)
    );

    //rejoyce it passed
    //brainssss....
    wire [2:0]  alu_command, tritwise_command, tritshift_tritwise_command;
    wire [7:0]  alu_t4_a, alu_t4_b, alu_t4_c, alu_t4_o;
    wire [1:0]  alu_t1_a, alu_t1_b, alu_t1_o;
    wire [15:0] alu_multiply_o;



    //removed: die arts
    brains u_brains (
        .mode_switch                (cmd_bank),
        .clk                        (clk),
        .rst_n                      (sys_rst_n),
        .core_ce                    (core_ce_brain),
        .cmd                        (br_cmd),
        .param_0                    (br_p0),
        .param_1                    (br_p1),
        .param_2                    (br_p2),
        .cmd_valid                  (br_cmd_valid),
        .cmd_done                   (br_cmd_done),
        .sb_rd_12t_addr_a           (sb_rd_12t_addr_a),
        .sb_rd_12t_data_a           (sb_rd_12t_data_a),
        .sb_rd_4t_addr              (sb_rd_4t_addr),
        .sb_rd_4t_use_mask          (sb_rd_4t_use_mask),
        .sb_rd_4t_data              (sb_rd_4t_data),
        .sb_rd_1t_addr              (sb_rd_1t_addr),
        .sb_rd_1t_use_mask          (sb_rd_1t_use_mask),
        .sb_rd_1t_data              (sb_rd_1t_data),
        .sb_wr_12t_en               (sb_wr_12t_en),
        .sb_wr_12t_addr             (sb_wr_12t_addr),
        .sb_wr_12t_data             (sb_wr_12t_data),
        .sb_wr_1t_en                (sb_wr_1t_en),
        .sb_wr_1t_addr              (sb_wr_1t_addr),
        .sb_wr_1t_data              (sb_wr_1t_data),
        .sb_pc_push_jump            (sb_pc_push_jump),
        .sb_pc_pop                  (sb_pc_pop),
        .sb_pc_load                 (sb_pc_load),
        .sb_pc_inc                  (sb_pc_inc),
        .alu_command                (alu_command),
        .tritwise_command           (tritwise_command),
        .tritshift_tritwise_command (tritshift_tritwise_command),
        .alu_t4_a                   (alu_t4_a),
        .alu_t4_b                   (alu_t4_b),
        .alu_t4_c                   (alu_t4_c),
        .alu_t1_a                   (alu_t1_a),
        .alu_t1_b                   (alu_t1_b),
        .alu_t4_o                   (alu_t4_o),
        .alu_t1_o                   (alu_t1_o),
        .alu_multiply_o             (alu_multiply_o),
        .sp0_trib0_out              (harness_read)
    );
    native_wrapper_sim u_alu (
        .active_cmd_t0      (alu_command),
        .tritwise_control_0 (tritwise_command),
        .shift_control_0    (tritshift_tritwise_command),
        .trit4_in_a_0       (alu_t4_a),
        .trit4_in_b_0       (alu_t4_b),
        .trit4_in_c_0       (alu_t4_c),
        .trit4_in_cin_0     (alu_t1_a),
        .trit1_in_b_0       (alu_t1_b),
        .trit4_out_0        (alu_t4_o),
        .trit4_out_cout_0   (alu_t1_o),
        .multiplier_out_0   (alu_multiply_o)
    );

    wire _unused = &{ena, host_hsk_sync, opi_dqsm_out, opi_dqsm_oe, s1_mosi_oe, 1'b0};
    
endmodule