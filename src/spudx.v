module n_shift1b_1
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg shift;
  reg n4920_q;
  assign o = shift; //(module output)
  /* generated.vhdl:513:16  */
  always @*
    shift = n4920_q; // (isignal)
  initial
    shift = 1'b0;
  /* generated.vhdl:519:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4920_q <= 1'b0;
    else
      n4920_q <= i;
endmodule

module serialmemorymasterif
  (input  clk,
   input  rst,
   input  [7:0] dmi,
   input  [1:0] cmd,
   input  [15:0] addr,
   output [7:0] doe,
   output [7:0] dmo,
   output [23:0] dso);
  wire [3:0] s;
  wire [3:0] sn;
  wire [15:0] a;
  wire [15:0] aff;
  wire [23:0] so;
  wire [23:0] soff;
  wire n4799_o;
  wire n4801_o;
  wire [3:0] n4802_o;
  wire n4805_o;
  wire n4807_o;
  wire n4809_o;
  wire n4811_o;
  wire n4813_o;
  wire n4815_o;
  wire n4817_o;
  wire n4819_o;
  wire [3:0] n4820_o;
  wire n4823_o;
  wire [8:0] n4824_o;
  reg [3:0] n4832_o;
  wire n4837_o;
  wire n4838_o;
  wire n4839_o;
  wire n4840_o;
  wire n4841_o;
  wire n4842_o;
  wire n4843_o;
  wire n4844_o;
  wire n4845_o;
  wire [3:0] n4846_o;
  wire [3:0] n4847_o;
  wire [7:0] n4848_o;
  wire n4849_o;
  wire n4850_o;
  wire n4851_o;
  wire n4852_o;
  wire n4853_o;
  wire n4854_o;
  wire n4855_o;
  wire n4856_o;
  wire [3:0] n4857_o;
  wire [3:0] n4858_o;
  wire [7:0] n4859_o;
  wire n4861_o;
  wire [7:0] n4862_o;
  wire n4864_o;
  wire [7:0] n4865_o;
  wire n4867_o;
  wire n4869_o;
  wire n4871_o;
  wire n4873_o;
  wire [15:0] n4874_o;
  wire [23:0] n4875_o;
  wire n4877_o;
  wire n4879_o;
  wire [8:0] n4880_o;
  reg [7:0] n4884_o;
  reg [7:0] n4887_o;
  reg [23:0] n4890_o;
  reg [15:0] n4892_o;
  wire [7:0] n4894_o;
  reg [7:0] n4895_o;
  wire [7:0] n4897_o;
  reg [7:0] n4898_o;
  wire [7:0] n4900_o;
  reg [7:0] n4901_o;
  reg [3:0] n4908_q;
  reg [15:0] n4909_q;
  wire [23:0] n4910_o;
  reg [23:0] n4911_q;
  assign doe = n4884_o; //(module output)
  assign dmo = n4887_o; //(module output)
  assign dso = n4890_o; //(module output)
  /* generated.vhdl:2841:16  */
  assign s = n4908_q; // (signal)
  /* generated.vhdl:2841:19  */
  assign sn = n4832_o; // (signal)
  /* generated.vhdl:2847:16  */
  assign a = n4892_o; // (signal)
  /* generated.vhdl:2847:19  */
  assign aff = n4909_q; // (signal)
  /* generated.vhdl:2848:16  */
  assign so = n4910_o; // (signal)
  /* generated.vhdl:2848:20  */
  assign soff = n4911_q; // (signal)
  /* generated.vhdl:2869:17  */
  assign n4799_o = s == 4'b0000;
  /* generated.vhdl:2870:46  */
  assign n4801_o = cmd[1]; // extract
  /* generated.vhdl:2870:38  */
  assign n4802_o = n4801_o ? 4'b0010 : 4'b0001;
  /* generated.vhdl:2870:17  */
  assign n4805_o = s == 4'b0001;
  /* generated.vhdl:2871:17  */
  assign n4807_o = s == 4'b0010;
  /* generated.vhdl:2872:17  */
  assign n4809_o = s == 4'b0011;
  /* generated.vhdl:2873:17  */
  assign n4811_o = s == 4'b0100;
  /* generated.vhdl:2874:17  */
  assign n4813_o = s == 4'b0101;
  /* generated.vhdl:2875:17  */
  assign n4815_o = s == 4'b0110;
  /* generated.vhdl:2876:17  */
  assign n4817_o = s == 4'b0111;
  /* generated.vhdl:2877:47  */
  assign n4819_o = cmd[0]; // extract
  /* generated.vhdl:2877:39  */
  assign n4820_o = n4819_o ? 4'b0000 : 4'b1000;
  /* generated.vhdl:2877:17  */
  assign n4823_o = s == 4'b1000;
  assign n4824_o = {n4823_o, n4817_o, n4815_o, n4813_o, n4811_o, n4809_o, n4807_o, n4805_o, n4799_o};
  /* generated.vhdl:2868:13  */
  always @*
    case (n4824_o)
      9'b100000000: n4832_o = n4820_o;
      9'b010000000: n4832_o = 4'b1000;
      9'b001000000: n4832_o = 4'b0111;
      9'b000100000: n4832_o = 4'b0110;
      9'b000010000: n4832_o = 4'b0101;
      9'b000001000: n4832_o = 4'b0100;
      9'b000000100: n4832_o = 4'b0011;
      9'b000000010: n4832_o = n4802_o;
      9'b000000001: n4832_o = 4'b0001;
      default: n4832_o = s;
    endcase
  /* generated.vhdl:2895:17  */
  assign n4837_o = s == 4'b0000;
  /* generated.vhdl:2898:42  */
  assign n4838_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4839_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4840_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4841_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4842_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4843_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4844_o = cmd[1]; // extract
  /* generated.vhdl:2898:42  */
  assign n4845_o = cmd[1]; // extract
  assign n4846_o = {n4838_o, n4839_o, n4840_o, n4841_o};
  assign n4847_o = {n4842_o, n4843_o, n4844_o, n4845_o};
  assign n4848_o = {n4846_o, n4847_o};
  /* generated.vhdl:2899:42  */
  assign n4849_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4850_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4851_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4852_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4853_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4854_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4855_o = cmd[1]; // extract
  /* generated.vhdl:2899:42  */
  assign n4856_o = cmd[1]; // extract
  assign n4857_o = {n4849_o, n4850_o, n4851_o, n4852_o};
  assign n4858_o = {n4853_o, n4854_o, n4855_o, n4856_o};
  assign n4859_o = {n4857_o, n4858_o};
  /* generated.vhdl:2897:17  */
  assign n4861_o = s == 4'b0001;
  /* generated.vhdl:2906:37  */
  assign n4862_o = aff[7:0]; // extract
  /* generated.vhdl:2902:17  */
  assign n4864_o = s == 4'b0010;
  /* generated.vhdl:2911:37  */
  assign n4865_o = aff[15:8]; // extract
  /* generated.vhdl:2907:17  */
  assign n4867_o = s == 4'b0011;
  /* generated.vhdl:2912:17  */
  assign n4869_o = s == 4'b0100;
  /* generated.vhdl:2913:17  */
  assign n4871_o = s == 4'b0101;
  /* generated.vhdl:2915:17  */
  assign n4873_o = s == 4'b0110;
  /* generated.vhdl:2919:38  */
  assign n4874_o = soff[15:0]; // extract
  /* generated.vhdl:2919:32  */
  assign n4875_o = {dmi, n4874_o};
  /* generated.vhdl:2917:17  */
  assign n4877_o = s == 4'b0111;
  /* generated.vhdl:2920:17  */
  assign n4879_o = s == 4'b1000;
  assign n4880_o = {n4879_o, n4877_o, n4873_o, n4871_o, n4869_o, n4867_o, n4864_o, n4861_o, n4837_o};
  /* generated.vhdl:2894:13  */
  always @*
    case (n4880_o)
      9'b100000000: n4884_o = 8'b00000000;
      9'b010000000: n4884_o = 8'b00000000;
      9'b001000000: n4884_o = 8'b00000000;
      9'b000100000: n4884_o = 8'b00000000;
      9'b000010000: n4884_o = 8'b00000000;
      9'b000001000: n4884_o = 8'b11111111;
      9'b000000100: n4884_o = 8'b11111111;
      9'b000000010: n4884_o = n4848_o;
      9'b000000001: n4884_o = 8'b00000000;
      default: n4884_o = 8'b00000000;
    endcase
  /* generated.vhdl:2894:13  */
  always @*
    case (n4880_o)
      9'b100000000: n4887_o = 8'b00000000;
      9'b010000000: n4887_o = 8'b00000000;
      9'b001000000: n4887_o = 8'b00000000;
      9'b000100000: n4887_o = 8'b00000000;
      9'b000010000: n4887_o = 8'b00000000;
      9'b000001000: n4887_o = n4865_o;
      9'b000000100: n4887_o = n4862_o;
      9'b000000010: n4887_o = n4859_o;
      9'b000000001: n4887_o = 8'b00000000;
      default: n4887_o = 8'b00000000;
    endcase
  /* generated.vhdl:2894:13  */
  always @*
    case (n4880_o)
      9'b100000000: n4890_o = soff;
      9'b010000000: n4890_o = n4875_o;
      9'b001000000: n4890_o = 24'b000000000000000000000000;
      9'b000100000: n4890_o = 24'b000000000000000000000000;
      9'b000010000: n4890_o = 24'b000000000000000000000000;
      9'b000001000: n4890_o = 24'b000000000000000000000000;
      9'b000000100: n4890_o = 24'b000000000000000000000000;
      9'b000000010: n4890_o = 24'b000000000000000000000000;
      9'b000000001: n4890_o = 24'b000000000000000000000000;
      default: n4890_o = 24'b000000000000000000000000;
    endcase
  /* generated.vhdl:2894:13  */
  always @*
    case (n4880_o)
      9'b100000000: n4892_o = aff;
      9'b010000000: n4892_o = aff;
      9'b001000000: n4892_o = aff;
      9'b000100000: n4892_o = aff;
      9'b000010000: n4892_o = aff;
      9'b000001000: n4892_o = aff;
      9'b000000100: n4892_o = aff;
      9'b000000010: n4892_o = addr;
      9'b000000001: n4892_o = aff;
      default: n4892_o = aff;
    endcase
  assign n4894_o = soff[7:0]; // extract
  /* generated.vhdl:2894:13  */
  always @*
    case (n4880_o)
      9'b100000000: n4895_o = n4894_o;
      9'b010000000: n4895_o = n4894_o;
      9'b001000000: n4895_o = n4894_o;
      9'b000100000: n4895_o = dmi;
      9'b000010000: n4895_o = n4894_o;
      9'b000001000: n4895_o = n4894_o;
      9'b000000100: n4895_o = n4894_o;
      9'b000000010: n4895_o = n4894_o;
      9'b000000001: n4895_o = 8'b00000000;
      default: n4895_o = n4894_o;
    endcase
  assign n4897_o = soff[15:8]; // extract
  /* generated.vhdl:2894:13  */
  always @*
    case (n4880_o)
      9'b100000000: n4898_o = n4897_o;
      9'b010000000: n4898_o = n4897_o;
      9'b001000000: n4898_o = dmi;
      9'b000100000: n4898_o = n4897_o;
      9'b000010000: n4898_o = n4897_o;
      9'b000001000: n4898_o = n4897_o;
      9'b000000100: n4898_o = n4897_o;
      9'b000000010: n4898_o = n4897_o;
      9'b000000001: n4898_o = 8'b00000000;
      default: n4898_o = n4897_o;
    endcase
  assign n4900_o = soff[23:16]; // extract
  /* generated.vhdl:2894:13  */
  always @*
    case (n4880_o)
      9'b100000000: n4901_o = n4900_o;
      9'b010000000: n4901_o = dmi;
      9'b001000000: n4901_o = n4900_o;
      9'b000100000: n4901_o = n4900_o;
      9'b000010000: n4901_o = n4900_o;
      9'b000001000: n4901_o = n4900_o;
      9'b000000100: n4901_o = n4900_o;
      9'b000000010: n4901_o = n4900_o;
      9'b000000001: n4901_o = 8'b00000000;
      default: n4901_o = n4900_o;
    endcase
  /* generated.vhdl:2858:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4908_q <= 4'b0000;
    else
      n4908_q <= sn;
  /* generated.vhdl:2858:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4909_q <= 16'b0000000000000000;
    else
      n4909_q <= a;
  /* generated.vhdl:2853:13  */
  assign n4910_o = {n4901_o, n4898_o, n4895_o};
  /* generated.vhdl:2858:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4911_q <= 24'b000000000000000000000000;
    else
      n4911_q <= so;
endmodule

module edge_444d4678962b430a220e65fc651441febdde9a5b
  (input  clk,
   input  i,
   output o);
  reg prev;
  wire n4775_o;
  wire n4776_o;
  reg n4780_q;
  reg n4781_q;
  assign o = n4781_q; //(module output)
  /* generated.vhdl:215:16  */
  always @*
    prev = n4780_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:242:27  */
  assign n4775_o = ~i;
  /* generated.vhdl:242:34  */
  assign n4776_o = n4775_o & prev;
  /* generated.vhdl:240:17  */
  always @(posedge clk)
    n4780_q <= i;
  initial
    n4780_q = 1'b0;
  /* generated.vhdl:240:17  */
  always @(posedge clk)
    n4781_q <= n4776_o;
  initial
    n4781_q = 1'b0;
endmodule

module addressresolutionengine
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] din,
   input  [1:0] i_d,
   input  [7:0] i_p,
   output [7:0] addr,
   output [7:0] o_p);
  wire [2:0] s;
  wire [2:0] sn;
  wire [2:0] cd;
  wire [2:0] cdn;
  wire [7:0] op;
  wire [7:0] opn;
  wire [2:0] n4708_o;
  wire n4711_o;
  wire n4714_o;
  wire [2:0] n4715_o;
  wire n4718_o;
  wire [1:0] n4721_o;
  wire [2:0] n4722_o;
  wire n4723_o;
  wire [2:0] n4724_o;
  wire n4727_o;
  wire n4729_o;
  wire n4731_o;
  wire [2:0] n4732_o;
  wire n4735_o;
  wire [4:0] n4736_o;
  reg [2:0] n4739_o;
  wire n4743_o;
  wire [2:0] n4745_o;
  wire n4747_o;
  wire [2:0] n4749_o;
  wire n4751_o;
  wire n4753_o;
  wire n4755_o;
  wire [4:0] n4756_o;
  reg [7:0] n4759_o;
  reg [2:0] n4762_o;
  reg [7:0] n4764_o;
  reg [2:0] n4766_q;
  reg [2:0] n4767_q;
  reg [7:0] n4768_q;
  assign addr = n4759_o; //(module output)
  assign o_p = op; //(module output)
  /* generated.vhdl:2289:12  */
  assign s = n4766_q; // (signal)
  /* generated.vhdl:2289:15  */
  assign sn = n4739_o; // (signal)
  /* generated.vhdl:2291:12  */
  assign cd = n4767_q; // (signal)
  /* generated.vhdl:2291:16  */
  assign cdn = n4762_o; // (signal)
  /* generated.vhdl:2292:12  */
  assign op = n4768_q; // (signal)
  /* generated.vhdl:2292:16  */
  assign opn = n4764_o; // (signal)
  /* generated.vhdl:2312:35  */
  assign n4708_o = en ? 3'b001 : 3'b000;
  /* generated.vhdl:2312:13  */
  assign n4711_o = s == 3'b000;
  /* generated.vhdl:2313:44  */
  assign n4714_o = $unsigned(i_d) > $unsigned(2'b01);
  /* generated.vhdl:2313:35  */
  assign n4715_o = n4714_o ? 3'b010 : 3'b011;
  /* generated.vhdl:2313:13  */
  assign n4718_o = s == 3'b001;
  /* generated.vhdl:2314:49  */
  assign n4721_o = i_d - 2'b01;
  /* generated.vhdl:2314:44  */
  assign n4722_o = {1'b0, n4721_o};  //  uext
  /* generated.vhdl:2314:44  */
  assign n4723_o = cd == n4722_o;
  /* generated.vhdl:2314:36  */
  assign n4724_o = n4723_o ? 3'b011 : 3'b010;
  /* generated.vhdl:2314:13  */
  assign n4727_o = s == 3'b010;
  /* generated.vhdl:2315:13  */
  assign n4729_o = s == 3'b011;
  /* generated.vhdl:2316:43  */
  assign n4731_o = ~en;
  /* generated.vhdl:2316:35  */
  assign n4732_o = n4731_o ? 3'b000 : 3'b100;
  /* generated.vhdl:2316:13  */
  assign n4735_o = s == 3'b100;
  assign n4736_o = {n4735_o, n4729_o, n4727_o, n4718_o, n4711_o};
  /* generated.vhdl:2311:9  */
  always @*
    case (n4736_o)
      5'b10000: n4739_o = n4732_o;
      5'b01000: n4739_o = 3'b100;
      5'b00100: n4739_o = n4724_o;
      5'b00010: n4739_o = n4715_o;
      5'b00001: n4739_o = n4708_o;
      default: n4739_o = 3'bX;
    endcase
  /* generated.vhdl:2327:13  */
  assign n4743_o = s == 3'b000;
  /* generated.vhdl:2331:27  */
  assign n4745_o = cd + 3'b001;
  /* generated.vhdl:2328:13  */
  assign n4747_o = s == 3'b001;
  /* generated.vhdl:2335:27  */
  assign n4749_o = cd + 3'b001;
  /* generated.vhdl:2332:13  */
  assign n4751_o = s == 3'b010;
  /* generated.vhdl:2336:13  */
  assign n4753_o = s == 3'b011;
  /* generated.vhdl:2342:13  */
  assign n4755_o = s == 3'b100;
  assign n4756_o = {n4755_o, n4753_o, n4751_o, n4747_o, n4743_o};
  /* generated.vhdl:2326:9  */
  always @*
    case (n4756_o)
      5'b10000: n4759_o = 8'b00000000;
      5'b01000: n4759_o = din;
      5'b00100: n4759_o = din;
      5'b00010: n4759_o = i_p;
      5'b00001: n4759_o = 8'b00000000;
      default: n4759_o = 8'bX;
    endcase
  /* generated.vhdl:2326:9  */
  always @*
    case (n4756_o)
      5'b10000: n4762_o = cd;
      5'b01000: n4762_o = cd;
      5'b00100: n4762_o = n4749_o;
      5'b00010: n4762_o = n4745_o;
      5'b00001: n4762_o = cd;
      default: n4762_o = 3'bX;
    endcase
  /* generated.vhdl:2326:9  */
  always @*
    case (n4756_o)
      5'b10000: n4764_o = op;
      5'b01000: n4764_o = din;
      5'b00100: n4764_o = op;
      5'b00010: n4764_o = op;
      5'b00001: n4764_o = op;
      default: n4764_o = 8'bX;
    endcase
  /* generated.vhdl:2301:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4766_q <= 3'b000;
    else
      n4766_q <= sn;
  /* generated.vhdl:2301:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4767_q <= 3'b000;
    else
      n4767_q <= cdn;
  /* generated.vhdl:2301:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4768_q <= 8'b00000000;
    else
      n4768_q <= opn;
endmodule

module phasedupdateguardif
  (input  clk,
   input  rst,
   input  phase_allow,
   input  trq,
   output o);
  wire [1:0] s;
  wire [1:0] sn;
  wire req;
  wire reqff;
  wire n4658_o;
  wire [1:0] n4660_o;
  wire n4663_o;
  wire [1:0] n4665_o;
  wire n4668_o;
  wire n4670_o;
  wire [3:0] n4671_o;
  reg [1:0] n4674_o;
  wire n4678_o;
  wire n4680_o;
  wire n4682_o;
  wire n4683_o;
  wire n4685_o;
  wire [3:0] n4686_o;
  reg n4688_o;
  reg [1:0] n4690_q;
  reg n4691_q;
  assign o = reqff; //(module output)
  /* generated.vhdl:1945:16  */
  assign s = n4690_q; // (signal)
  /* generated.vhdl:1945:19  */
  assign sn = n4674_o; // (signal)
  /* generated.vhdl:1948:16  */
  assign req = n4688_o; // (signal)
  /* generated.vhdl:1948:21  */
  assign reqff = n4691_q; // (signal)
  /* generated.vhdl:1967:17  */
  assign n4658_o = s == 2'b00;
  /* generated.vhdl:1968:39  */
  assign n4660_o = trq ? 2'b10 : 2'b01;
  /* generated.vhdl:1968:17  */
  assign n4663_o = s == 2'b01;
  /* generated.vhdl:1969:39  */
  assign n4665_o = phase_allow ? 2'b11 : 2'b10;
  /* generated.vhdl:1969:17  */
  assign n4668_o = s == 2'b10;
  /* generated.vhdl:1970:17  */
  assign n4670_o = s == 2'b11;
  assign n4671_o = {n4670_o, n4668_o, n4663_o, n4658_o};
  /* generated.vhdl:1966:13  */
  always @*
    case (n4671_o)
      4'b1000: n4674_o = 2'b00;
      4'b0100: n4674_o = n4665_o;
      4'b0010: n4674_o = n4660_o;
      4'b0001: n4674_o = 2'b01;
      default: n4674_o = s;
    endcase
  /* generated.vhdl:1980:17  */
  assign n4678_o = s == 2'b00;
  /* generated.vhdl:1982:17  */
  assign n4680_o = s == 2'b01;
  /* generated.vhdl:1983:17  */
  assign n4682_o = s == 2'b10;
  /* generated.vhdl:1985:28  */
  assign n4683_o = ~reqff;
  /* generated.vhdl:1984:17  */
  assign n4685_o = s == 2'b11;
  assign n4686_o = {n4685_o, n4682_o, n4680_o, n4678_o};
  /* generated.vhdl:1979:13  */
  always @*
    case (n4686_o)
      4'b1000: n4688_o = n4683_o;
      4'b0100: n4688_o = reqff;
      4'b0010: n4688_o = reqff;
      4'b0001: n4688_o = 1'b0;
      default: n4688_o = reqff;
    endcase
  /* generated.vhdl:1957:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4690_q <= 2'b00;
    else
      n4690_q <= sn;
  /* generated.vhdl:1957:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4691_q <= 1'b0;
    else
      n4691_q <= req;
endmodule

module sramcrossoverif
  (input  sel,
   input  taw,
   input  [7:0] taa,
   input  [7:0] tai,
   input  tbw,
   input  [7:0] tba,
   input  [7:0] tbi,
   input  [7:0] sao,
   input  [7:0] sbo,
   output [7:0] tao,
   output [7:0] tbo,
   output saw,
   output [7:0] saa,
   output [7:0] sai,
   output sbw,
   output [7:0] sba,
   output [7:0] sbi);
  wire [7:0] n4637_o;
  wire [7:0] n4638_o;
  wire n4639_o;
  wire [7:0] n4640_o;
  wire [7:0] n4641_o;
  wire n4642_o;
  wire [7:0] n4643_o;
  wire [7:0] n4644_o;
  assign tao = n4637_o; //(module output)
  assign tbo = n4638_o; //(module output)
  assign saw = n4639_o; //(module output)
  assign saa = n4640_o; //(module output)
  assign sai = n4641_o; //(module output)
  assign sbw = n4642_o; //(module output)
  assign sba = n4643_o; //(module output)
  assign sbi = n4644_o; //(module output)
  /* generated.vhdl:2722:9  */
  assign n4637_o = sel ? sbo : sao;
  /* generated.vhdl:2722:9  */
  assign n4638_o = sel ? sao : sbo;
  /* generated.vhdl:2722:9  */
  assign n4639_o = sel ? tbw : taw;
  /* generated.vhdl:2722:9  */
  assign n4640_o = sel ? tba : taa;
  /* generated.vhdl:2722:9  */
  assign n4641_o = sel ? tbi : tai;
  /* generated.vhdl:2722:9  */
  assign n4642_o = sel ? taw : tbw;
  /* generated.vhdl:2722:9  */
  assign n4643_o = sel ? taa : tba;
  /* generated.vhdl:2722:9  */
  assign n4644_o = sel ? tai : tbi;
endmodule

module srammergeif
  (input  clk,
   input  rst,
   input  t_w,
   input  [7:0] t_a,
   input  [7:0] t_i,
   input  [7:0] s0o,
   input  [7:0] s1o,
   output [7:0] t_o,
   output s0w,
   output [6:0] s0a,
   output [7:0] s0i,
   output s1w,
   output [6:0] s1a,
   output [7:0] s1i);
  wire sel;
  wire seld;
  wire sel_shift_o;
  wire n4611_o;
  wire [6:0] n4612_o;
  wire [6:0] n4613_o;
  wire n4615_o;
  wire [6:0] n4617_o;
  wire [7:0] n4619_o;
  wire n4621_o;
  wire [6:0] n4623_o;
  wire [7:0] n4625_o;
  wire [7:0] n4626_o;
  assign t_o = n4626_o; //(module output)
  assign s0w = n4615_o; //(module output)
  assign s0a = n4617_o; //(module output)
  assign s0i = n4619_o; //(module output)
  assign s1w = n4621_o; //(module output)
  assign s1a = n4623_o; //(module output)
  assign s1i = n4625_o; //(module output)
  /* generated.vhdl:2567:12  */
  assign sel = n4611_o; // (signal)
  /* generated.vhdl:2567:17  */
  assign seld = sel_shift_o; // (signal)
  /* generated.vhdl:2569:5  */
  n_shift1b_1 sel_shift (
    .clk(clk),
    .rst(rst),
    .i(sel),
    .o(sel_shift_o));
  /* generated.vhdl:2581:20  */
  assign n4611_o = t_a[7]; // extract
  /* generated.vhdl:2586:23  */
  assign n4612_o = t_a[6:0]; // extract
  /* generated.vhdl:2593:23  */
  assign n4613_o = t_a[6:0]; // extract
  /* generated.vhdl:2584:9  */
  assign n4615_o = n4611_o ? 1'b0 : t_w;
  /* generated.vhdl:2584:9  */
  assign n4617_o = n4611_o ? 7'b0000000 : n4613_o;
  /* generated.vhdl:2584:9  */
  assign n4619_o = n4611_o ? 8'b00000000 : t_i;
  /* generated.vhdl:2584:9  */
  assign n4621_o = n4611_o ? t_w : 1'b0;
  /* generated.vhdl:2584:9  */
  assign n4623_o = n4611_o ? n4612_o : 7'b0000000;
  /* generated.vhdl:2584:9  */
  assign n4625_o = n4611_o ? t_i : 8'b00000000;
  /* generated.vhdl:2600:20  */
  assign n4626_o = seld ? s1o : s0o;
endmodule

module n_delay_3
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg [2:0] shift;
  wire [1:0] n4592_o;
  wire [2:0] n4593_o;
  wire n4598_o;
  wire n4599_o;
  reg [2:0] n4600_q;
  assign o = n4599_o; //(module output)
  /* generated.vhdl:548:16  */
  always @*
    shift = n4600_q; // (isignal)
  initial
    shift = 3'b000;
  /* generated.vhdl:557:49  */
  assign n4592_o = shift[2:1]; // extract
  assign n4593_o = {i, n4592_o};
  /* generated.vhdl:565:15  */
  assign n4598_o = |(shift);
  /* generated.vhdl:565:25  */
  assign n4599_o = n4598_o | i;
  /* generated.vhdl:554:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4600_q <= 3'b000;
    else
      n4600_q <= n4593_o;
endmodule

module edger_444d4678962b430a220e65fc651441febdde9a5b
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4577_o;
  wire n4578_o;
  reg n4586_q;
  reg n4587_q;
  assign o = n4587_q; //(module output)
  /* generated.vhdl:267:16  */
  always @*
    prev = n4586_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:303:27  */
  assign n4577_o = ~i;
  /* generated.vhdl:303:34  */
  assign n4578_o = n4577_o & prev;
  /* generated.vhdl:301:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4586_q <= 1'b0;
    else
      n4586_q <= i;
  /* generated.vhdl:301:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4587_q <= 1'b0;
    else
      n4587_q <= n4578_o;
endmodule

module uartclkif
  (input  clk,
   input  rst,
   input  en,
   input  [23:0] ticks,
   output cx,
   output cy);
  wire [15:0] cdc;
  wire [23:0] n4527_o;
  wire [23:0] n4528_o;
  wire n4529_o;
  wire [30:0] n4530_o;
  wire [30:0] n4532_o;
  wire [23:0] n4533_o;
  wire [23:0] n4535_o;
  wire [23:0] n4536_o;
  wire n4537_o;
  wire n4540_o;
  wire [15:0] n4542_o;
  wire n4545_o;
  wire n4547_o;
  wire [15:0] n4549_o;
  wire n4551_o;
  wire n4554_o;
  wire [15:0] n4557_o;
  reg [15:0] n4568_q;
  reg n4569_q;
  reg n4570_q;
  assign cx = n4569_q; //(module output)
  assign cy = n4570_q; //(module output)
  /* generated.vhdl:1387:12  */
  assign cdc = n4568_q; // (signal)
  /* generated.vhdl:1400:45  */
  assign n4527_o = ticks - 24'b000000000000000000000001;
  /* generated.vhdl:1400:28  */
  assign n4528_o = {8'b0, cdc};  //  uext
  /* generated.vhdl:1400:28  */
  assign n4529_o = n4528_o == n4527_o;
  /* generated.vhdl:1404:50  */
  assign n4530_o = {7'b0, ticks};  //  uext
  /* generated.vhdl:1404:50  */
  assign n4532_o = n4530_o / 31'b0000000000000000000000000000010; // udiv
  /* generated.vhdl:1404:50  */
  assign n4533_o = n4532_o[23:0];  // trunc
  /* generated.vhdl:1404:53  */
  assign n4535_o = n4533_o - 24'b000000000000000000000001;
  /* generated.vhdl:1404:32  */
  assign n4536_o = {8'b0, cdc};  //  uext
  /* generated.vhdl:1404:32  */
  assign n4537_o = n4536_o == n4535_o;
  /* generated.vhdl:1404:25  */
  assign n4540_o = n4537_o ? 1'b1 : 1'b0;
  /* generated.vhdl:1408:36  */
  assign n4542_o = cdc + 16'b0000000000000001;
  /* generated.vhdl:1400:21  */
  assign n4545_o = n4529_o ? 1'b1 : 1'b0;
  /* generated.vhdl:1400:21  */
  assign n4547_o = n4529_o ? 1'b0 : n4540_o;
  /* generated.vhdl:1400:21  */
  assign n4549_o = n4529_o ? 16'b0000000000000000 : n4542_o;
  /* generated.vhdl:1399:17  */
  assign n4551_o = en ? n4545_o : 1'b0;
  /* generated.vhdl:1399:17  */
  assign n4554_o = en ? n4547_o : 1'b0;
  /* generated.vhdl:1399:17  */
  assign n4557_o = en ? n4549_o : 16'b0000000000000000;
  /* generated.vhdl:1395:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4568_q <= 16'b0000000000000000;
    else
      n4568_q <= n4557_o;
  /* generated.vhdl:1395:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4569_q <= 1'b0;
    else
      n4569_q <= n4551_o;
  /* generated.vhdl:1395:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4570_q <= 1'b0;
    else
      n4570_q <= n4554_o;
endmodule

module n_shift_1_8
  (input  clk,
   input  rst,
   input  [7:0] i,
   output [7:0] o);
  reg [7:0] shift;
  reg [7:0] n4521_q;
  assign o = shift; //(module output)
  /* generated.vhdl:468:16  */
  always @*
    shift = n4521_q; // (isignal)
  initial
    shift = 8'b00000000;
  /* generated.vhdl:475:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4521_q <= 8'b00000000;
    else
      n4521_q <= i;
endmodule

module gpsmiconverter_1
  (input  clk,
   input  rst,
   input  gpsmi_o_en,
   input  [7:0] gpsmi_mm_i,
   input  gpsmi_i,
   output gpsmi_o,
   output [7:0] gpsmi_mm_o,
   output gpsmi_u);
  wire [7:0] gpsmiio;
  wire [7:0] shift;
  wire [3:0] cnt;
  wire tb;
  wire fn;
  wire proc_out_enff_o;
  wire [7:0] proc_out_dshift_o;
  wire n4458_o;
  wire [3:0] n4460_o;
  wire n4462_o;
  wire [6:0] n4463_o;
  wire [7:0] n4465_o;
  wire [3:0] n4467_o;
  wire n4468_o;
  wire n4471_o;
  wire n4472_o;
  wire n4475_o;
  wire [7:0] n4476_o;
  wire [3:0] n4477_o;
  wire n4478_o;
  wire n4480_o;
  wire [7:0] n4481_o;
  wire [3:0] n4482_o;
  wire n4483_o;
  wire n4485_o;
  wire [7:0] n4487_o;
  wire [3:0] n4489_o;
  wire n4491_o;
  reg [7:0] n4505_q;
  reg [3:0] n4506_q;
  reg n4507_q;
  reg n4509_q;
  localparam [7:0] n4510_o = 8'bZ;
  localparam n4511_o = 1'bZ;
  assign gpsmi_o = n4509_q; //(module output)
  assign gpsmi_mm_o = n4510_o; //(module output)
  assign gpsmi_u = n4511_o; //(module output)
  /* generated.vhdl:3762:12  */
  assign gpsmiio = proc_out_dshift_o; // (signal)
  /* generated.vhdl:3763:12  */
  assign shift = n4505_q; // (signal)
  /* generated.vhdl:3764:12  */
  assign cnt = n4506_q; // (signal)
  /* generated.vhdl:3766:12  */
  assign tb = proc_out_enff_o; // (signal)
  /* generated.vhdl:3766:16  */
  assign fn = n4507_q; // (signal)
  /* generated.vhdl:3769:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e proc_out_enff (
    .clk(clk),
    .s(gpsmi_o_en),
    .r(fn),
    .o(proc_out_enff_o));
  /* generated.vhdl:3777:5  */
  n_shift_1_8 proc_out_dshift (
    .clk(clk),
    .rst(rst),
    .i(gpsmi_mm_i),
    .o(proc_out_dshift_o));
  /* generated.vhdl:3799:28  */
  assign n4458_o = cnt == 4'b0000;
  /* generated.vhdl:3801:36  */
  assign n4460_o = cnt + 4'b0001;
  /* generated.vhdl:3803:31  */
  assign n4462_o = $unsigned(cnt) < $unsigned(4'b1000);
  /* generated.vhdl:3804:45  */
  assign n4463_o = shift[7:1]; // extract
  /* generated.vhdl:3804:38  */
  assign n4465_o = {1'b0, n4463_o};
  /* generated.vhdl:3805:36  */
  assign n4467_o = cnt + 4'b0001;
  /* generated.vhdl:3806:41  */
  assign n4468_o = shift[0]; // extract
  /* generated.vhdl:3808:44  */
  assign n4471_o = cnt == 4'b0111;
  /* generated.vhdl:3808:35  */
  assign n4472_o = n4471_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3803:21  */
  assign n4475_o = n4462_o ? n4468_o : 1'b0;
  /* generated.vhdl:3803:21  */
  assign n4476_o = n4462_o ? n4465_o : shift;
  /* generated.vhdl:3803:21  */
  assign n4477_o = n4462_o ? n4467_o : cnt;
  /* generated.vhdl:3803:21  */
  assign n4478_o = n4462_o ? n4472_o : fn;
  /* generated.vhdl:3799:21  */
  assign n4480_o = n4458_o ? 1'b1 : n4475_o;
  /* generated.vhdl:3799:21  */
  assign n4481_o = n4458_o ? gpsmiio : n4476_o;
  /* generated.vhdl:3799:21  */
  assign n4482_o = n4458_o ? n4460_o : n4477_o;
  /* generated.vhdl:3799:21  */
  assign n4483_o = n4458_o ? fn : n4478_o;
  /* generated.vhdl:3798:17  */
  assign n4485_o = tb ? n4480_o : 1'b0;
  /* generated.vhdl:3798:17  */
  assign n4487_o = tb ? n4481_o : 8'b00000000;
  /* generated.vhdl:3798:17  */
  assign n4489_o = tb ? n4482_o : 4'b0000;
  /* generated.vhdl:3798:17  */
  assign n4491_o = tb ? n4483_o : 1'b0;
  /* generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4505_q <= 8'b00000000;
    else
      n4505_q <= n4487_o;
  /* generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4506_q <= 4'b0000;
    else
      n4506_q <= n4489_o;
  /* generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4507_q <= 1'b0;
    else
      n4507_q <= n4491_o;
  /* generated.vhdl:3797:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4509_q <= 1'b0;
    else
      n4509_q <= n4485_o;
endmodule

module gpsmiconverter_0
  (input  clk,
   input  rst,
   input  gpsmi_o_en,
   input  [7:0] gpsmi_mm_i,
   input  gpsmi_i,
   output gpsmi_o,
   output [7:0] gpsmi_mm_o,
   output gpsmi_u);
  wire [7:0] shift;
  wire [3:0] cnt;
  wire tb;
  wire fn;
  wire gpsmiii;
  wire proc_in_enff_o;
  wire proc_in_inshift_o;
  wire [3:0] n4404_o;
  wire [6:0] n4405_o;
  wire [7:0] n4406_o;
  wire n4409_o;
  wire n4410_o;
  wire n4413_o;
  wire [7:0] n4414_o;
  wire n4416_o;
  wire [7:0] n4418_o;
  wire n4420_o;
  wire [7:0] n4422_o;
  wire [3:0] n4424_o;
  wire n4426_o;
  reg [7:0] n4444_q;
  reg [3:0] n4445_q;
  reg n4446_q;
  localparam n4447_o = 1'bZ;
  reg [7:0] n4448_q;
  reg n4449_q;
  assign gpsmi_o = n4447_o; //(module output)
  assign gpsmi_mm_o = n4448_q; //(module output)
  assign gpsmi_u = n4449_q; //(module output)
  /* generated.vhdl:3763:12  */
  assign shift = n4444_q; // (signal)
  /* generated.vhdl:3764:12  */
  assign cnt = n4445_q; // (signal)
  /* generated.vhdl:3766:12  */
  assign tb = proc_in_enff_o; // (signal)
  /* generated.vhdl:3766:16  */
  assign fn = n4446_q; // (signal)
  /* generated.vhdl:3766:20  */
  assign gpsmiii = proc_in_inshift_o; // (signal)
  /* generated.vhdl:3823:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e proc_in_enff (
    .clk(clk),
    .s(gpsmi_i),
    .r(fn),
    .o(proc_in_enff_o));
  /* generated.vhdl:3831:9  */
  n_shift1b_1 proc_in_inshift (
    .clk(clk),
    .rst(rst),
    .i(gpsmi_i),
    .o(proc_in_inshift_o));
  /* generated.vhdl:3853:32  */
  assign n4404_o = cnt + 4'b0001;
  /* generated.vhdl:3854:45  */
  assign n4405_o = shift[7:1]; // extract
  /* generated.vhdl:3854:38  */
  assign n4406_o = {gpsmiii, n4405_o};
  /* generated.vhdl:3856:40  */
  assign n4409_o = cnt == 4'b1000;
  /* generated.vhdl:3856:31  */
  assign n4410_o = n4409_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3857:28  */
  assign n4413_o = cnt == 4'b1001;
  /* generated.vhdl:3857:21  */
  assign n4414_o = n4413_o ? shift : n4448_q;
  /* generated.vhdl:3857:21  */
  assign n4416_o = n4413_o ? 1'b1 : n4449_q;
  /* generated.vhdl:3852:17  */
  assign n4418_o = tb ? n4414_o : 8'b00000000;
  /* generated.vhdl:3852:17  */
  assign n4420_o = tb ? n4416_o : 1'b0;
  /* generated.vhdl:3852:17  */
  assign n4422_o = tb ? n4406_o : 8'b00000000;
  /* generated.vhdl:3852:17  */
  assign n4424_o = tb ? n4404_o : 4'b0000;
  /* generated.vhdl:3852:17  */
  assign n4426_o = tb ? n4410_o : 1'b0;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4444_q <= 8'b00000000;
    else
      n4444_q <= n4422_o;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4445_q <= 4'b0000;
    else
      n4445_q <= n4424_o;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4446_q <= 1'b0;
    else
      n4446_q <= n4426_o;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4448_q <= 8'b00000000;
    else
      n4448_q <= n4418_o;
  /* generated.vhdl:3851:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4449_q <= 1'b0;
    else
      n4449_q <= n4420_o;
endmodule

module edger_5040372d2656ec5c7d07bb1171905cc70d066a1a
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4385_o;
  wire n4386_o;
  reg n4394_q;
  reg n4395_q;
  assign o = n4395_q; //(module output)
  /* generated.vhdl:267:16  */
  always @*
    prev = n4394_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:290:33  */
  assign n4385_o = ~prev;
  /* generated.vhdl:290:28  */
  assign n4386_o = i & n4385_o;
  /* generated.vhdl:288:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4394_q <= 1'b0;
    else
      n4394_q <= i;
  /* generated.vhdl:288:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4395_q <= 1'b0;
    else
      n4395_q <= n4386_o;
endmodule

module edger_618693d4c2afb4e3ef2e619ba31282512d1bc813
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n4369_o;
  reg n4377_q;
  reg n4378_q;
  assign o = n4378_q; //(module output)
  /* generated.vhdl:267:16  */
  always @*
    prev = n4377_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:277:28  */
  assign n4369_o = i ^ prev;
  /* generated.vhdl:275:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4377_q <= 1'b0;
    else
      n4377_q <= i;
  /* generated.vhdl:275:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n4378_q <= 1'b0;
    else
      n4378_q <= n4369_o;
endmodule

module executionunit
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] reg_dout,
   input  [1:0] ins_i_depth0,
   input  [1:0] ins_i_depth1,
   input  [3:0] ins_i_cmd,
   input  [7:0] ins_i_param0,
   input  [7:0] ins_i_param1,
   output [1:0] pc_cmd,
   output [15:0] pc_ovr,
   output [1:0] reg_cmd,
   output [7:0] reg_addr,
   output [7:0] reg_din);
  wire [23:0] n3689_o;
  wire [3:0] phase;
  wire [7:0] temp;
  wire [7:0] tempff;
  wire [3:0] n3693_o;
  wire [3:0] n3695_o;
  wire [7:0] n3697_o;
  wire [7:0] n3710_o;
  wire [7:0] n3711_o;
  wire [15:0] n3712_o;
  wire [3:0] n3713_o;
  wire n3715_o;
  wire n3717_o;
  wire n3719_o;
  reg [1:0] n3722_o;
  reg [15:0] n3724_o;
  wire n3726_o;
  wire [7:0] n3727_o;
  wire n3729_o;
  wire [7:0] n3731_o;
  wire n3732_o;
  wire [1:0] n3733_o;
  wire n3736_o;
  wire [1:0] n3737_o;
  reg [1:0] n3739_o;
  reg [1:0] n3742_o;
  reg [7:0] n3744_o;
  wire n3746_o;
  wire [7:0] n3747_o;
  wire n3749_o;
  wire [7:0] n3750_o;
  wire [7:0] n3751_o;
  wire [7:0] n3752_o;
  wire n3754_o;
  wire [1:0] n3755_o;
  reg [1:0] n3758_o;
  reg [1:0] n3762_o;
  reg [7:0] n3764_o;
  reg [7:0] n3766_o;
  wire n3768_o;
  wire [7:0] n3769_o;
  wire n3771_o;
  wire [7:0] n3772_o;
  wire [7:0] n3773_o;
  wire [7:0] n3774_o;
  wire n3776_o;
  wire [1:0] n3777_o;
  reg [1:0] n3780_o;
  reg [1:0] n3784_o;
  reg [7:0] n3786_o;
  reg [7:0] n3788_o;
  wire n3790_o;
  wire [7:0] n3791_o;
  wire n3793_o;
  wire [7:0] n3794_o;
  wire [7:0] n3795_o;
  wire n3797_o;
  wire [1:0] n3798_o;
  reg [1:0] n3801_o;
  reg [1:0] n3804_o;
  reg [7:0] n3806_o;
  reg [7:0] n3808_o;
  wire n3810_o;
  wire [7:0] n3811_o;
  wire n3813_o;
  wire [7:0] n3814_o;
  wire [2:0] n3815_o;
  wire [30:0] n3816_o;
  wire [2:0] n3818_o;
  wire [2:0] n3819_o;
  wire n3824_o;
  wire [2:0] n3825_o;
  wire n3830_o;
  wire [2:0] n3831_o;
  wire n3836_o;
  wire [2:0] n3837_o;
  wire n3842_o;
  wire [2:0] n3843_o;
  wire [2:0] n3845_o;
  wire n3848_o;
  wire n3851_o;
  wire [2:0] n3852_o;
  wire [2:0] n3854_o;
  wire n3857_o;
  wire n3860_o;
  wire [5:0] n3861_o;
  reg [7:0] n3862_o;
  wire n3864_o;
  wire [7:0] n3865_o;
  wire [2:0] n3866_o;
  wire [30:0] n3867_o;
  wire [2:0] n3869_o;
  wire [2:0] n3870_o;
  wire n3875_o;
  wire [2:0] n3876_o;
  wire n3881_o;
  wire [2:0] n3882_o;
  wire [2:0] n3884_o;
  wire n3889_o;
  wire [2:0] n3890_o;
  reg [7:0] n3891_o;
  wire n3893_o;
  wire [2:0] n3894_o;
  reg [1:0] n3897_o;
  reg [1:0] n3902_o;
  reg [7:0] n3904_o;
  reg [7:0] n3906_o;
  reg [7:0] n3908_o;
  wire n3912_o;
  wire [7:0] n3913_o;
  wire n3915_o;
  wire [2:0] n3916_o;
  wire n3921_o;
  wire [1:0] n3922_o;
  wire n3925_o;
  wire [1:0] n3926_o;
  reg [1:0] n3928_o;
  reg [1:0] n3931_o;
  reg [7:0] n3933_o;
  wire n3937_o;
  wire n3939_o;
  wire n3941_o;
  wire n3943_o;
  wire [1:0] n3944_o;
  reg [1:0] n3947_o;
  reg [7:0] n3949_o;
  wire [9:0] n3950_o;
  reg [1:0] n3952_o;
  reg [15:0] n3954_o;
  reg [1:0] n3956_o;
  reg [7:0] n3958_o;
  reg [7:0] n3960_o;
  reg [7:0] n3961_o;
  wire [1:0] n3967_o;
  wire [15:0] n3970_o;
  wire [1:0] n3973_o;
  wire [7:0] n3976_o;
  wire [7:0] n3979_o;
  wire [7:0] n3981_o;
  reg [3:0] n3990_q;
  reg [7:0] n3991_q;
  wire n3992_o;
  wire n3993_o;
  wire n3994_o;
  wire n3995_o;
  wire n3996_o;
  wire n3997_o;
  wire n3998_o;
  wire n3999_o;
  wire n4000_o;
  wire n4001_o;
  wire n4002_o;
  wire n4003_o;
  wire n4004_o;
  wire n4005_o;
  wire n4006_o;
  wire n4007_o;
  wire n4008_o;
  wire n4009_o;
  wire n4010_o;
  wire n4011_o;
  wire n4012_o;
  wire n4013_o;
  wire n4014_o;
  wire n4015_o;
  wire n4016_o;
  wire n4017_o;
  wire n4018_o;
  wire n4019_o;
  wire n4020_o;
  wire n4021_o;
  wire n4022_o;
  wire n4023_o;
  wire n4024_o;
  wire n4025_o;
  wire [7:0] n4026_o;
  wire n4027_o;
  wire n4028_o;
  wire n4029_o;
  wire n4030_o;
  wire n4031_o;
  wire n4032_o;
  wire n4033_o;
  wire n4034_o;
  wire n4035_o;
  wire n4036_o;
  wire n4037_o;
  wire n4038_o;
  wire n4039_o;
  wire n4040_o;
  wire n4041_o;
  wire n4042_o;
  wire n4043_o;
  wire n4044_o;
  wire n4045_o;
  wire n4046_o;
  wire n4047_o;
  wire n4048_o;
  wire n4049_o;
  wire n4050_o;
  wire n4051_o;
  wire n4052_o;
  wire n4053_o;
  wire n4054_o;
  wire n4055_o;
  wire n4056_o;
  wire n4057_o;
  wire n4058_o;
  wire n4059_o;
  wire n4060_o;
  wire [7:0] n4061_o;
  wire n4062_o;
  wire n4063_o;
  wire n4064_o;
  wire n4065_o;
  wire n4066_o;
  wire n4067_o;
  wire n4068_o;
  wire n4069_o;
  wire n4070_o;
  wire n4071_o;
  wire n4072_o;
  wire n4073_o;
  wire n4074_o;
  wire n4075_o;
  wire n4076_o;
  wire n4077_o;
  wire n4078_o;
  wire n4079_o;
  wire n4080_o;
  wire n4081_o;
  wire n4082_o;
  wire n4083_o;
  wire n4084_o;
  wire n4085_o;
  wire n4086_o;
  wire n4087_o;
  wire n4088_o;
  wire n4089_o;
  wire n4090_o;
  wire n4091_o;
  wire n4092_o;
  wire n4093_o;
  wire n4094_o;
  wire n4095_o;
  wire [7:0] n4096_o;
  wire n4097_o;
  wire n4098_o;
  wire n4099_o;
  wire n4100_o;
  wire n4101_o;
  wire n4102_o;
  wire n4103_o;
  wire n4104_o;
  wire n4105_o;
  wire n4106_o;
  wire n4107_o;
  wire n4108_o;
  wire n4109_o;
  wire n4110_o;
  wire n4111_o;
  wire n4112_o;
  wire n4113_o;
  wire n4114_o;
  wire n4115_o;
  wire n4116_o;
  wire n4117_o;
  wire n4118_o;
  wire n4119_o;
  wire n4120_o;
  wire n4121_o;
  wire n4122_o;
  wire n4123_o;
  wire n4124_o;
  wire n4125_o;
  wire n4126_o;
  wire n4127_o;
  wire n4128_o;
  wire n4129_o;
  wire n4130_o;
  wire [7:0] n4131_o;
  wire n4132_o;
  wire n4133_o;
  wire n4134_o;
  wire n4135_o;
  wire n4136_o;
  wire n4137_o;
  wire n4138_o;
  wire n4139_o;
  wire [1:0] n4140_o;
  reg n4141_o;
  wire [1:0] n4142_o;
  reg n4143_o;
  wire n4144_o;
  wire n4145_o;
  wire n4146_o;
  wire n4147_o;
  wire n4148_o;
  wire n4149_o;
  wire n4150_o;
  wire n4151_o;
  wire n4152_o;
  wire n4153_o;
  wire n4154_o;
  wire n4155_o;
  wire n4156_o;
  wire n4157_o;
  wire n4158_o;
  wire n4159_o;
  wire n4160_o;
  wire n4161_o;
  wire n4162_o;
  wire n4163_o;
  wire n4164_o;
  wire n4165_o;
  wire n4166_o;
  wire n4167_o;
  wire n4168_o;
  wire n4169_o;
  wire n4170_o;
  wire n4171_o;
  wire n4172_o;
  wire n4173_o;
  wire n4174_o;
  wire n4175_o;
  wire n4176_o;
  wire n4177_o;
  wire n4178_o;
  wire n4179_o;
  wire [7:0] n4180_o;
  wire n4181_o;
  wire n4182_o;
  wire n4183_o;
  wire n4184_o;
  wire n4185_o;
  wire n4186_o;
  wire n4187_o;
  wire n4188_o;
  wire [1:0] n4189_o;
  reg n4190_o;
  wire [1:0] n4191_o;
  reg n4192_o;
  wire n4193_o;
  wire n4194_o;
  wire n4195_o;
  wire n4196_o;
  wire n4197_o;
  wire n4198_o;
  wire n4199_o;
  wire n4200_o;
  wire n4201_o;
  wire n4202_o;
  wire n4203_o;
  wire n4204_o;
  wire n4205_o;
  wire n4206_o;
  wire n4207_o;
  wire n4208_o;
  wire n4209_o;
  wire n4210_o;
  wire n4211_o;
  wire n4212_o;
  wire n4213_o;
  wire n4214_o;
  wire n4215_o;
  wire n4216_o;
  wire n4217_o;
  wire n4218_o;
  wire n4219_o;
  wire n4220_o;
  wire n4221_o;
  wire n4222_o;
  wire n4223_o;
  wire n4224_o;
  wire n4225_o;
  wire n4226_o;
  wire n4227_o;
  wire n4228_o;
  wire [7:0] n4229_o;
  wire n4230_o;
  wire n4231_o;
  wire n4232_o;
  wire n4233_o;
  wire n4234_o;
  wire n4235_o;
  wire n4236_o;
  wire n4237_o;
  wire n4238_o;
  wire n4239_o;
  wire n4240_o;
  wire n4241_o;
  wire n4242_o;
  wire n4243_o;
  wire n4244_o;
  wire n4245_o;
  wire n4246_o;
  wire n4247_o;
  wire n4248_o;
  wire n4249_o;
  wire n4250_o;
  wire n4251_o;
  wire n4252_o;
  wire n4253_o;
  wire n4254_o;
  wire n4255_o;
  wire n4256_o;
  wire n4257_o;
  wire n4258_o;
  wire n4259_o;
  wire n4260_o;
  wire n4261_o;
  wire n4262_o;
  wire n4263_o;
  wire [7:0] n4264_o;
  wire n4265_o;
  wire n4266_o;
  wire n4267_o;
  wire n4268_o;
  wire n4269_o;
  wire n4270_o;
  wire n4271_o;
  wire n4272_o;
  wire n4273_o;
  wire n4274_o;
  wire n4275_o;
  wire n4276_o;
  wire n4277_o;
  wire n4278_o;
  wire n4279_o;
  wire n4280_o;
  wire n4281_o;
  wire n4282_o;
  wire n4283_o;
  wire n4284_o;
  wire n4285_o;
  wire n4286_o;
  wire n4287_o;
  wire n4288_o;
  wire n4289_o;
  wire n4290_o;
  wire n4291_o;
  wire n4292_o;
  wire n4293_o;
  wire n4294_o;
  wire n4295_o;
  wire n4296_o;
  wire n4297_o;
  wire n4298_o;
  wire [7:0] n4299_o;
  wire n4300_o;
  wire n4301_o;
  wire n4302_o;
  wire n4303_o;
  wire n4304_o;
  wire n4305_o;
  wire n4306_o;
  wire n4307_o;
  wire [1:0] n4308_o;
  reg n4309_o;
  wire [1:0] n4310_o;
  reg n4311_o;
  wire n4312_o;
  wire n4313_o;
  wire n4314_o;
  wire n4315_o;
  wire n4316_o;
  wire n4317_o;
  wire n4318_o;
  wire n4319_o;
  wire n4320_o;
  wire n4321_o;
  wire n4322_o;
  wire n4323_o;
  wire n4324_o;
  wire n4325_o;
  wire n4326_o;
  wire n4327_o;
  wire n4328_o;
  wire n4329_o;
  wire n4330_o;
  wire n4331_o;
  wire n4332_o;
  wire n4333_o;
  wire n4334_o;
  wire n4335_o;
  wire n4336_o;
  wire n4337_o;
  wire n4338_o;
  wire n4339_o;
  wire n4340_o;
  wire n4341_o;
  wire n4342_o;
  wire n4343_o;
  wire n4344_o;
  wire n4345_o;
  wire n4346_o;
  wire n4347_o;
  wire [7:0] n4348_o;
  wire n4349_o;
  wire n4350_o;
  wire n4351_o;
  wire n4352_o;
  wire n4353_o;
  wire n4354_o;
  wire n4355_o;
  wire n4356_o;
  wire [1:0] n4357_o;
  reg n4358_o;
  wire [1:0] n4359_o;
  reg n4360_o;
  wire n4361_o;
  wire n4362_o;
  assign pc_cmd = n3967_o; //(module output)
  assign pc_ovr = n3970_o; //(module output)
  assign reg_cmd = n3973_o; //(module output)
  assign reg_addr = n3976_o; //(module output)
  assign reg_din = n3979_o; //(module output)
  assign n3689_o = {ins_i_param1, ins_i_param0, ins_i_cmd, ins_i_depth1, ins_i_depth0};
  /* generated.vhdl:2032:12  */
  assign phase = n3990_q; // (signal)
  /* generated.vhdl:2033:12  */
  assign temp = n3981_o; // (signal)
  /* generated.vhdl:2033:18  */
  assign tempff = n3991_q; // (signal)
  /* generated.vhdl:2042:32  */
  assign n3693_o = phase + 4'b0001;
  /* generated.vhdl:2041:13  */
  assign n3695_o = en ? n3693_o : 4'b1111;
  /* generated.vhdl:2041:13  */
  assign n3697_o = en ? temp : 8'b00000000;
  /* generated.vhdl:2057:25  */
  assign n3710_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2057:40  */
  assign n3711_o = n3689_o[23:16]; // extract
  /* generated.vhdl:2057:32  */
  assign n3712_o = {n3710_o, n3711_o};
  /* generated.vhdl:2072:24  */
  assign n3713_o = n3689_o[7:4]; // extract
  /* generated.vhdl:2073:17  */
  assign n3715_o = n3713_o == 4'b0000;
  /* generated.vhdl:2074:17  */
  assign n3717_o = n3713_o == 4'b0110;
  /* generated.vhdl:2077:25  */
  assign n3719_o = phase == 4'b0000;
  /* generated.vhdl:2076:21  */
  always @*
    case (n3719_o)
      1'b1: n3722_o = 2'b11;
      default: n3722_o = 2'b00;
    endcase
  /* generated.vhdl:2076:21  */
  always @*
    case (n3719_o)
      1'b1: n3724_o = n3712_o;
      default: n3724_o = 16'b0000000000000000;
    endcase
  /* generated.vhdl:2075:17  */
  assign n3726_o = n3713_o == 4'b0101;
  /* generated.vhdl:2086:62  */
  assign n3727_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2084:25  */
  assign n3729_o = phase == 4'b0000;
  /* generated.vhdl:2088:66  */
  assign n3731_o = n3689_o[23:16]; // extract
  /* generated.vhdl:2088:58  */
  assign n3732_o = reg_dout == n3731_o;
  /* generated.vhdl:2088:44  */
  assign n3733_o = n3732_o ? 2'b01 : 2'b10;
  /* generated.vhdl:2087:25  */
  assign n3736_o = phase == 4'b0001;
  assign n3737_o = {n3736_o, n3729_o};
  /* generated.vhdl:2083:21  */
  always @*
    case (n3737_o)
      2'b10: n3739_o = n3733_o;
      2'b01: n3739_o = 2'b00;
      default: n3739_o = 2'b00;
    endcase
  /* generated.vhdl:2083:21  */
  always @*
    case (n3737_o)
      2'b10: n3742_o = 2'b00;
      2'b01: n3742_o = 2'b10;
      default: n3742_o = 2'b00;
    endcase
  /* generated.vhdl:2083:21  */
  always @*
    case (n3737_o)
      2'b10: n3744_o = 8'b00000000;
      2'b01: n3744_o = n3727_o;
      default: n3744_o = 8'b00000000;
    endcase
  /* generated.vhdl:2082:17  */
  assign n3746_o = n3713_o == 4'b0100;
  /* generated.vhdl:2097:62  */
  assign n3747_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2093:25  */
  assign n3749_o = phase == 4'b0000;
  /* generated.vhdl:2100:62  */
  assign n3750_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2101:94  */
  assign n3751_o = n3689_o[23:16]; // extract
  /* generated.vhdl:2101:77  */
  assign n3752_o = reg_dout - n3751_o;
  /* generated.vhdl:2098:25  */
  assign n3754_o = phase == 4'b0001;
  assign n3755_o = {n3754_o, n3749_o};
  /* generated.vhdl:2092:21  */
  always @*
    case (n3755_o)
      2'b10: n3758_o = 2'b00;
      2'b01: n3758_o = 2'b10;
      default: n3758_o = 2'b00;
    endcase
  /* generated.vhdl:2092:21  */
  always @*
    case (n3755_o)
      2'b10: n3762_o = 2'b01;
      2'b01: n3762_o = 2'b10;
      default: n3762_o = 2'b00;
    endcase
  /* generated.vhdl:2092:21  */
  always @*
    case (n3755_o)
      2'b10: n3764_o = n3750_o;
      2'b01: n3764_o = n3747_o;
      default: n3764_o = 8'b00000000;
    endcase
  /* generated.vhdl:2092:21  */
  always @*
    case (n3755_o)
      2'b10: n3766_o = n3752_o;
      2'b01: n3766_o = 8'b00000000;
      default: n3766_o = 8'b00000000;
    endcase
  /* generated.vhdl:2091:17  */
  assign n3768_o = n3713_o == 4'b0011;
  /* generated.vhdl:2110:62  */
  assign n3769_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2106:25  */
  assign n3771_o = phase == 4'b0000;
  /* generated.vhdl:2113:62  */
  assign n3772_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2114:95  */
  assign n3773_o = n3689_o[23:16]; // extract
  /* generated.vhdl:2114:78  */
  assign n3774_o = reg_dout + n3773_o;
  /* generated.vhdl:2111:25  */
  assign n3776_o = phase == 4'b0001;
  assign n3777_o = {n3776_o, n3771_o};
  /* generated.vhdl:2105:21  */
  always @*
    case (n3777_o)
      2'b10: n3780_o = 2'b00;
      2'b01: n3780_o = 2'b10;
      default: n3780_o = 2'b00;
    endcase
  /* generated.vhdl:2105:21  */
  always @*
    case (n3777_o)
      2'b10: n3784_o = 2'b01;
      2'b01: n3784_o = 2'b10;
      default: n3784_o = 2'b00;
    endcase
  /* generated.vhdl:2105:21  */
  always @*
    case (n3777_o)
      2'b10: n3786_o = n3772_o;
      2'b01: n3786_o = n3769_o;
      default: n3786_o = 8'b00000000;
    endcase
  /* generated.vhdl:2105:21  */
  always @*
    case (n3777_o)
      2'b10: n3788_o = n3774_o;
      2'b01: n3788_o = 8'b00000000;
      default: n3788_o = 8'b00000000;
    endcase
  /* generated.vhdl:2104:17  */
  assign n3790_o = n3713_o == 4'b0010;
  /* generated.vhdl:2120:56  */
  assign n3791_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2119:25  */
  assign n3793_o = phase == 4'b0000;
  /* generated.vhdl:2123:56  */
  assign n3794_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2124:47  */
  assign n3795_o = n3689_o[23:16]; // extract
  /* generated.vhdl:2121:25  */
  assign n3797_o = phase == 4'b0001;
  assign n3798_o = {n3797_o, n3793_o};
  /* generated.vhdl:2118:21  */
  always @*
    case (n3798_o)
      2'b10: n3801_o = 2'b00;
      2'b01: n3801_o = 2'b10;
      default: n3801_o = 2'b00;
    endcase
  /* generated.vhdl:2118:21  */
  always @*
    case (n3798_o)
      2'b10: n3804_o = 2'b01;
      2'b01: n3804_o = 2'b00;
      default: n3804_o = 2'b00;
    endcase
  /* generated.vhdl:2118:21  */
  always @*
    case (n3798_o)
      2'b10: n3806_o = n3794_o;
      2'b01: n3806_o = n3791_o;
      default: n3806_o = 8'b00000000;
    endcase
  /* generated.vhdl:2118:21  */
  always @*
    case (n3798_o)
      2'b10: n3808_o = n3795_o;
      2'b01: n3808_o = 8'b00000000;
      default: n3808_o = 8'b00000000;
    endcase
  /* generated.vhdl:2117:17  */
  assign n3810_o = n3713_o == 4'b0111;
  /* generated.vhdl:2131:56  */
  assign n3811_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2129:25  */
  assign n3813_o = phase == 4'b0000;
  /* generated.vhdl:2134:56  */
  assign n3814_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2139:70  */
  assign n3815_o = n3689_o[18:16]; // extract
  /* generated.vhdl:2139:38  */
  assign n3816_o = {28'b0, n3815_o};  //  uext
  /* generated.vhdl:2141:46  */
  assign n3818_o = n3689_o[23:21]; // extract
  /* generated.vhdl:2143:45  */
  assign n3819_o = n3816_o[2:0];  // trunc
  /* generated.vhdl:2142:33  */
  assign n3824_o = n3818_o == 3'b000;
  /* generated.vhdl:2145:45  */
  assign n3825_o = n3816_o[2:0];  // trunc
  /* generated.vhdl:2144:33  */
  assign n3830_o = n3818_o == 3'b010;
  /* generated.vhdl:2148:45  */
  assign n3831_o = n3816_o[2:0];  // trunc
  /* generated.vhdl:2147:33  */
  assign n3836_o = n3818_o == 3'b001;
  /* generated.vhdl:2150:45  */
  assign n3837_o = n3816_o[2:0];  // trunc
  /* generated.vhdl:2149:33  */
  assign n3842_o = n3818_o == 3'b011;
  /* generated.vhdl:2153:45  */
  assign n3843_o = n3816_o[2:0];  // trunc
  /* generated.vhdl:2153:68  */
  assign n3845_o = n3816_o[2:0];  // trunc
  /* generated.vhdl:2153:55  */
  assign n3848_o = ~n4145_o;
  /* generated.vhdl:2152:33  */
  assign n3851_o = n3818_o == 3'b100;
  /* generated.vhdl:2155:45  */
  assign n3852_o = n3816_o[2:0];  // trunc
  /* generated.vhdl:2155:68  */
  assign n3854_o = n3816_o[2:0];  // trunc
  /* generated.vhdl:2155:55  */
  assign n3857_o = ~n4194_o;
  /* generated.vhdl:2154:33  */
  assign n3860_o = n3818_o == 3'b110;
  assign n3861_o = {n3860_o, n3851_o, n3842_o, n3836_o, n3830_o, n3824_o};
  /* generated.vhdl:2141:29  */
  always @*
    case (n3861_o)
      6'b100000: n3862_o = n4229_o;
      6'b010000: n3862_o = n4180_o;
      6'b001000: n3862_o = n4131_o;
      6'b000100: n3862_o = n4096_o;
      6'b000010: n3862_o = n4061_o;
      6'b000001: n3862_o = n4026_o;
      default: n3862_o = reg_dout;
    endcase
  /* generated.vhdl:2132:25  */
  assign n3864_o = phase == 4'b0001;
  /* generated.vhdl:2160:56  */
  assign n3865_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2164:70  */
  assign n3866_o = n3689_o[18:16]; // extract
  /* generated.vhdl:2164:38  */
  assign n3867_o = {28'b0, n3866_o};  //  uext
  /* generated.vhdl:2166:46  */
  assign n3869_o = n3689_o[23:21]; // extract
  /* generated.vhdl:2168:45  */
  assign n3870_o = n3867_o[2:0];  // trunc
  /* generated.vhdl:2167:33  */
  assign n3875_o = n3869_o == 3'b010;
  /* generated.vhdl:2171:45  */
  assign n3876_o = n3867_o[2:0];  // trunc
  /* generated.vhdl:2170:33  */
  assign n3881_o = n3869_o == 3'b011;
  /* generated.vhdl:2174:45  */
  assign n3882_o = n3867_o[2:0];  // trunc
  /* generated.vhdl:2174:62  */
  assign n3884_o = n3867_o[2:0];  // trunc
  /* generated.vhdl:2173:33  */
  assign n3889_o = n3869_o == 3'b110;
  assign n3890_o = {n3889_o, n3881_o, n3875_o};
  /* generated.vhdl:2166:29  */
  always @*
    case (n3890_o)
      3'b100: n3891_o = n4348_o;
      3'b010: n3891_o = n4299_o;
      3'b001: n3891_o = n4264_o;
      default: n3891_o = tempff;
    endcase
  /* generated.vhdl:2158:25  */
  assign n3893_o = phase == 4'b0010;
  assign n3894_o = {n3893_o, n3864_o, n3813_o};
  /* generated.vhdl:2128:21  */
  always @*
    case (n3894_o)
      3'b100: n3897_o = 2'b00;
      3'b010: n3897_o = 2'b00;
      3'b001: n3897_o = 2'b10;
      default: n3897_o = 2'b00;
    endcase
  /* generated.vhdl:2128:21  */
  always @*
    case (n3894_o)
      3'b100: n3902_o = 2'b01;
      3'b010: n3902_o = 2'b01;
      3'b001: n3902_o = 2'b10;
      default: n3902_o = 2'b00;
    endcase
  /* generated.vhdl:2128:21  */
  always @*
    case (n3894_o)
      3'b100: n3904_o = n3865_o;
      3'b010: n3904_o = n3814_o;
      3'b001: n3904_o = n3811_o;
      default: n3904_o = 8'b00000000;
    endcase
  /* generated.vhdl:2128:21  */
  always @*
    case (n3894_o)
      3'b100: n3906_o = n3891_o;
      3'b010: n3906_o = n3862_o;
      3'b001: n3906_o = 8'b00000000;
      default: n3906_o = 8'b00000000;
    endcase
  /* generated.vhdl:2128:21  */
  always @*
    case (n3894_o)
      3'b100: n3908_o = 8'b00000000;
      3'b010: n3908_o = reg_dout;
      3'b001: n3908_o = tempff;
      default: n3908_o = tempff;
    endcase
  /* generated.vhdl:2127:17  */
  assign n3912_o = n3713_o == 4'b1000;
  /* generated.vhdl:2183:62  */
  assign n3913_o = n3689_o[15:8]; // extract
  /* generated.vhdl:2181:25  */
  assign n3915_o = phase == 4'b0000;
  /* generated.vhdl:2185:82  */
  assign n3916_o = n3689_o[18:16]; // extract
  /* generated.vhdl:2186:58  */
  assign n3921_o = ~n4362_o;
  /* generated.vhdl:2186:44  */
  assign n3922_o = n3921_o ? 2'b01 : 2'b10;
  /* generated.vhdl:2184:25  */
  assign n3925_o = phase == 4'b0001;
  assign n3926_o = {n3925_o, n3915_o};
  /* generated.vhdl:2180:21  */
  always @*
    case (n3926_o)
      2'b10: n3928_o = n3922_o;
      2'b01: n3928_o = 2'b00;
      default: n3928_o = 2'b00;
    endcase
  /* generated.vhdl:2180:21  */
  always @*
    case (n3926_o)
      2'b10: n3931_o = 2'b00;
      2'b01: n3931_o = 2'b10;
      default: n3931_o = 2'b00;
    endcase
  /* generated.vhdl:2180:21  */
  always @*
    case (n3926_o)
      2'b10: n3933_o = 8'b00000000;
      2'b01: n3933_o = n3913_o;
      default: n3933_o = 8'b00000000;
    endcase
  /* generated.vhdl:2179:17  */
  assign n3937_o = n3713_o == 4'b1001;
  /* generated.vhdl:2189:17  */
  assign n3939_o = n3713_o == 4'b1010;
  /* generated.vhdl:2192:25  */
  assign n3941_o = phase == 4'b0000;
  /* generated.vhdl:2193:25  */
  assign n3943_o = phase == 4'b0011;
  assign n3944_o = {n3943_o, n3941_o};
  /* generated.vhdl:2191:21  */
  always @*
    case (n3944_o)
      2'b10: n3947_o = 2'b00;
      2'b01: n3947_o = 2'b10;
      default: n3947_o = 2'b00;
    endcase
  /* generated.vhdl:2191:21  */
  always @*
    case (n3944_o)
      2'b10: n3949_o = 8'b00000000;
      2'b01: n3949_o = tempff;
      default: n3949_o = tempff;
    endcase
  assign n3950_o = {n3939_o, n3937_o, n3912_o, n3810_o, n3790_o, n3768_o, n3746_o, n3726_o, n3717_o, n3715_o};
  /* generated.vhdl:2072:13  */
  always @*
    case (n3950_o)
      10'b1000000000: n3952_o = 2'b00;
      10'b0100000000: n3952_o = n3928_o;
      10'b0010000000: n3952_o = n3897_o;
      10'b0001000000: n3952_o = n3801_o;
      10'b0000100000: n3952_o = n3780_o;
      10'b0000010000: n3952_o = n3758_o;
      10'b0000001000: n3952_o = n3739_o;
      10'b0000000100: n3952_o = n3722_o;
      10'b0000000010: n3952_o = 2'b00;
      10'b0000000001: n3952_o = 2'b00;
      default: n3952_o = n3947_o;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3950_o)
      10'b1000000000: n3954_o = 16'b0000000000000000;
      10'b0100000000: n3954_o = 16'b0000000000000000;
      10'b0010000000: n3954_o = 16'b0000000000000000;
      10'b0001000000: n3954_o = 16'b0000000000000000;
      10'b0000100000: n3954_o = 16'b0000000000000000;
      10'b0000010000: n3954_o = 16'b0000000000000000;
      10'b0000001000: n3954_o = 16'b0000000000000000;
      10'b0000000100: n3954_o = n3724_o;
      10'b0000000010: n3954_o = 16'b0000000000000000;
      10'b0000000001: n3954_o = 16'b0000000000000000;
      default: n3954_o = 16'b0000000000000000;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3950_o)
      10'b1000000000: n3956_o = 2'b00;
      10'b0100000000: n3956_o = n3931_o;
      10'b0010000000: n3956_o = n3902_o;
      10'b0001000000: n3956_o = n3804_o;
      10'b0000100000: n3956_o = n3784_o;
      10'b0000010000: n3956_o = n3762_o;
      10'b0000001000: n3956_o = n3742_o;
      10'b0000000100: n3956_o = 2'b00;
      10'b0000000010: n3956_o = 2'b00;
      10'b0000000001: n3956_o = 2'b00;
      default: n3956_o = 2'b00;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3950_o)
      10'b1000000000: n3958_o = 8'b00000000;
      10'b0100000000: n3958_o = n3933_o;
      10'b0010000000: n3958_o = n3904_o;
      10'b0001000000: n3958_o = n3806_o;
      10'b0000100000: n3958_o = n3786_o;
      10'b0000010000: n3958_o = n3764_o;
      10'b0000001000: n3958_o = n3744_o;
      10'b0000000100: n3958_o = 8'b00000000;
      10'b0000000010: n3958_o = 8'b00000000;
      10'b0000000001: n3958_o = 8'b00000000;
      default: n3958_o = 8'b00000000;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3950_o)
      10'b1000000000: n3960_o = 8'b00000000;
      10'b0100000000: n3960_o = 8'b00000000;
      10'b0010000000: n3960_o = n3906_o;
      10'b0001000000: n3960_o = n3808_o;
      10'b0000100000: n3960_o = n3788_o;
      10'b0000010000: n3960_o = n3766_o;
      10'b0000001000: n3960_o = 8'b00000000;
      10'b0000000100: n3960_o = 8'b00000000;
      10'b0000000010: n3960_o = 8'b00000000;
      10'b0000000001: n3960_o = 8'b00000000;
      default: n3960_o = 8'b00000000;
    endcase
  /* generated.vhdl:2072:13  */
  always @*
    case (n3950_o)
      10'b1000000000: n3961_o = tempff;
      10'b0100000000: n3961_o = tempff;
      10'b0010000000: n3961_o = n3908_o;
      10'b0001000000: n3961_o = tempff;
      10'b0000100000: n3961_o = tempff;
      10'b0000010000: n3961_o = tempff;
      10'b0000001000: n3961_o = tempff;
      10'b0000000100: n3961_o = tempff;
      10'b0000000010: n3961_o = tempff;
      10'b0000000001: n3961_o = tempff;
      default: n3961_o = n3949_o;
    endcase
  /* generated.vhdl:2071:9  */
  assign n3967_o = en ? n3952_o : 2'b00;
  /* generated.vhdl:2071:9  */
  assign n3970_o = en ? n3954_o : 16'b0000000000000000;
  /* generated.vhdl:2071:9  */
  assign n3973_o = en ? n3956_o : 2'b00;
  /* generated.vhdl:2071:9  */
  assign n3976_o = en ? n3958_o : 8'b00000000;
  /* generated.vhdl:2071:9  */
  assign n3979_o = en ? n3960_o : 8'b00000000;
  /* generated.vhdl:2071:9  */
  assign n3981_o = en ? n3961_o : tempff;
  /* generated.vhdl:2040:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3990_q <= 4'b0000;
    else
      n3990_q <= n3695_o;
  /* generated.vhdl:2040:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3991_q <= 8'b00000000;
    else
      n3991_q <= n3697_o;
  /* generated.vhdl:2143:37  */
  assign n3992_o = n3819_o[2]; // extract
  /* generated.vhdl:2143:37  */
  assign n3993_o = ~n3992_o;
  /* generated.vhdl:2143:37  */
  assign n3994_o = n3819_o[1]; // extract
  /* generated.vhdl:2143:37  */
  assign n3995_o = ~n3994_o;
  /* generated.vhdl:2143:37  */
  assign n3996_o = n3993_o & n3995_o;
  /* generated.vhdl:2143:37  */
  assign n3997_o = n3993_o & n3994_o;
  /* generated.vhdl:2143:37  */
  assign n3998_o = n3992_o & n3995_o;
  /* generated.vhdl:2143:37  */
  assign n3999_o = n3992_o & n3994_o;
  /* generated.vhdl:2143:37  */
  assign n4000_o = n3819_o[0]; // extract
  /* generated.vhdl:2143:37  */
  assign n4001_o = ~n4000_o;
  /* generated.vhdl:2143:37  */
  assign n4002_o = n3996_o & n4001_o;
  /* generated.vhdl:2143:37  */
  assign n4003_o = n3996_o & n4000_o;
  /* generated.vhdl:2143:37  */
  assign n4004_o = n3997_o & n4001_o;
  /* generated.vhdl:2143:37  */
  assign n4005_o = n3997_o & n4000_o;
  /* generated.vhdl:2143:37  */
  assign n4006_o = n3998_o & n4001_o;
  /* generated.vhdl:2143:37  */
  assign n4007_o = n3998_o & n4000_o;
  /* generated.vhdl:2143:37  */
  assign n4008_o = n3999_o & n4001_o;
  /* generated.vhdl:2143:37  */
  assign n4009_o = n3999_o & n4000_o;
  /* generated.vhdl:2072:13  */
  assign n4010_o = reg_dout[0]; // extract
  /* generated.vhdl:2143:37  */
  assign n4011_o = n4002_o ? 1'b0 : n4010_o;
  /* generated.vhdl:2072:13  */
  assign n4012_o = reg_dout[1]; // extract
  /* generated.vhdl:2143:37  */
  assign n4013_o = n4003_o ? 1'b0 : n4012_o;
  /* generated.vhdl:2180:21  */
  assign n4014_o = reg_dout[2]; // extract
  /* generated.vhdl:2143:37  */
  assign n4015_o = n4004_o ? 1'b0 : n4014_o;
  /* generated.vhdl:2185:50  */
  assign n4016_o = reg_dout[3]; // extract
  /* generated.vhdl:2143:37  */
  assign n4017_o = n4005_o ? 1'b0 : n4016_o;
  assign n4018_o = reg_dout[4]; // extract
  /* generated.vhdl:2143:37  */
  assign n4019_o = n4006_o ? 1'b0 : n4018_o;
  /* generated.vhdl:2139:29  */
  assign n4020_o = reg_dout[5]; // extract
  /* generated.vhdl:2143:37  */
  assign n4021_o = n4007_o ? 1'b0 : n4020_o;
  /* generated.vhdl:2055:18  */
  assign n4022_o = reg_dout[6]; // extract
  /* generated.vhdl:2143:37  */
  assign n4023_o = n4008_o ? 1'b0 : n4022_o;
  /* generated.vhdl:2054:18  */
  assign n4024_o = reg_dout[7]; // extract
  /* generated.vhdl:2143:37  */
  assign n4025_o = n4009_o ? 1'b0 : n4024_o;
  /* generated.vhdl:2053:18  */
  assign n4026_o = {n4025_o, n4023_o, n4021_o, n4019_o, n4017_o, n4015_o, n4013_o, n4011_o};
  /* generated.vhdl:2145:37  */
  assign n4027_o = n3825_o[2]; // extract
  /* generated.vhdl:2145:37  */
  assign n4028_o = ~n4027_o;
  /* generated.vhdl:2145:37  */
  assign n4029_o = n3825_o[1]; // extract
  /* generated.vhdl:2145:37  */
  assign n4030_o = ~n4029_o;
  /* generated.vhdl:2145:37  */
  assign n4031_o = n4028_o & n4030_o;
  /* generated.vhdl:2145:37  */
  assign n4032_o = n4028_o & n4029_o;
  /* generated.vhdl:2145:37  */
  assign n4033_o = n4027_o & n4030_o;
  /* generated.vhdl:2145:37  */
  assign n4034_o = n4027_o & n4029_o;
  /* generated.vhdl:2145:37  */
  assign n4035_o = n3825_o[0]; // extract
  /* generated.vhdl:2145:37  */
  assign n4036_o = ~n4035_o;
  /* generated.vhdl:2145:37  */
  assign n4037_o = n4031_o & n4036_o;
  /* generated.vhdl:2145:37  */
  assign n4038_o = n4031_o & n4035_o;
  /* generated.vhdl:2145:37  */
  assign n4039_o = n4032_o & n4036_o;
  /* generated.vhdl:2145:37  */
  assign n4040_o = n4032_o & n4035_o;
  /* generated.vhdl:2145:37  */
  assign n4041_o = n4033_o & n4036_o;
  /* generated.vhdl:2145:37  */
  assign n4042_o = n4033_o & n4035_o;
  /* generated.vhdl:2145:37  */
  assign n4043_o = n4034_o & n4036_o;
  /* generated.vhdl:2145:37  */
  assign n4044_o = n4034_o & n4035_o;
  assign n4045_o = reg_dout[0]; // extract
  /* generated.vhdl:2145:37  */
  assign n4046_o = n4037_o ? 1'b0 : n4045_o;
  assign n4047_o = reg_dout[1]; // extract
  /* generated.vhdl:2145:37  */
  assign n4048_o = n4038_o ? 1'b0 : n4047_o;
  assign n4049_o = reg_dout[2]; // extract
  /* generated.vhdl:2145:37  */
  assign n4050_o = n4039_o ? 1'b0 : n4049_o;
  assign n4051_o = reg_dout[3]; // extract
  /* generated.vhdl:2145:37  */
  assign n4052_o = n4040_o ? 1'b0 : n4051_o;
  assign n4053_o = reg_dout[4]; // extract
  /* generated.vhdl:2145:37  */
  assign n4054_o = n4041_o ? 1'b0 : n4053_o;
  assign n4055_o = reg_dout[5]; // extract
  /* generated.vhdl:2145:37  */
  assign n4056_o = n4042_o ? 1'b0 : n4055_o;
  assign n4057_o = reg_dout[6]; // extract
  /* generated.vhdl:2145:37  */
  assign n4058_o = n4043_o ? 1'b0 : n4057_o;
  assign n4059_o = reg_dout[7]; // extract
  /* generated.vhdl:2145:37  */
  assign n4060_o = n4044_o ? 1'b0 : n4059_o;
  assign n4061_o = {n4060_o, n4058_o, n4056_o, n4054_o, n4052_o, n4050_o, n4048_o, n4046_o};
  /* generated.vhdl:2148:37  */
  assign n4062_o = n3831_o[2]; // extract
  /* generated.vhdl:2148:37  */
  assign n4063_o = ~n4062_o;
  /* generated.vhdl:2148:37  */
  assign n4064_o = n3831_o[1]; // extract
  /* generated.vhdl:2148:37  */
  assign n4065_o = ~n4064_o;
  /* generated.vhdl:2148:37  */
  assign n4066_o = n4063_o & n4065_o;
  /* generated.vhdl:2148:37  */
  assign n4067_o = n4063_o & n4064_o;
  /* generated.vhdl:2148:37  */
  assign n4068_o = n4062_o & n4065_o;
  /* generated.vhdl:2148:37  */
  assign n4069_o = n4062_o & n4064_o;
  /* generated.vhdl:2148:37  */
  assign n4070_o = n3831_o[0]; // extract
  /* generated.vhdl:2148:37  */
  assign n4071_o = ~n4070_o;
  /* generated.vhdl:2148:37  */
  assign n4072_o = n4066_o & n4071_o;
  /* generated.vhdl:2148:37  */
  assign n4073_o = n4066_o & n4070_o;
  /* generated.vhdl:2148:37  */
  assign n4074_o = n4067_o & n4071_o;
  /* generated.vhdl:2148:37  */
  assign n4075_o = n4067_o & n4070_o;
  /* generated.vhdl:2148:37  */
  assign n4076_o = n4068_o & n4071_o;
  /* generated.vhdl:2148:37  */
  assign n4077_o = n4068_o & n4070_o;
  /* generated.vhdl:2148:37  */
  assign n4078_o = n4069_o & n4071_o;
  /* generated.vhdl:2148:37  */
  assign n4079_o = n4069_o & n4070_o;
  assign n4080_o = reg_dout[0]; // extract
  /* generated.vhdl:2148:37  */
  assign n4081_o = n4072_o ? 1'b1 : n4080_o;
  assign n4082_o = reg_dout[1]; // extract
  /* generated.vhdl:2148:37  */
  assign n4083_o = n4073_o ? 1'b1 : n4082_o;
  assign n4084_o = reg_dout[2]; // extract
  /* generated.vhdl:2148:37  */
  assign n4085_o = n4074_o ? 1'b1 : n4084_o;
  assign n4086_o = reg_dout[3]; // extract
  /* generated.vhdl:2148:37  */
  assign n4087_o = n4075_o ? 1'b1 : n4086_o;
  assign n4088_o = reg_dout[4]; // extract
  /* generated.vhdl:2148:37  */
  assign n4089_o = n4076_o ? 1'b1 : n4088_o;
  assign n4090_o = reg_dout[5]; // extract
  /* generated.vhdl:2148:37  */
  assign n4091_o = n4077_o ? 1'b1 : n4090_o;
  assign n4092_o = reg_dout[6]; // extract
  /* generated.vhdl:2148:37  */
  assign n4093_o = n4078_o ? 1'b1 : n4092_o;
  assign n4094_o = reg_dout[7]; // extract
  /* generated.vhdl:2148:37  */
  assign n4095_o = n4079_o ? 1'b1 : n4094_o;
  assign n4096_o = {n4095_o, n4093_o, n4091_o, n4089_o, n4087_o, n4085_o, n4083_o, n4081_o};
  /* generated.vhdl:2150:37  */
  assign n4097_o = n3837_o[2]; // extract
  /* generated.vhdl:2150:37  */
  assign n4098_o = ~n4097_o;
  /* generated.vhdl:2150:37  */
  assign n4099_o = n3837_o[1]; // extract
  /* generated.vhdl:2150:37  */
  assign n4100_o = ~n4099_o;
  /* generated.vhdl:2150:37  */
  assign n4101_o = n4098_o & n4100_o;
  /* generated.vhdl:2150:37  */
  assign n4102_o = n4098_o & n4099_o;
  /* generated.vhdl:2150:37  */
  assign n4103_o = n4097_o & n4100_o;
  /* generated.vhdl:2150:37  */
  assign n4104_o = n4097_o & n4099_o;
  /* generated.vhdl:2150:37  */
  assign n4105_o = n3837_o[0]; // extract
  /* generated.vhdl:2150:37  */
  assign n4106_o = ~n4105_o;
  /* generated.vhdl:2150:37  */
  assign n4107_o = n4101_o & n4106_o;
  /* generated.vhdl:2150:37  */
  assign n4108_o = n4101_o & n4105_o;
  /* generated.vhdl:2150:37  */
  assign n4109_o = n4102_o & n4106_o;
  /* generated.vhdl:2150:37  */
  assign n4110_o = n4102_o & n4105_o;
  /* generated.vhdl:2150:37  */
  assign n4111_o = n4103_o & n4106_o;
  /* generated.vhdl:2150:37  */
  assign n4112_o = n4103_o & n4105_o;
  /* generated.vhdl:2150:37  */
  assign n4113_o = n4104_o & n4106_o;
  /* generated.vhdl:2150:37  */
  assign n4114_o = n4104_o & n4105_o;
  assign n4115_o = reg_dout[0]; // extract
  /* generated.vhdl:2150:37  */
  assign n4116_o = n4107_o ? 1'b1 : n4115_o;
  assign n4117_o = reg_dout[1]; // extract
  /* generated.vhdl:2150:37  */
  assign n4118_o = n4108_o ? 1'b1 : n4117_o;
  assign n4119_o = reg_dout[2]; // extract
  /* generated.vhdl:2150:37  */
  assign n4120_o = n4109_o ? 1'b1 : n4119_o;
  assign n4121_o = reg_dout[3]; // extract
  /* generated.vhdl:2150:37  */
  assign n4122_o = n4110_o ? 1'b1 : n4121_o;
  assign n4123_o = reg_dout[4]; // extract
  /* generated.vhdl:2150:37  */
  assign n4124_o = n4111_o ? 1'b1 : n4123_o;
  assign n4125_o = reg_dout[5]; // extract
  /* generated.vhdl:2150:37  */
  assign n4126_o = n4112_o ? 1'b1 : n4125_o;
  assign n4127_o = reg_dout[6]; // extract
  /* generated.vhdl:2150:37  */
  assign n4128_o = n4113_o ? 1'b1 : n4127_o;
  assign n4129_o = reg_dout[7]; // extract
  /* generated.vhdl:2150:37  */
  assign n4130_o = n4114_o ? 1'b1 : n4129_o;
  assign n4131_o = {n4130_o, n4128_o, n4126_o, n4124_o, n4122_o, n4120_o, n4118_o, n4116_o};
  /* generated.vhdl:2150:45  */
  assign n4132_o = reg_dout[0]; // extract
  /* generated.vhdl:2150:37  */
  assign n4133_o = reg_dout[1]; // extract
  assign n4134_o = reg_dout[2]; // extract
  assign n4135_o = reg_dout[3]; // extract
  assign n4136_o = reg_dout[4]; // extract
  assign n4137_o = reg_dout[5]; // extract
  assign n4138_o = reg_dout[6]; // extract
  assign n4139_o = reg_dout[7]; // extract
  /* generated.vhdl:2153:67  */
  assign n4140_o = n3845_o[1:0]; // extract
  /* generated.vhdl:2153:67  */
  always @*
    case (n4140_o)
      2'b00: n4141_o = n4132_o;
      2'b01: n4141_o = n4133_o;
      2'b10: n4141_o = n4134_o;
      2'b11: n4141_o = n4135_o;
    endcase
  /* generated.vhdl:2153:67  */
  assign n4142_o = n3845_o[1:0]; // extract
  /* generated.vhdl:2153:67  */
  always @*
    case (n4142_o)
      2'b00: n4143_o = n4136_o;
      2'b01: n4143_o = n4137_o;
      2'b10: n4143_o = n4138_o;
      2'b11: n4143_o = n4139_o;
    endcase
  /* generated.vhdl:2153:67  */
  assign n4144_o = n3845_o[2]; // extract
  /* generated.vhdl:2153:67  */
  assign n4145_o = n4144_o ? n4143_o : n4141_o;
  /* generated.vhdl:2153:37  */
  assign n4146_o = n3843_o[2]; // extract
  /* generated.vhdl:2153:37  */
  assign n4147_o = ~n4146_o;
  /* generated.vhdl:2153:37  */
  assign n4148_o = n3843_o[1]; // extract
  /* generated.vhdl:2153:37  */
  assign n4149_o = ~n4148_o;
  /* generated.vhdl:2153:37  */
  assign n4150_o = n4147_o & n4149_o;
  /* generated.vhdl:2153:37  */
  assign n4151_o = n4147_o & n4148_o;
  /* generated.vhdl:2153:37  */
  assign n4152_o = n4146_o & n4149_o;
  /* generated.vhdl:2153:37  */
  assign n4153_o = n4146_o & n4148_o;
  /* generated.vhdl:2153:37  */
  assign n4154_o = n3843_o[0]; // extract
  /* generated.vhdl:2153:37  */
  assign n4155_o = ~n4154_o;
  /* generated.vhdl:2153:37  */
  assign n4156_o = n4150_o & n4155_o;
  /* generated.vhdl:2153:37  */
  assign n4157_o = n4150_o & n4154_o;
  /* generated.vhdl:2153:37  */
  assign n4158_o = n4151_o & n4155_o;
  /* generated.vhdl:2153:37  */
  assign n4159_o = n4151_o & n4154_o;
  /* generated.vhdl:2153:37  */
  assign n4160_o = n4152_o & n4155_o;
  /* generated.vhdl:2153:37  */
  assign n4161_o = n4152_o & n4154_o;
  /* generated.vhdl:2153:37  */
  assign n4162_o = n4153_o & n4155_o;
  /* generated.vhdl:2153:37  */
  assign n4163_o = n4153_o & n4154_o;
  assign n4164_o = reg_dout[0]; // extract
  /* generated.vhdl:2153:37  */
  assign n4165_o = n4156_o ? n3848_o : n4164_o;
  assign n4166_o = reg_dout[1]; // extract
  /* generated.vhdl:2153:37  */
  assign n4167_o = n4157_o ? n3848_o : n4166_o;
  assign n4168_o = reg_dout[2]; // extract
  /* generated.vhdl:2153:37  */
  assign n4169_o = n4158_o ? n3848_o : n4168_o;
  assign n4170_o = reg_dout[3]; // extract
  /* generated.vhdl:2153:37  */
  assign n4171_o = n4159_o ? n3848_o : n4170_o;
  assign n4172_o = reg_dout[4]; // extract
  /* generated.vhdl:2153:37  */
  assign n4173_o = n4160_o ? n3848_o : n4172_o;
  assign n4174_o = reg_dout[5]; // extract
  /* generated.vhdl:2153:37  */
  assign n4175_o = n4161_o ? n3848_o : n4174_o;
  assign n4176_o = reg_dout[6]; // extract
  /* generated.vhdl:2153:37  */
  assign n4177_o = n4162_o ? n3848_o : n4176_o;
  assign n4178_o = reg_dout[7]; // extract
  /* generated.vhdl:2153:37  */
  assign n4179_o = n4163_o ? n3848_o : n4178_o;
  assign n4180_o = {n4179_o, n4177_o, n4175_o, n4173_o, n4171_o, n4169_o, n4167_o, n4165_o};
  /* generated.vhdl:2153:45  */
  assign n4181_o = reg_dout[0]; // extract
  /* generated.vhdl:2153:37  */
  assign n4182_o = reg_dout[1]; // extract
  assign n4183_o = reg_dout[2]; // extract
  assign n4184_o = reg_dout[3]; // extract
  assign n4185_o = reg_dout[4]; // extract
  assign n4186_o = reg_dout[5]; // extract
  assign n4187_o = reg_dout[6]; // extract
  assign n4188_o = reg_dout[7]; // extract
  /* generated.vhdl:2155:67  */
  assign n4189_o = n3854_o[1:0]; // extract
  /* generated.vhdl:2155:67  */
  always @*
    case (n4189_o)
      2'b00: n4190_o = n4181_o;
      2'b01: n4190_o = n4182_o;
      2'b10: n4190_o = n4183_o;
      2'b11: n4190_o = n4184_o;
    endcase
  /* generated.vhdl:2155:67  */
  assign n4191_o = n3854_o[1:0]; // extract
  /* generated.vhdl:2155:67  */
  always @*
    case (n4191_o)
      2'b00: n4192_o = n4185_o;
      2'b01: n4192_o = n4186_o;
      2'b10: n4192_o = n4187_o;
      2'b11: n4192_o = n4188_o;
    endcase
  /* generated.vhdl:2155:67  */
  assign n4193_o = n3854_o[2]; // extract
  /* generated.vhdl:2155:67  */
  assign n4194_o = n4193_o ? n4192_o : n4190_o;
  /* generated.vhdl:2155:37  */
  assign n4195_o = n3852_o[2]; // extract
  /* generated.vhdl:2155:37  */
  assign n4196_o = ~n4195_o;
  /* generated.vhdl:2155:37  */
  assign n4197_o = n3852_o[1]; // extract
  /* generated.vhdl:2155:37  */
  assign n4198_o = ~n4197_o;
  /* generated.vhdl:2155:37  */
  assign n4199_o = n4196_o & n4198_o;
  /* generated.vhdl:2155:37  */
  assign n4200_o = n4196_o & n4197_o;
  /* generated.vhdl:2155:37  */
  assign n4201_o = n4195_o & n4198_o;
  /* generated.vhdl:2155:37  */
  assign n4202_o = n4195_o & n4197_o;
  /* generated.vhdl:2155:37  */
  assign n4203_o = n3852_o[0]; // extract
  /* generated.vhdl:2155:37  */
  assign n4204_o = ~n4203_o;
  /* generated.vhdl:2155:37  */
  assign n4205_o = n4199_o & n4204_o;
  /* generated.vhdl:2155:37  */
  assign n4206_o = n4199_o & n4203_o;
  /* generated.vhdl:2155:37  */
  assign n4207_o = n4200_o & n4204_o;
  /* generated.vhdl:2155:37  */
  assign n4208_o = n4200_o & n4203_o;
  /* generated.vhdl:2155:37  */
  assign n4209_o = n4201_o & n4204_o;
  /* generated.vhdl:2155:37  */
  assign n4210_o = n4201_o & n4203_o;
  /* generated.vhdl:2155:37  */
  assign n4211_o = n4202_o & n4204_o;
  /* generated.vhdl:2155:37  */
  assign n4212_o = n4202_o & n4203_o;
  assign n4213_o = reg_dout[0]; // extract
  /* generated.vhdl:2155:37  */
  assign n4214_o = n4205_o ? n3857_o : n4213_o;
  assign n4215_o = reg_dout[1]; // extract
  /* generated.vhdl:2155:37  */
  assign n4216_o = n4206_o ? n3857_o : n4215_o;
  assign n4217_o = reg_dout[2]; // extract
  /* generated.vhdl:2155:37  */
  assign n4218_o = n4207_o ? n3857_o : n4217_o;
  assign n4219_o = reg_dout[3]; // extract
  /* generated.vhdl:2155:37  */
  assign n4220_o = n4208_o ? n3857_o : n4219_o;
  assign n4221_o = reg_dout[4]; // extract
  /* generated.vhdl:2155:37  */
  assign n4222_o = n4209_o ? n3857_o : n4221_o;
  assign n4223_o = reg_dout[5]; // extract
  /* generated.vhdl:2155:37  */
  assign n4224_o = n4210_o ? n3857_o : n4223_o;
  assign n4225_o = reg_dout[6]; // extract
  /* generated.vhdl:2155:37  */
  assign n4226_o = n4211_o ? n3857_o : n4225_o;
  assign n4227_o = reg_dout[7]; // extract
  /* generated.vhdl:2155:37  */
  assign n4228_o = n4212_o ? n3857_o : n4227_o;
  assign n4229_o = {n4228_o, n4226_o, n4224_o, n4222_o, n4220_o, n4218_o, n4216_o, n4214_o};
  /* generated.vhdl:2168:37  */
  assign n4230_o = n3870_o[2]; // extract
  /* generated.vhdl:2168:37  */
  assign n4231_o = ~n4230_o;
  /* generated.vhdl:2168:37  */
  assign n4232_o = n3870_o[1]; // extract
  /* generated.vhdl:2168:37  */
  assign n4233_o = ~n4232_o;
  /* generated.vhdl:2168:37  */
  assign n4234_o = n4231_o & n4233_o;
  /* generated.vhdl:2168:37  */
  assign n4235_o = n4231_o & n4232_o;
  /* generated.vhdl:2168:37  */
  assign n4236_o = n4230_o & n4233_o;
  /* generated.vhdl:2168:37  */
  assign n4237_o = n4230_o & n4232_o;
  /* generated.vhdl:2168:37  */
  assign n4238_o = n3870_o[0]; // extract
  /* generated.vhdl:2168:37  */
  assign n4239_o = ~n4238_o;
  /* generated.vhdl:2168:37  */
  assign n4240_o = n4234_o & n4239_o;
  /* generated.vhdl:2168:37  */
  assign n4241_o = n4234_o & n4238_o;
  /* generated.vhdl:2168:37  */
  assign n4242_o = n4235_o & n4239_o;
  /* generated.vhdl:2168:37  */
  assign n4243_o = n4235_o & n4238_o;
  /* generated.vhdl:2168:37  */
  assign n4244_o = n4236_o & n4239_o;
  /* generated.vhdl:2168:37  */
  assign n4245_o = n4236_o & n4238_o;
  /* generated.vhdl:2168:37  */
  assign n4246_o = n4237_o & n4239_o;
  /* generated.vhdl:2168:37  */
  assign n4247_o = n4237_o & n4238_o;
  assign n4248_o = tempff[0]; // extract
  /* generated.vhdl:2168:37  */
  assign n4249_o = n4240_o ? 1'b1 : n4248_o;
  assign n4250_o = tempff[1]; // extract
  /* generated.vhdl:2168:37  */
  assign n4251_o = n4241_o ? 1'b1 : n4250_o;
  assign n4252_o = tempff[2]; // extract
  /* generated.vhdl:2168:37  */
  assign n4253_o = n4242_o ? 1'b1 : n4252_o;
  assign n4254_o = tempff[3]; // extract
  /* generated.vhdl:2168:37  */
  assign n4255_o = n4243_o ? 1'b1 : n4254_o;
  assign n4256_o = tempff[4]; // extract
  /* generated.vhdl:2168:37  */
  assign n4257_o = n4244_o ? 1'b1 : n4256_o;
  assign n4258_o = tempff[5]; // extract
  /* generated.vhdl:2168:37  */
  assign n4259_o = n4245_o ? 1'b1 : n4258_o;
  assign n4260_o = tempff[6]; // extract
  /* generated.vhdl:2168:37  */
  assign n4261_o = n4246_o ? 1'b1 : n4260_o;
  assign n4262_o = tempff[7]; // extract
  /* generated.vhdl:2168:37  */
  assign n4263_o = n4247_o ? 1'b1 : n4262_o;
  assign n4264_o = {n4263_o, n4261_o, n4259_o, n4257_o, n4255_o, n4253_o, n4251_o, n4249_o};
  /* generated.vhdl:2171:37  */
  assign n4265_o = n3876_o[2]; // extract
  /* generated.vhdl:2171:37  */
  assign n4266_o = ~n4265_o;
  /* generated.vhdl:2171:37  */
  assign n4267_o = n3876_o[1]; // extract
  /* generated.vhdl:2171:37  */
  assign n4268_o = ~n4267_o;
  /* generated.vhdl:2171:37  */
  assign n4269_o = n4266_o & n4268_o;
  /* generated.vhdl:2171:37  */
  assign n4270_o = n4266_o & n4267_o;
  /* generated.vhdl:2171:37  */
  assign n4271_o = n4265_o & n4268_o;
  /* generated.vhdl:2171:37  */
  assign n4272_o = n4265_o & n4267_o;
  /* generated.vhdl:2171:37  */
  assign n4273_o = n3876_o[0]; // extract
  /* generated.vhdl:2171:37  */
  assign n4274_o = ~n4273_o;
  /* generated.vhdl:2171:37  */
  assign n4275_o = n4269_o & n4274_o;
  /* generated.vhdl:2171:37  */
  assign n4276_o = n4269_o & n4273_o;
  /* generated.vhdl:2171:37  */
  assign n4277_o = n4270_o & n4274_o;
  /* generated.vhdl:2171:37  */
  assign n4278_o = n4270_o & n4273_o;
  /* generated.vhdl:2171:37  */
  assign n4279_o = n4271_o & n4274_o;
  /* generated.vhdl:2171:37  */
  assign n4280_o = n4271_o & n4273_o;
  /* generated.vhdl:2171:37  */
  assign n4281_o = n4272_o & n4274_o;
  /* generated.vhdl:2171:37  */
  assign n4282_o = n4272_o & n4273_o;
  assign n4283_o = tempff[0]; // extract
  /* generated.vhdl:2171:37  */
  assign n4284_o = n4275_o ? 1'b0 : n4283_o;
  assign n4285_o = tempff[1]; // extract
  /* generated.vhdl:2171:37  */
  assign n4286_o = n4276_o ? 1'b0 : n4285_o;
  assign n4287_o = tempff[2]; // extract
  /* generated.vhdl:2171:37  */
  assign n4288_o = n4277_o ? 1'b0 : n4287_o;
  assign n4289_o = tempff[3]; // extract
  /* generated.vhdl:2171:37  */
  assign n4290_o = n4278_o ? 1'b0 : n4289_o;
  assign n4291_o = tempff[4]; // extract
  /* generated.vhdl:2171:37  */
  assign n4292_o = n4279_o ? 1'b0 : n4291_o;
  assign n4293_o = tempff[5]; // extract
  /* generated.vhdl:2171:37  */
  assign n4294_o = n4280_o ? 1'b0 : n4293_o;
  assign n4295_o = tempff[6]; // extract
  /* generated.vhdl:2171:37  */
  assign n4296_o = n4281_o ? 1'b0 : n4295_o;
  assign n4297_o = tempff[7]; // extract
  /* generated.vhdl:2171:37  */
  assign n4298_o = n4282_o ? 1'b0 : n4297_o;
  assign n4299_o = {n4298_o, n4296_o, n4294_o, n4292_o, n4290_o, n4288_o, n4286_o, n4284_o};
  /* generated.vhdl:2171:45  */
  assign n4300_o = tempff[0]; // extract
  /* generated.vhdl:2171:37  */
  assign n4301_o = tempff[1]; // extract
  assign n4302_o = tempff[2]; // extract
  assign n4303_o = tempff[3]; // extract
  assign n4304_o = tempff[4]; // extract
  assign n4305_o = tempff[5]; // extract
  assign n4306_o = tempff[6]; // extract
  assign n4307_o = tempff[7]; // extract
  /* generated.vhdl:2174:61  */
  assign n4308_o = n3884_o[1:0]; // extract
  /* generated.vhdl:2174:61  */
  always @*
    case (n4308_o)
      2'b00: n4309_o = n4300_o;
      2'b01: n4309_o = n4301_o;
      2'b10: n4309_o = n4302_o;
      2'b11: n4309_o = n4303_o;
    endcase
  /* generated.vhdl:2174:61  */
  assign n4310_o = n3884_o[1:0]; // extract
  /* generated.vhdl:2174:61  */
  always @*
    case (n4310_o)
      2'b00: n4311_o = n4304_o;
      2'b01: n4311_o = n4305_o;
      2'b10: n4311_o = n4306_o;
      2'b11: n4311_o = n4307_o;
    endcase
  /* generated.vhdl:2174:61  */
  assign n4312_o = n3884_o[2]; // extract
  /* generated.vhdl:2174:61  */
  assign n4313_o = n4312_o ? n4311_o : n4309_o;
  /* generated.vhdl:2174:37  */
  assign n4314_o = n3882_o[2]; // extract
  /* generated.vhdl:2174:37  */
  assign n4315_o = ~n4314_o;
  /* generated.vhdl:2174:37  */
  assign n4316_o = n3882_o[1]; // extract
  /* generated.vhdl:2174:37  */
  assign n4317_o = ~n4316_o;
  /* generated.vhdl:2174:37  */
  assign n4318_o = n4315_o & n4317_o;
  /* generated.vhdl:2174:37  */
  assign n4319_o = n4315_o & n4316_o;
  /* generated.vhdl:2174:37  */
  assign n4320_o = n4314_o & n4317_o;
  /* generated.vhdl:2174:37  */
  assign n4321_o = n4314_o & n4316_o;
  /* generated.vhdl:2174:37  */
  assign n4322_o = n3882_o[0]; // extract
  /* generated.vhdl:2174:37  */
  assign n4323_o = ~n4322_o;
  /* generated.vhdl:2174:37  */
  assign n4324_o = n4318_o & n4323_o;
  /* generated.vhdl:2174:37  */
  assign n4325_o = n4318_o & n4322_o;
  /* generated.vhdl:2174:37  */
  assign n4326_o = n4319_o & n4323_o;
  /* generated.vhdl:2174:37  */
  assign n4327_o = n4319_o & n4322_o;
  /* generated.vhdl:2174:37  */
  assign n4328_o = n4320_o & n4323_o;
  /* generated.vhdl:2174:37  */
  assign n4329_o = n4320_o & n4322_o;
  /* generated.vhdl:2174:37  */
  assign n4330_o = n4321_o & n4323_o;
  /* generated.vhdl:2174:37  */
  assign n4331_o = n4321_o & n4322_o;
  assign n4332_o = tempff[0]; // extract
  /* generated.vhdl:2174:37  */
  assign n4333_o = n4324_o ? n4313_o : n4332_o;
  assign n4334_o = tempff[1]; // extract
  /* generated.vhdl:2174:37  */
  assign n4335_o = n4325_o ? n4313_o : n4334_o;
  assign n4336_o = tempff[2]; // extract
  /* generated.vhdl:2174:37  */
  assign n4337_o = n4326_o ? n4313_o : n4336_o;
  assign n4338_o = tempff[3]; // extract
  /* generated.vhdl:2174:37  */
  assign n4339_o = n4327_o ? n4313_o : n4338_o;
  assign n4340_o = tempff[4]; // extract
  /* generated.vhdl:2174:37  */
  assign n4341_o = n4328_o ? n4313_o : n4340_o;
  assign n4342_o = tempff[5]; // extract
  /* generated.vhdl:2174:37  */
  assign n4343_o = n4329_o ? n4313_o : n4342_o;
  assign n4344_o = tempff[6]; // extract
  /* generated.vhdl:2174:37  */
  assign n4345_o = n4330_o ? n4313_o : n4344_o;
  assign n4346_o = tempff[7]; // extract
  /* generated.vhdl:2174:37  */
  assign n4347_o = n4331_o ? n4313_o : n4346_o;
  assign n4348_o = {n4347_o, n4345_o, n4343_o, n4341_o, n4339_o, n4337_o, n4335_o, n4333_o};
  /* generated.vhdl:2174:45  */
  assign n4349_o = reg_dout[0]; // extract
  /* generated.vhdl:2174:37  */
  assign n4350_o = reg_dout[1]; // extract
  assign n4351_o = reg_dout[2]; // extract
  assign n4352_o = reg_dout[3]; // extract
  assign n4353_o = reg_dout[4]; // extract
  assign n4354_o = reg_dout[5]; // extract
  assign n4355_o = reg_dout[6]; // extract
  assign n4356_o = reg_dout[7]; // extract
  /* generated.vhdl:2185:49  */
  assign n4357_o = n3916_o[1:0]; // extract
  /* generated.vhdl:2185:49  */
  always @*
    case (n4357_o)
      2'b00: n4358_o = n4349_o;
      2'b01: n4358_o = n4350_o;
      2'b10: n4358_o = n4351_o;
      2'b11: n4358_o = n4352_o;
    endcase
  /* generated.vhdl:2185:49  */
  assign n4359_o = n3916_o[1:0]; // extract
  /* generated.vhdl:2185:49  */
  always @*
    case (n4359_o)
      2'b00: n4360_o = n4353_o;
      2'b01: n4360_o = n4354_o;
      2'b10: n4360_o = n4355_o;
      2'b11: n4360_o = n4356_o;
    endcase
  /* generated.vhdl:2185:49  */
  assign n4361_o = n3916_o[2]; // extract
  /* generated.vhdl:2185:49  */
  assign n4362_o = n4361_o ? n4360_o : n4358_o;
endmodule

module programcounterif
  (input  clk,
   input  rst,
   input  [1:0] cmd,
   input  [15:0] ovr,
   output [15:0] pc);
  wire [15:0] i1;
  wire n3664_o;
  wire [15:0] n3666_o;
  wire n3668_o;
  wire [15:0] n3670_o;
  wire n3672_o;
  wire n3674_o;
  wire [2:0] n3675_o;
  reg [15:0] n3676_o;
  wire [15:0] n3682_o;
  reg [15:0] n3683_q;
  assign pc = i1; //(module output)
  /* generated.vhdl:2230:12  */
  assign i1 = n3683_q; // (signal)
  /* generated.vhdl:2237:17  */
  assign n3664_o = |(cmd);
  /* generated.vhdl:2240:34  */
  assign n3666_o = i1 + 16'b0000000000000001;
  /* generated.vhdl:2239:21  */
  assign n3668_o = cmd == 2'b10;
  /* generated.vhdl:2242:34  */
  assign n3670_o = i1 + 16'b0000000000000010;
  /* generated.vhdl:2241:21  */
  assign n3672_o = cmd == 2'b01;
  /* generated.vhdl:2243:21  */
  assign n3674_o = cmd == 2'b11;
  /* generated.vhdl:977:22  */
  assign n3675_o = {n3674_o, n3672_o, n3668_o};
  /* generated.vhdl:2238:17  */
  always @*
    case (n3675_o)
      3'b100: n3676_o = ovr;
      3'b010: n3676_o = n3670_o;
      3'b001: n3676_o = n3666_o;
      default: n3676_o = i1;
    endcase
  /* generated.vhdl:2236:9  */
  assign n3682_o = n3664_o ? n3676_o : i1;
  /* generated.vhdl:2236:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3683_q <= 16'b0000000000000000;
    else
      n3683_q <= n3682_o;
endmodule

module serialinstructionif
  (input  clk,
   input  rst,
   input  [7:0] dmi,
   input  pre,
   input  sta,
   input  [15:0] cpc,
   output [7:0] doe,
   output [7:0] dmo,
   output [1:0] ins_depth0,
   output [1:0] ins_depth1,
   output [3:0] ins_cmd,
   output [7:0] ins_param0,
   output [7:0] ins_param1);
  wire [1:0] n3617_o;
  wire [1:0] n3618_o;
  wire [3:0] n3619_o;
  wire [7:0] n3620_o;
  wire [7:0] n3621_o;
  wire [1:0] cmd;
  wire [15:0] addr;
  wire [23:0] dso;
  wire [1:0] n3622_o;
  wire [7:0] smif_doe;
  wire [7:0] smif_dmo;
  wire [23:0] smif_dso;
  wire [1:0] n3636_o;
  wire [1:0] n3638_o;
  wire [3:0] n3645_o;
  wire [3:0] n3648_o;
  wire [7:0] n3653_o;
  wire [7:0] n3655_o;
  wire [21:0] n3657_o;
  wire [23:0] n3658_o;
  wire [3:0] n3660_data; // mem_rd
  assign doe = smif_doe; //(module output)
  assign dmo = smif_dmo; //(module output)
  assign ins_depth0 = n3617_o; //(module output)
  assign ins_depth1 = n3618_o; //(module output)
  assign ins_cmd = n3619_o; //(module output)
  assign ins_param0 = n3620_o; //(module output)
  assign ins_param1 = n3621_o; //(module output)
  /* generated.vhdl:2408:21  */
  assign n3617_o = n3658_o[1:0]; // extract
  /* generated.vhdl:2383:9  */
  assign n3618_o = n3658_o[3:2]; // extract
  /* generated.vhdl:2377:9  */
  assign n3619_o = n3658_o[7:4]; // extract
  /* generated.vhdl:2376:9  */
  assign n3620_o = n3658_o[15:8]; // extract
  /* generated.vhdl:2373:9  */
  assign n3621_o = n3658_o[23:16]; // extract
  /* generated.vhdl:2783:12  */
  assign cmd = n3622_o; // (signal)
  /* generated.vhdl:2784:12  */
  assign addr = cpc; // (signal)
  /* generated.vhdl:2785:12  */
  assign dso = smif_dso; // (signal)
  /* generated.vhdl:2787:16  */
  assign n3622_o = {sta, pre};
  /* generated.vhdl:2790:5  */
  serialmemorymasterif smif (
    .clk(clk),
    .rst(rst),
    .dmi(dmi),
    .cmd(cmd),
    .addr(addr),
    .doe(smif_doe),
    .dmo(smif_dmo),
    .dso(smif_dso));
  /* generated.vhdl:979:32  */
  assign n3636_o = dso[23:22]; // extract
  /* generated.vhdl:980:32  */
  assign n3638_o = dso[21:20]; // extract
  /* generated.vhdl:951:50  */
  assign n3645_o = dso[19:16]; // extract
  /* generated.vhdl:951:29  */
  assign n3648_o = 4'b1111 - n3645_o;
  /* generated.vhdl:982:23  */
  assign n3653_o = dso[15:8]; // extract
  /* generated.vhdl:983:23  */
  assign n3655_o = dso[7:0]; // extract
  /* generated.vhdl:913:14  */
  assign n3657_o = {n3655_o, n3653_o, n3660_data, n3638_o};
  assign n3658_o = {n3657_o, n3636_o};
  /* generated.vhdl:2799:21  */
  reg [3:0] n3659[15:0] ; // memory
  initial begin
    n3659[15] = 4'b0000;
    n3659[14] = 4'b0001;
    n3659[13] = 4'b0010;
    n3659[12] = 4'b0011;
    n3659[11] = 4'b0100;
    n3659[10] = 4'b0101;
    n3659[9] = 4'b0110;
    n3659[8] = 4'b0111;
    n3659[7] = 4'b1000;
    n3659[6] = 4'b1001;
    n3659[5] = 4'b1010;
    n3659[4] = 4'b0000;
    n3659[3] = 4'b0000;
    n3659[2] = 4'b0000;
    n3659[1] = 4'b0000;
    n3659[0] = 4'b0000;
    end
  assign n3660_data = n3659[n3648_o];
  /* generated.vhdl:951:29  */
endmodule

module addressresolutionif
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] din_a,
   input  [7:0] din_b,
   input  [1:0] ins_i_depth0,
   input  [1:0] ins_i_depth1,
   input  [3:0] ins_i_cmd,
   input  [7:0] ins_i_param0,
   input  [7:0] ins_i_param1,
   output [1:0] flag,
   output [7:0] addr_a,
   output [7:0] addr_b,
   output [1:0] ins_o_depth0,
   output [1:0] ins_o_depth1,
   output [3:0] ins_o_cmd,
   output [7:0] ins_o_param0,
   output [7:0] ins_o_param1);
  wire [23:0] n3432_o;
  wire [1:0] n3434_o;
  wire [1:0] n3435_o;
  wire [3:0] n3436_o;
  wire [7:0] n3437_o;
  wire [7:0] n3438_o;
  wire rerst;
  wire recycle;
  wire en_0;
  wire [1:0] i_d_0;
  wire [7:0] i_p_0;
  wire [7:0] o_p_0;
  wire en_1;
  wire [1:0] i_d_1;
  wire [7:0] i_p_1;
  wire [7:0] o_p_1;
  wire endl;
  wire [7:0] are0_addr;
  wire [7:0] are0_o_p;
  wire [7:0] are1_addr;
  wire [7:0] are1_o_p;
  wire endedge_o;
  wire n3444_o;
  wire [7:0] n3450_o;
  wire [7:0] n3451_o;
  wire [7:0] n3452_o;
  wire [7:0] n3453_o;
  wire [1:0] n3456_o;
  wire [1:0] n3458_o;
  wire [3:0] n3460_o;
  wire n3481_o;
  wire n3484_o;
  wire n3487_o;
  wire n3490_o;
  wire n3493_o;
  wire n3496_o;
  wire n3499_o;
  wire n3502_o;
  wire n3505_o;
  wire n3508_o;
  wire n3511_o;
  wire [10:0] n3512_o;
  reg [3:0] n3514_o;
  wire [3:0] n3518_o;
  wire [7:0] n3519_o;
  wire [15:0] n3520_o;
  wire [23:0] n3521_o;
  wire [1:0] n3531_o;
  wire [1:0] n3533_o;
  wire [3:0] n3540_o;
  wire [3:0] n3543_o;
  wire [7:0] n3548_o;
  wire [7:0] n3550_o;
  wire [21:0] n3552_o;
  wire [23:0] n3553_o;
  wire [3:0] n3577_o;
  wire n3579_o;
  wire n3580_o;
  wire n3581_o;
  wire [3:0] n3584_o;
  wire n3586_o;
  wire n3587_o;
  wire n3588_o;
  wire [1:0] n3591_o;
  wire n3593_o;
  wire n3594_o;
  wire n3595_o;
  wire n3596_o;
  wire [1:0] n3598_o;
  wire n3600_o;
  wire n3601_o;
  wire n3602_o;
  wire n3603_o;
  wire [1:0] n3604_o;
  wire [7:0] n3605_o;
  wire [1:0] n3606_o;
  wire [7:0] n3607_o;
  reg n3608_q;
  wire [1:0] n3609_o;
  wire [23:0] n3610_o;
  reg [23:0] n3611_q;
  wire [3:0] n3613_data; // mem_rd
  assign flag = n3609_o; //(module output)
  assign addr_a = are0_addr; //(module output)
  assign addr_b = are1_addr; //(module output)
  assign ins_o_depth0 = n3434_o; //(module output)
  assign ins_o_depth1 = n3435_o; //(module output)
  assign ins_o_cmd = n3436_o; //(module output)
  assign ins_o_param0 = n3437_o; //(module output)
  assign ins_o_param1 = n3438_o; //(module output)
  /* generated.vhdl:4077:13  */
  assign n3432_o = {ins_i_param1, ins_i_param0, ins_i_cmd, ins_i_depth1, ins_i_depth0};
  /* generated.vhdl:4077:13  */
  assign n3434_o = n3611_q[1:0]; // extract
  assign n3435_o = n3611_q[3:2]; // extract
  assign n3436_o = n3611_q[7:4]; // extract
  assign n3437_o = n3611_q[15:8]; // extract
  assign n3438_o = n3611_q[23:16]; // extract
  /* generated.vhdl:2388:12  */
  assign rerst = n3444_o; // (signal)
  /* generated.vhdl:2388:19  */
  assign recycle = endedge_o; // (signal)
  /* generated.vhdl:2390:12  */
  assign en_0 = n3596_o; // (signal)
  /* generated.vhdl:2391:12  */
  assign i_d_0 = n3604_o; // (signal)
  /* generated.vhdl:2392:12  */
  assign i_p_0 = n3605_o; // (signal)
  /* generated.vhdl:2393:12  */
  assign o_p_0 = are0_o_p; // (signal)
  /* generated.vhdl:2395:12  */
  assign en_1 = n3603_o; // (signal)
  /* generated.vhdl:2396:12  */
  assign i_d_1 = n3606_o; // (signal)
  /* generated.vhdl:2397:12  */
  assign i_p_1 = n3607_o; // (signal)
  /* generated.vhdl:2398:12  */
  assign o_p_1 = are1_o_p; // (signal)
  /* generated.vhdl:2400:12  */
  assign endl = n3608_q; // (signal)
  /* generated.vhdl:2403:5  */
  addressresolutionengine are0 (
    .clk(clk),
    .rst(rerst),
    .en(en_0),
    .din(din_a),
    .i_d(i_d_0),
    .i_p(i_p_0),
    .addr(are0_addr),
    .o_p(are0_o_p));
  /* generated.vhdl:2414:5  */
  addressresolutionengine are1 (
    .clk(clk),
    .rst(rerst),
    .en(en_1),
    .din(din_b),
    .i_d(i_d_1),
    .i_p(i_p_1),
    .addr(are1_addr),
    .o_p(are1_o_p));
  /* generated.vhdl:2427:5  */
  edge_444d4678962b430a220e65fc651441febdde9a5b endedge (
    .clk(clk),
    .i(en),
    .o(endedge_o));
  /* generated.vhdl:2435:21  */
  assign n3444_o = rst | recycle;
  /* generated.vhdl:2449:30  */
  assign n3450_o = en_0 ? o_p_0 : n3451_o;
  /* generated.vhdl:2449:57  */
  assign n3451_o = n3432_o[15:8]; // extract
  /* generated.vhdl:2450:30  */
  assign n3452_o = en_1 ? o_p_1 : n3453_o;
  /* generated.vhdl:2450:57  */
  assign n3453_o = n3432_o[23:16]; // extract
  /* generated.vhdl:2453:42  */
  assign n3456_o = n3432_o[1:0]; // extract
  /* generated.vhdl:2454:42  */
  assign n3458_o = n3432_o[3:2]; // extract
  /* generated.vhdl:2455:31  */
  assign n3460_o = n3432_o[7:4]; // extract
  /* generated.vhdl:957:17  */
  assign n3481_o = n3460_o == 4'b0000;
  /* generated.vhdl:958:17  */
  assign n3484_o = n3460_o == 4'b0001;
  /* generated.vhdl:959:17  */
  assign n3487_o = n3460_o == 4'b0010;
  /* generated.vhdl:960:17  */
  assign n3490_o = n3460_o == 4'b0011;
  /* generated.vhdl:961:17  */
  assign n3493_o = n3460_o == 4'b0100;
  /* generated.vhdl:962:17  */
  assign n3496_o = n3460_o == 4'b0101;
  /* generated.vhdl:963:17  */
  assign n3499_o = n3460_o == 4'b0110;
  /* generated.vhdl:964:17  */
  assign n3502_o = n3460_o == 4'b0111;
  /* generated.vhdl:965:17  */
  assign n3505_o = n3460_o == 4'b1000;
  /* generated.vhdl:966:17  */
  assign n3508_o = n3460_o == 4'b1001;
  /* generated.vhdl:967:17  */
  assign n3511_o = n3460_o == 4'b1010;
  assign n3512_o = {n3511_o, n3508_o, n3505_o, n3502_o, n3499_o, n3496_o, n3493_o, n3490_o, n3487_o, n3484_o, n3481_o};
  /* generated.vhdl:956:13  */
  always @*
    case (n3512_o)
      11'b10000000000: n3514_o = 4'b1010;
      11'b01000000000: n3514_o = 4'b1001;
      11'b00100000000: n3514_o = 4'b1000;
      11'b00010000000: n3514_o = 4'b0111;
      11'b00001000000: n3514_o = 4'b0110;
      11'b00000100000: n3514_o = 4'b0101;
      11'b00000010000: n3514_o = 4'b0100;
      11'b00000001000: n3514_o = 4'b0011;
      11'b00000000100: n3514_o = 4'b0010;
      11'b00000000010: n3514_o = 4'b0001;
      11'b00000000001: n3514_o = 4'b0000;
      default: n3514_o = 4'bX;
    endcase
  /* generated.vhdl:1010:27  */
  assign n3518_o = {n3456_o, n3458_o};
  /* generated.vhdl:1010:35  */
  assign n3519_o = {n3518_o, n3514_o};
  /* generated.vhdl:1010:42  */
  assign n3520_o = {n3519_o, n3450_o};
  /* generated.vhdl:1010:50  */
  assign n3521_o = {n3520_o, n3452_o};
  /* generated.vhdl:979:32  */
  assign n3531_o = n3521_o[23:22]; // extract
  /* generated.vhdl:980:32  */
  assign n3533_o = n3521_o[21:20]; // extract
  /* generated.vhdl:951:50  */
  assign n3540_o = n3521_o[19:16]; // extract
  /* generated.vhdl:951:29  */
  assign n3543_o = 4'b1111 - n3540_o;
  /* generated.vhdl:982:23  */
  assign n3548_o = n3521_o[15:8]; // extract
  /* generated.vhdl:983:23  */
  assign n3550_o = n3521_o[7:0]; // extract
  assign n3552_o = {n3550_o, n3548_o, n3613_data, n3533_o};
  assign n3553_o = {n3552_o, n3531_o};
  /* generated.vhdl:2463:31  */
  assign n3577_o = n3611_q[7:4]; // extract
  /* generated.vhdl:2463:35  */
  assign n3579_o = n3577_o == 4'b0110;
  /* generated.vhdl:2463:41  */
  assign n3580_o = endl & n3579_o;
  /* generated.vhdl:2463:20  */
  assign n3581_o = n3580_o ? 1'b1 : 1'b0;
  /* generated.vhdl:2464:31  */
  assign n3584_o = n3611_q[7:4]; // extract
  /* generated.vhdl:2464:35  */
  assign n3586_o = n3584_o == 4'b0000;
  /* generated.vhdl:2464:41  */
  assign n3587_o = endl & n3586_o;
  /* generated.vhdl:2464:20  */
  assign n3588_o = n3587_o ? 1'b1 : 1'b0;
  /* generated.vhdl:2466:28  */
  assign n3591_o = n3432_o[1:0]; // extract
  /* generated.vhdl:2466:35  */
  assign n3593_o = n3591_o == 2'b00;
  /* generated.vhdl:2466:43  */
  assign n3594_o = |(n3609_o);
  /* generated.vhdl:2466:39  */
  assign n3595_o = n3593_o | n3594_o;
  /* generated.vhdl:2466:17  */
  assign n3596_o = n3595_o ? 1'b0 : en;
  /* generated.vhdl:2467:28  */
  assign n3598_o = n3432_o[3:2]; // extract
  /* generated.vhdl:2467:35  */
  assign n3600_o = n3598_o == 2'b00;
  /* generated.vhdl:2467:43  */
  assign n3601_o = |(n3609_o);
  /* generated.vhdl:2467:39  */
  assign n3602_o = n3600_o | n3601_o;
  /* generated.vhdl:2467:17  */
  assign n3603_o = n3602_o ? 1'b0 : en;
  /* generated.vhdl:2469:20  */
  assign n3604_o = n3432_o[1:0]; // extract
  /* generated.vhdl:2470:20  */
  assign n3605_o = n3432_o[15:8]; // extract
  /* generated.vhdl:2472:20  */
  assign n3606_o = n3432_o[3:2]; // extract
  /* generated.vhdl:2473:20  */
  assign n3607_o = n3432_o[23:16]; // extract
  /* generated.vhdl:2445:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3608_q <= 1'b0;
    else
      n3608_q <= en;
  /* generated.vhdl:2442:9  */
  assign n3609_o = {n3581_o, n3588_o};
  /* generated.vhdl:2445:9  */
  assign n3610_o = en ? n3553_o : n3611_q;
  /* generated.vhdl:2445:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3611_q <= 24'b000000000000000000000000;
    else
      n3611_q <= n3610_o;
  /* generated.vhdl:2434:20  */
  reg [3:0] n3612[15:0] ; // memory
  initial begin
    n3612[15] = 4'b0000;
    n3612[14] = 4'b0001;
    n3612[13] = 4'b0010;
    n3612[12] = 4'b0011;
    n3612[11] = 4'b0100;
    n3612[10] = 4'b0101;
    n3612[9] = 4'b0110;
    n3612[8] = 4'b0111;
    n3612[7] = 4'b1000;
    n3612[6] = 4'b1001;
    n3612[5] = 4'b1010;
    n3612[4] = 4'b0000;
    n3612[3] = 4'b0000;
    n3612[2] = 4'b0000;
    n3612[1] = 4'b0000;
    n3612[0] = 4'b0000;
    end
  assign n3613_data = n3612[n3543_o];
  /* generated.vhdl:951:29  */
endmodule

module booleanoperationsengine
  (input  clk,
   input  rst,
   input  mmmu,
   input  [7:0] mmmx,
   input  [7:0] mmma,
   input  [7:0] mmmb,
   output mmsu,
   output [7:0] mmmq);
  wire [1:0] s;
  wire [1:0] sn;
  wire [7:0] q;
  wire [7:0] qff;
  wire [7:0] x;
  wire [7:0] xff;
  wire [7:0] a;
  wire [7:0] aff;
  wire [7:0] b;
  wire [7:0] bff;
  wire n3081_o;
  wire [1:0] n3083_o;
  wire n3086_o;
  wire n3088_o;
  wire n3090_o;
  wire [3:0] n3091_o;
  reg [1:0] n3095_o;
  wire n3099_o;
  wire n3101_o;
  wire [7:0] n3102_o;
  wire n3104_o;
  wire [7:0] n3105_o;
  wire n3107_o;
  wire [7:0] n3108_o;
  wire n3110_o;
  wire [7:0] n3111_o;
  wire n3113_o;
  wire [7:0] n3114_o;
  wire [7:0] n3115_o;
  wire n3117_o;
  wire [7:0] n3118_o;
  wire [7:0] n3119_o;
  wire n3121_o;
  wire [7:0] n3122_o;
  wire [7:0] n3123_o;
  wire n3125_o;
  wire [7:0] n3126_o;
  wire n3128_o;
  wire [7:0] n3129_o;
  wire [7:0] n3130_o;
  wire n3132_o;
  wire [2:0] n3133_o;
  wire [30:0] n3134_o;
  wire [7:0] n3135_o;
  wire n3137_o;
  wire [2:0] n3138_o;
  wire [30:0] n3139_o;
  wire [7:0] n3140_o;
  wire n3142_o;
  wire [2:0] n3143_o;
  wire [30:0] n3144_o;
  wire n3147_o;
  wire [2:0] n3148_o;
  wire [30:0] n3149_o;
  wire n3152_o;
  wire [2:0] n3153_o;
  wire [30:0] n3154_o;
  wire [7:0] n3155_o;
  wire n3157_o;
  wire n3158_o;
  wire [7:0] n3160_o;
  wire n3162_o;
  wire n3163_o;
  wire [7:0] n3165_o;
  wire n3167_o;
  wire n3168_o;
  wire [7:0] n3170_o;
  wire n3172_o;
  wire n3173_o;
  wire n3174_o;
  wire [7:0] n3176_o;
  wire n3178_o;
  wire n3179_o;
  wire n3180_o;
  wire [7:0] n3182_o;
  wire n3184_o;
  wire n3185_o;
  wire n3186_o;
  wire [7:0] n3188_o;
  wire n3190_o;
  wire n3191_o;
  wire n3192_o;
  wire n3193_o;
  wire n3194_o;
  wire n3195_o;
  wire n3196_o;
  wire n3197_o;
  wire n3198_o;
  wire [7:0] n3201_o;
  wire [7:0] n3203_o;
  wire [7:0] n3205_o;
  wire [7:0] n3207_o;
  wire [7:0] n3209_o;
  wire [7:0] n3211_o;
  wire [7:0] n3213_o;
  wire [7:0] n3215_o;
  wire n3217_o;
  wire n3218_o;
  wire n3219_o;
  wire n3220_o;
  wire n3221_o;
  wire n3222_o;
  wire n3223_o;
  wire n3224_o;
  wire n3225_o;
  wire [7:0] n3228_o;
  wire [7:0] n3230_o;
  wire [7:0] n3232_o;
  wire [7:0] n3234_o;
  wire [7:0] n3236_o;
  wire [7:0] n3238_o;
  wire [7:0] n3240_o;
  wire [7:0] n3242_o;
  wire n3244_o;
  wire n3245_o;
  wire [7:0] n3247_o;
  wire n3248_o;
  wire [7:0] n3250_o;
  wire [7:0] n3251_o;
  wire n3252_o;
  wire [7:0] n3254_o;
  wire [7:0] n3255_o;
  wire n3256_o;
  wire [7:0] n3258_o;
  wire [7:0] n3259_o;
  wire n3260_o;
  wire [7:0] n3262_o;
  wire [7:0] n3263_o;
  wire n3264_o;
  wire [7:0] n3266_o;
  wire [7:0] n3267_o;
  wire n3268_o;
  wire [7:0] n3270_o;
  wire [7:0] n3271_o;
  wire n3272_o;
  wire [7:0] n3274_o;
  wire [7:0] n3275_o;
  wire n3277_o;
  wire n3278_o;
  wire n3279_o;
  wire [1:0] n3280_o;
  wire n3281_o;
  wire [2:0] n3282_o;
  wire n3283_o;
  wire [3:0] n3284_o;
  wire n3285_o;
  wire [4:0] n3286_o;
  wire n3287_o;
  wire [5:0] n3288_o;
  wire n3289_o;
  wire [6:0] n3290_o;
  wire n3291_o;
  wire [7:0] n3292_o;
  wire n3294_o;
  wire [3:0] n3295_o;
  wire [3:0] n3296_o;
  wire [7:0] n3297_o;
  wire n3299_o;
  wire n3300_o;
  wire n3301_o;
  wire n3302_o;
  wire n3303_o;
  wire n3304_o;
  wire n3305_o;
  wire n3306_o;
  wire n3307_o;
  wire [3:0] n3308_o;
  wire [3:0] n3309_o;
  wire [7:0] n3310_o;
  wire n3312_o;
  wire n3313_o;
  wire n3314_o;
  wire n3315_o;
  wire n3316_o;
  wire n3317_o;
  wire n3318_o;
  wire n3319_o;
  wire n3320_o;
  wire n3321_o;
  wire n3322_o;
  wire n3323_o;
  wire n3324_o;
  wire n3325_o;
  wire n3326_o;
  wire n3327_o;
  wire n3328_o;
  wire n3329_o;
  wire n3330_o;
  wire n3331_o;
  wire n3332_o;
  wire n3333_o;
  wire [7:0] n3336_o;
  wire [7:0] n3338_o;
  wire [7:0] n3340_o;
  wire [7:0] n3342_o;
  wire [7:0] n3344_o;
  wire [7:0] n3346_o;
  wire [7:0] n3348_o;
  wire n3350_o;
  wire n3351_o;
  wire [7:0] n3353_o;
  wire n3355_o;
  wire n3356_o;
  wire [7:0] n3358_o;
  wire n3360_o;
  wire n3361_o;
  wire [7:0] n3363_o;
  wire n3365_o;
  wire n3366_o;
  wire [7:0] n3368_o;
  wire n3370_o;
  wire n3371_o;
  wire [7:0] n3373_o;
  wire n3375_o;
  wire n3376_o;
  wire [7:0] n3378_o;
  wire n3380_o;
  wire n3381_o;
  wire [7:0] n3383_o;
  wire n3385_o;
  wire n3386_o;
  wire [7:0] n3388_o;
  wire n3390_o;
  wire [34:0] n3391_o;
  reg [7:0] n3392_o;
  wire n3394_o;
  wire n3396_o;
  wire [3:0] n3397_o;
  reg n3400_o;
  reg [7:0] n3403_o;
  reg [7:0] n3406_o;
  reg [7:0] n3408_o;
  reg [7:0] n3410_o;
  reg [7:0] n3412_o;
  reg [1:0] n3414_q;
  reg [7:0] n3415_q;
  reg [7:0] n3416_q;
  reg [7:0] n3417_q;
  reg [7:0] n3418_q;
  wire [7:0] n3419_o;
  wire [2:0] n3421_o;
  wire [7:0] n3422_o;
  wire [7:0] n3423_o;
  wire [7:0] n3424_o;
  wire [2:0] n3426_o;
  wire [7:0] n3427_o;
  wire [7:0] n3428_o;
  assign mmsu = n3400_o; //(module output)
  assign mmmq = n3403_o; //(module output)
  /* generated.vhdl:4066:16  */
  assign s = n3414_q; // (signal)
  /* generated.vhdl:4066:19  */
  assign sn = n3095_o; // (signal)
  /* generated.vhdl:4069:16  */
  assign q = n3406_o; // (signal)
  /* generated.vhdl:4069:19  */
  assign qff = n3415_q; // (signal)
  /* generated.vhdl:4070:16  */
  assign x = n3408_o; // (signal)
  /* generated.vhdl:4070:19  */
  assign xff = n3416_q; // (signal)
  /* generated.vhdl:4071:16  */
  assign a = n3410_o; // (signal)
  /* generated.vhdl:4071:19  */
  assign aff = n3417_q; // (signal)
  /* generated.vhdl:4072:16  */
  assign b = n3412_o; // (signal)
  /* generated.vhdl:4072:19  */
  assign bff = n3418_q; // (signal)
  /* generated.vhdl:4097:17  */
  assign n3081_o = s == 2'b00;
  /* generated.vhdl:4098:38  */
  assign n3083_o = mmmu ? 2'b10 : 2'b01;
  /* generated.vhdl:4098:17  */
  assign n3086_o = s == 2'b01;
  /* generated.vhdl:4099:17  */
  assign n3088_o = s == 2'b10;
  /* generated.vhdl:4100:17  */
  assign n3090_o = s == 2'b11;
  /* generated.vhdl:3622:17  */
  assign n3091_o = {n3090_o, n3088_o, n3086_o, n3081_o};
  /* generated.vhdl:4096:13  */
  always @*
    case (n3091_o)
      4'b1000: n3095_o = 2'b00;
      4'b0100: n3095_o = 2'b11;
      4'b0010: n3095_o = n3083_o;
      4'b0001: n3095_o = 2'b01;
      default: n3095_o = s;
    endcase
  /* generated.vhdl:4117:17  */
  assign n3099_o = s == 2'b00;
  /* generated.vhdl:4122:17  */
  assign n3101_o = s == 2'b01;
  /* generated.vhdl:4130:48  */
  assign n3102_o = aff & bff;
  /* generated.vhdl:4130:25  */
  assign n3104_o = xff == 8'b00000000;
  /* generated.vhdl:4131:48  */
  assign n3105_o = aff | bff;
  /* generated.vhdl:4131:25  */
  assign n3107_o = xff == 8'b00000001;
  /* generated.vhdl:4132:48  */
  assign n3108_o = aff ^ bff;
  /* generated.vhdl:4132:25  */
  assign n3110_o = xff == 8'b00000010;
  /* generated.vhdl:4133:44  */
  assign n3111_o = ~aff;
  /* generated.vhdl:4133:25  */
  assign n3113_o = xff == 8'b00000011;
  /* generated.vhdl:4134:53  */
  assign n3114_o = aff & bff;
  /* generated.vhdl:4134:44  */
  assign n3115_o = ~n3114_o;
  /* generated.vhdl:4134:25  */
  assign n3117_o = xff == 8'b00000100;
  /* generated.vhdl:4135:53  */
  assign n3118_o = aff | bff;
  /* generated.vhdl:4135:44  */
  assign n3119_o = ~n3118_o;
  /* generated.vhdl:4135:25  */
  assign n3121_o = xff == 8'b00000101;
  /* generated.vhdl:4136:53  */
  assign n3122_o = aff ^ bff;
  /* generated.vhdl:4136:44  */
  assign n3123_o = ~n3122_o;
  /* generated.vhdl:4136:25  */
  assign n3125_o = xff == 8'b00000110;
  /* generated.vhdl:4137:44  */
  assign n3126_o = ~bff;
  /* generated.vhdl:4137:25  */
  assign n3128_o = xff == 8'b00000111;
  /* generated.vhdl:4138:52  */
  assign n3129_o = ~bff;
  /* generated.vhdl:4138:48  */
  assign n3130_o = aff & n3129_o;
  /* generated.vhdl:4138:25  */
  assign n3132_o = xff == 8'b00001000;
  /* generated.vhdl:4143:82  */
  assign n3133_o = bff[2:0]; // extract
  /* generated.vhdl:4143:59  */
  assign n3134_o = {28'b0, n3133_o};  //  uext
  /* generated.vhdl:4143:33  */
  assign n3135_o = aff << n3134_o;
  /* generated.vhdl:4141:25  */
  assign n3137_o = xff == 8'b00001001;
  /* generated.vhdl:4147:83  */
  assign n3138_o = bff[2:0]; // extract
  /* generated.vhdl:4147:60  */
  assign n3139_o = {28'b0, n3138_o};  //  uext
  /* generated.vhdl:4147:33  */
  assign n3140_o = aff >> n3139_o;
  /* generated.vhdl:4145:25  */
  assign n3142_o = xff == 8'b00001010;
  /* generated.vhdl:4151:83  */
  assign n3143_o = bff[2:0]; // extract
  /* generated.vhdl:4151:60  */
  assign n3144_o = {28'b0, n3143_o};  //  uext
  /* generated.vhdl:4149:25  */
  assign n3147_o = xff == 8'b00001011;
  /* generated.vhdl:4155:84  */
  assign n3148_o = bff[2:0]; // extract
  /* generated.vhdl:4155:61  */
  assign n3149_o = {28'b0, n3148_o};  //  uext
  /* generated.vhdl:4153:25  */
  assign n3152_o = xff == 8'b00001100;
  /* generated.vhdl:4159:81  */
  assign n3153_o = bff[2:0]; // extract
  /* generated.vhdl:4159:58  */
  assign n3154_o = {28'b0, n3153_o};  //  uext
  /* generated.vhdl:4159:33  */
  assign n3155_o = $signed(aff) >>> n3154_o;
  /* generated.vhdl:4157:25  */
  assign n3157_o = xff == 8'b00001101;
  /* generated.vhdl:4162:57  */
  assign n3158_o = |(aff);
  /* generated.vhdl:4162:54  */
  assign n3160_o = {7'b0000000, n3158_o};
  /* generated.vhdl:4162:25  */
  assign n3162_o = xff == 8'b00001110;
  /* generated.vhdl:4163:57  */
  assign n3163_o = &(aff);
  /* generated.vhdl:4163:54  */
  assign n3165_o = {7'b0000000, n3163_o};
  /* generated.vhdl:4163:25  */
  assign n3167_o = xff == 8'b00001111;
  /* generated.vhdl:4164:57  */
  assign n3168_o = ^(aff);
  /* generated.vhdl:4164:54  */
  assign n3170_o = {7'b0000000, n3168_o};
  /* generated.vhdl:4164:25  */
  assign n3172_o = xff == 8'b00010000;
  /* generated.vhdl:4165:62  */
  assign n3173_o = |(aff);
  /* generated.vhdl:4165:57  */
  assign n3174_o = ~n3173_o;
  /* generated.vhdl:4165:54  */
  assign n3176_o = {7'b0000000, n3174_o};
  /* generated.vhdl:4165:25  */
  assign n3178_o = xff == 8'b00010001;
  /* generated.vhdl:4166:62  */
  assign n3179_o = &(aff);
  /* generated.vhdl:4166:57  */
  assign n3180_o = ~n3179_o;
  /* generated.vhdl:4166:54  */
  assign n3182_o = {7'b0000000, n3180_o};
  /* generated.vhdl:4166:25  */
  assign n3184_o = xff == 8'b00010010;
  /* generated.vhdl:4167:62  */
  assign n3185_o = ^(aff);
  /* generated.vhdl:4167:57  */
  assign n3186_o = ~n3185_o;
  /* generated.vhdl:4167:54  */
  assign n3188_o = {7'b0000000, n3186_o};
  /* generated.vhdl:4167:25  */
  assign n3190_o = xff == 8'b00010011;
  /* generated.vhdl:4171:35  */
  assign n3191_o = aff[7]; // extract
  /* generated.vhdl:4172:38  */
  assign n3192_o = aff[6]; // extract
  /* generated.vhdl:4173:38  */
  assign n3193_o = aff[5]; // extract
  /* generated.vhdl:4174:38  */
  assign n3194_o = aff[4]; // extract
  /* generated.vhdl:4175:38  */
  assign n3195_o = aff[3]; // extract
  /* generated.vhdl:4176:38  */
  assign n3196_o = aff[2]; // extract
  /* generated.vhdl:4177:38  */
  assign n3197_o = aff[1]; // extract
  /* generated.vhdl:4178:38  */
  assign n3198_o = aff[0]; // extract
  /* generated.vhdl:4178:29  */
  assign n3201_o = n3198_o ? 8'b00000111 : 8'b00001000;
  /* generated.vhdl:4177:29  */
  assign n3203_o = n3197_o ? 8'b00000110 : n3201_o;
  /* generated.vhdl:4176:29  */
  assign n3205_o = n3196_o ? 8'b00000101 : n3203_o;
  /* generated.vhdl:4175:29  */
  assign n3207_o = n3195_o ? 8'b00000100 : n3205_o;
  /* generated.vhdl:4174:29  */
  assign n3209_o = n3194_o ? 8'b00000011 : n3207_o;
  /* generated.vhdl:4173:29  */
  assign n3211_o = n3193_o ? 8'b00000010 : n3209_o;
  /* generated.vhdl:4172:29  */
  assign n3213_o = n3192_o ? 8'b00000001 : n3211_o;
  /* generated.vhdl:4171:29  */
  assign n3215_o = n3191_o ? 8'b00000000 : n3213_o;
  /* generated.vhdl:4170:25  */
  assign n3217_o = xff == 8'b00010100;
  /* generated.vhdl:4184:35  */
  assign n3218_o = aff[0]; // extract
  /* generated.vhdl:4185:38  */
  assign n3219_o = aff[1]; // extract
  /* generated.vhdl:4186:38  */
  assign n3220_o = aff[2]; // extract
  /* generated.vhdl:4187:38  */
  assign n3221_o = aff[3]; // extract
  /* generated.vhdl:4188:38  */
  assign n3222_o = aff[4]; // extract
  /* generated.vhdl:4189:38  */
  assign n3223_o = aff[5]; // extract
  /* generated.vhdl:4190:38  */
  assign n3224_o = aff[6]; // extract
  /* generated.vhdl:4191:38  */
  assign n3225_o = aff[7]; // extract
  /* generated.vhdl:4191:29  */
  assign n3228_o = n3225_o ? 8'b00000111 : 8'b00001000;
  /* generated.vhdl:4190:29  */
  assign n3230_o = n3224_o ? 8'b00000110 : n3228_o;
  /* generated.vhdl:4189:29  */
  assign n3232_o = n3223_o ? 8'b00000101 : n3230_o;
  /* generated.vhdl:4188:29  */
  assign n3234_o = n3222_o ? 8'b00000100 : n3232_o;
  /* generated.vhdl:4187:29  */
  assign n3236_o = n3221_o ? 8'b00000011 : n3234_o;
  /* generated.vhdl:4186:29  */
  assign n3238_o = n3220_o ? 8'b00000010 : n3236_o;
  /* generated.vhdl:4185:29  */
  assign n3240_o = n3219_o ? 8'b00000001 : n3238_o;
  /* generated.vhdl:4184:29  */
  assign n3242_o = n3218_o ? 8'b00000000 : n3240_o;
  /* generated.vhdl:4183:25  */
  assign n3244_o = xff == 8'b00010101;
  /* generated.vhdl:4198:65  */
  assign n3245_o = aff[0]; // extract
  /* generated.vhdl:4198:60  */
  assign n3247_o = {7'b0000000, n3245_o};
  /* generated.vhdl:4199:65  */
  assign n3248_o = aff[1]; // extract
  /* generated.vhdl:4199:60  */
  assign n3250_o = {7'b0000000, n3248_o};
  /* generated.vhdl:4198:74  */
  assign n3251_o = n3247_o + n3250_o;
  /* generated.vhdl:4200:65  */
  assign n3252_o = aff[2]; // extract
  /* generated.vhdl:4200:60  */
  assign n3254_o = {7'b0000000, n3252_o};
  /* generated.vhdl:4199:74  */
  assign n3255_o = n3251_o + n3254_o;
  /* generated.vhdl:4201:65  */
  assign n3256_o = aff[3]; // extract
  /* generated.vhdl:4201:60  */
  assign n3258_o = {7'b0000000, n3256_o};
  /* generated.vhdl:4200:74  */
  assign n3259_o = n3255_o + n3258_o;
  /* generated.vhdl:4202:65  */
  assign n3260_o = aff[4]; // extract
  /* generated.vhdl:4202:60  */
  assign n3262_o = {7'b0000000, n3260_o};
  /* generated.vhdl:4201:74  */
  assign n3263_o = n3259_o + n3262_o;
  /* generated.vhdl:4203:65  */
  assign n3264_o = aff[5]; // extract
  /* generated.vhdl:4203:60  */
  assign n3266_o = {7'b0000000, n3264_o};
  /* generated.vhdl:4202:74  */
  assign n3267_o = n3263_o + n3266_o;
  /* generated.vhdl:4204:65  */
  assign n3268_o = aff[6]; // extract
  /* generated.vhdl:4204:60  */
  assign n3270_o = {7'b0000000, n3268_o};
  /* generated.vhdl:4203:74  */
  assign n3271_o = n3267_o + n3270_o;
  /* generated.vhdl:4205:65  */
  assign n3272_o = aff[7]; // extract
  /* generated.vhdl:4205:60  */
  assign n3274_o = {7'b0000000, n3272_o};
  /* generated.vhdl:4204:74  */
  assign n3275_o = n3271_o + n3274_o;
  /* generated.vhdl:4196:25  */
  assign n3277_o = xff == 8'b00010110;
  /* generated.vhdl:4209:37  */
  assign n3278_o = aff[0]; // extract
  /* generated.vhdl:4209:46  */
  assign n3279_o = aff[1]; // extract
  /* generated.vhdl:4209:41  */
  assign n3280_o = {n3278_o, n3279_o};
  /* generated.vhdl:4209:55  */
  assign n3281_o = aff[2]; // extract
  /* generated.vhdl:4209:50  */
  assign n3282_o = {n3280_o, n3281_o};
  /* generated.vhdl:4209:64  */
  assign n3283_o = aff[3]; // extract
  /* generated.vhdl:4209:59  */
  assign n3284_o = {n3282_o, n3283_o};
  /* generated.vhdl:4210:36  */
  assign n3285_o = aff[4]; // extract
  /* generated.vhdl:4209:68  */
  assign n3286_o = {n3284_o, n3285_o};
  /* generated.vhdl:4210:45  */
  assign n3287_o = aff[5]; // extract
  /* generated.vhdl:4210:40  */
  assign n3288_o = {n3286_o, n3287_o};
  /* generated.vhdl:4210:54  */
  assign n3289_o = aff[6]; // extract
  /* generated.vhdl:4210:49  */
  assign n3290_o = {n3288_o, n3289_o};
  /* generated.vhdl:4210:63  */
  assign n3291_o = aff[7]; // extract
  /* generated.vhdl:4210:58  */
  assign n3292_o = {n3290_o, n3291_o};
  /* generated.vhdl:4208:25  */
  assign n3294_o = xff == 8'b00010111;
  /* generated.vhdl:4214:37  */
  assign n3295_o = aff[3:0]; // extract
  /* generated.vhdl:4214:55  */
  assign n3296_o = aff[7:4]; // extract
  /* generated.vhdl:4214:50  */
  assign n3297_o = {n3295_o, n3296_o};
  /* generated.vhdl:4213:25  */
  assign n3299_o = xff == 8'b00011000;
  /* generated.vhdl:4218:48  */
  assign n3300_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3301_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3302_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3303_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3304_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3305_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3306_o = aff[7]; // extract
  /* generated.vhdl:4218:48  */
  assign n3307_o = aff[7]; // extract
  assign n3308_o = {n3300_o, n3301_o, n3302_o, n3303_o};
  assign n3309_o = {n3304_o, n3305_o, n3306_o, n3307_o};
  assign n3310_o = {n3308_o, n3309_o};
  /* generated.vhdl:4217:25  */
  assign n3312_o = xff == 8'b00011001;
  /* generated.vhdl:4222:35  */
  assign n3313_o = aff[6]; // extract
  /* generated.vhdl:4222:45  */
  assign n3314_o = aff[7]; // extract
  /* generated.vhdl:4222:39  */
  assign n3315_o = n3313_o != n3314_o;
  /* generated.vhdl:4223:38  */
  assign n3316_o = aff[5]; // extract
  /* generated.vhdl:4223:48  */
  assign n3317_o = aff[7]; // extract
  /* generated.vhdl:4223:42  */
  assign n3318_o = n3316_o != n3317_o;
  /* generated.vhdl:4224:38  */
  assign n3319_o = aff[4]; // extract
  /* generated.vhdl:4224:48  */
  assign n3320_o = aff[7]; // extract
  /* generated.vhdl:4224:42  */
  assign n3321_o = n3319_o != n3320_o;
  /* generated.vhdl:4225:38  */
  assign n3322_o = aff[3]; // extract
  /* generated.vhdl:4225:48  */
  assign n3323_o = aff[7]; // extract
  /* generated.vhdl:4225:42  */
  assign n3324_o = n3322_o != n3323_o;
  /* generated.vhdl:4226:38  */
  assign n3325_o = aff[2]; // extract
  /* generated.vhdl:4226:48  */
  assign n3326_o = aff[7]; // extract
  /* generated.vhdl:4226:42  */
  assign n3327_o = n3325_o != n3326_o;
  /* generated.vhdl:4227:38  */
  assign n3328_o = aff[1]; // extract
  /* generated.vhdl:4227:48  */
  assign n3329_o = aff[7]; // extract
  /* generated.vhdl:4227:42  */
  assign n3330_o = n3328_o != n3329_o;
  /* generated.vhdl:4228:38  */
  assign n3331_o = aff[0]; // extract
  /* generated.vhdl:4228:48  */
  assign n3332_o = aff[7]; // extract
  /* generated.vhdl:4228:42  */
  assign n3333_o = n3331_o != n3332_o;
  /* generated.vhdl:4228:29  */
  assign n3336_o = n3333_o ? 8'b00000110 : 8'b00000111;
  /* generated.vhdl:4227:29  */
  assign n3338_o = n3330_o ? 8'b00000101 : n3336_o;
  /* generated.vhdl:4226:29  */
  assign n3340_o = n3327_o ? 8'b00000100 : n3338_o;
  /* generated.vhdl:4225:29  */
  assign n3342_o = n3324_o ? 8'b00000011 : n3340_o;
  /* generated.vhdl:4224:29  */
  assign n3344_o = n3321_o ? 8'b00000010 : n3342_o;
  /* generated.vhdl:4223:29  */
  assign n3346_o = n3318_o ? 8'b00000001 : n3344_o;
  /* generated.vhdl:4222:29  */
  assign n3348_o = n3315_o ? 8'b00000000 : n3346_o;
  /* generated.vhdl:4221:25  */
  assign n3350_o = xff == 8'b00011010;
  /* generated.vhdl:4234:46  */
  assign n3351_o = $unsigned(aff) < $unsigned(bff);
  /* generated.vhdl:4234:29  */
  assign n3353_o = n3351_o ? 8'b00000001 : qff;
  /* generated.vhdl:4233:25  */
  assign n3355_o = xff == 8'b00011011;
  /* generated.vhdl:4237:46  */
  assign n3356_o = $unsigned(aff) > $unsigned(bff);
  /* generated.vhdl:4237:29  */
  assign n3358_o = n3356_o ? 8'b00000001 : qff;
  /* generated.vhdl:4236:25  */
  assign n3360_o = xff == 8'b00011100;
  /* generated.vhdl:4240:46  */
  assign n3361_o = $unsigned(aff) <= $unsigned(bff);
  /* generated.vhdl:4240:29  */
  assign n3363_o = n3361_o ? 8'b00000001 : qff;
  /* generated.vhdl:4239:25  */
  assign n3365_o = xff == 8'b00011101;
  /* generated.vhdl:4243:46  */
  assign n3366_o = $unsigned(aff) >= $unsigned(bff);
  /* generated.vhdl:4243:29  */
  assign n3368_o = n3366_o ? 8'b00000001 : qff;
  /* generated.vhdl:4242:25  */
  assign n3370_o = xff == 8'b00011110;
  /* generated.vhdl:4247:44  */
  assign n3371_o = $signed(aff) < $signed(bff);
  /* generated.vhdl:4247:29  */
  assign n3373_o = n3371_o ? 8'b00000001 : qff;
  /* generated.vhdl:4246:25  */
  assign n3375_o = xff == 8'b00011111;
  /* generated.vhdl:4250:44  */
  assign n3376_o = $signed(aff) > $signed(bff);
  /* generated.vhdl:4250:29  */
  assign n3378_o = n3376_o ? 8'b00000001 : qff;
  /* generated.vhdl:4249:25  */
  assign n3380_o = xff == 8'b00100000;
  /* generated.vhdl:4253:44  */
  assign n3381_o = $signed(aff) <= $signed(bff);
  /* generated.vhdl:4253:29  */
  assign n3383_o = n3381_o ? 8'b00000001 : qff;
  /* generated.vhdl:4252:25  */
  assign n3385_o = xff == 8'b00100001;
  /* generated.vhdl:4256:44  */
  assign n3386_o = $signed(aff) >= $signed(bff);
  /* generated.vhdl:4256:29  */
  assign n3388_o = n3386_o ? 8'b00000001 : qff;
  /* generated.vhdl:4255:25  */
  assign n3390_o = xff == 8'b00100010;
  assign n3391_o = {n3390_o, n3385_o, n3380_o, n3375_o, n3370_o, n3365_o, n3360_o, n3355_o, n3350_o, n3312_o, n3299_o, n3294_o, n3277_o, n3244_o, n3217_o, n3190_o, n3184_o, n3178_o, n3172_o, n3167_o, n3162_o, n3157_o, n3152_o, n3147_o, n3142_o, n3137_o, n3132_o, n3128_o, n3125_o, n3121_o, n3117_o, n3113_o, n3110_o, n3107_o, n3104_o};
  /* generated.vhdl:4127:21  */
  always @*
    case (n3391_o)
      35'b10000000000000000000000000000000000: n3392_o = n3388_o;
      35'b01000000000000000000000000000000000: n3392_o = n3383_o;
      35'b00100000000000000000000000000000000: n3392_o = n3378_o;
      35'b00010000000000000000000000000000000: n3392_o = n3373_o;
      35'b00001000000000000000000000000000000: n3392_o = n3368_o;
      35'b00000100000000000000000000000000000: n3392_o = n3363_o;
      35'b00000010000000000000000000000000000: n3392_o = n3358_o;
      35'b00000001000000000000000000000000000: n3392_o = n3353_o;
      35'b00000000100000000000000000000000000: n3392_o = n3348_o;
      35'b00000000010000000000000000000000000: n3392_o = n3310_o;
      35'b00000000001000000000000000000000000: n3392_o = n3297_o;
      35'b00000000000100000000000000000000000: n3392_o = n3292_o;
      35'b00000000000010000000000000000000000: n3392_o = n3275_o;
      35'b00000000000001000000000000000000000: n3392_o = n3242_o;
      35'b00000000000000100000000000000000000: n3392_o = n3215_o;
      35'b00000000000000010000000000000000000: n3392_o = n3188_o;
      35'b00000000000000001000000000000000000: n3392_o = n3182_o;
      35'b00000000000000000100000000000000000: n3392_o = n3176_o;
      35'b00000000000000000010000000000000000: n3392_o = n3170_o;
      35'b00000000000000000001000000000000000: n3392_o = n3165_o;
      35'b00000000000000000000100000000000000: n3392_o = n3160_o;
      35'b00000000000000000000010000000000000: n3392_o = n3155_o;
      35'b00000000000000000000001000000000000: n3392_o = n3428_o;
      35'b00000000000000000000000100000000000: n3392_o = n3423_o;
      35'b00000000000000000000000010000000000: n3392_o = n3140_o;
      35'b00000000000000000000000001000000000: n3392_o = n3135_o;
      35'b00000000000000000000000000100000000: n3392_o = n3130_o;
      35'b00000000000000000000000000010000000: n3392_o = n3126_o;
      35'b00000000000000000000000000001000000: n3392_o = n3123_o;
      35'b00000000000000000000000000000100000: n3392_o = n3119_o;
      35'b00000000000000000000000000000010000: n3392_o = n3115_o;
      35'b00000000000000000000000000000001000: n3392_o = n3111_o;
      35'b00000000000000000000000000000000100: n3392_o = n3108_o;
      35'b00000000000000000000000000000000010: n3392_o = n3105_o;
      35'b00000000000000000000000000000000001: n3392_o = n3102_o;
      default: n3392_o = qff;
    endcase
  /* generated.vhdl:4126:17  */
  assign n3394_o = s == 2'b10;
  /* generated.vhdl:4260:17  */
  assign n3396_o = s == 2'b11;
  assign n3397_o = {n3396_o, n3394_o, n3101_o, n3099_o};
  /* generated.vhdl:4116:13  */
  always @*
    case (n3397_o)
      4'b1000: n3400_o = 1'b1;
      4'b0100: n3400_o = 1'b0;
      4'b0010: n3400_o = 1'b0;
      4'b0001: n3400_o = 1'b0;
      default: n3400_o = 1'b0;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3397_o)
      4'b1000: n3403_o = qff;
      4'b0100: n3403_o = 8'b00000000;
      4'b0010: n3403_o = 8'b00000000;
      4'b0001: n3403_o = 8'b00000000;
      default: n3403_o = 8'b00000000;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3397_o)
      4'b1000: n3406_o = qff;
      4'b0100: n3406_o = n3392_o;
      4'b0010: n3406_o = qff;
      4'b0001: n3406_o = 8'b00000000;
      default: n3406_o = qff;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3397_o)
      4'b1000: n3408_o = xff;
      4'b0100: n3408_o = xff;
      4'b0010: n3408_o = mmmx;
      4'b0001: n3408_o = 8'b00000000;
      default: n3408_o = xff;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3397_o)
      4'b1000: n3410_o = aff;
      4'b0100: n3410_o = aff;
      4'b0010: n3410_o = mmma;
      4'b0001: n3410_o = 8'b00000000;
      default: n3410_o = aff;
    endcase
  /* generated.vhdl:4116:13  */
  always @*
    case (n3397_o)
      4'b1000: n3412_o = bff;
      4'b0100: n3412_o = bff;
      4'b0010: n3412_o = mmmb;
      4'b0001: n3412_o = 8'b00000000;
      default: n3412_o = bff;
    endcase
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3414_q <= 2'b00;
    else
      n3414_q <= sn;
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3415_q <= 8'b00000000;
    else
      n3415_q <= q;
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3416_q <= 8'b00000000;
    else
      n3416_q <= x;
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3417_q <= 8'b00000000;
    else
      n3417_q <= a;
  /* generated.vhdl:4084:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n3418_q <= 8'b00000000;
    else
      n3418_q <= b;
  /* generated.vhdl:4151:33  */
  assign n3419_o = aff << n3144_o;
  /* generated.vhdl:4151:33  */
  assign n3421_o = 3'b000 - n3143_o;
  /* generated.vhdl:4151:33  */
  assign n3422_o = aff >> n3421_o;
  /* generated.vhdl:4151:33  */
  assign n3423_o = n3419_o | n3422_o;
  /* generated.vhdl:4155:33  */
  assign n3424_o = aff >> n3149_o;
  /* generated.vhdl:4155:33  */
  assign n3426_o = 3'b000 - n3148_o;
  /* generated.vhdl:4155:33  */
  assign n3427_o = aff << n3426_o;
  /* generated.vhdl:4155:33  */
  assign n3428_o = n3424_o | n3427_o;
endmodule

module mmiobankif_cc92828180ac9519547c9760317e014c3142fa1f
  (input  clk,
   input  rst,
   input  [1:0] rw,
   input  [4:0] addr,
   input  [7:0] mmmi,
   input  [255:0] mm_i,
   input  [31:0] mmui,
   input  [4:0] mmapa,
   input  [4:0] mmbpa,
   output [7:0] mmmo,
   output [255:0] mm_o,
   output [31:0] mmuo,
   output [7:0] mmapo,
   output [7:0] mmbpo);
  wire [255:0] mm;
  wire n1719_o;
  wire [4:0] n1722_o;
  wire [7:0] n1726_o;
  wire [4:0] n1730_o;
  wire [4:0] n1735_o;
  wire n1752_o;
  wire [7:0] n1753_o;
  wire n1757_o;
  wire [30:0] n1758_o;
  wire [31:0] n1759_o;
  wire n1761_o;
  wire n1762_o;
  wire n1765_o;
  wire n1782_o;
  wire [7:0] n1783_o;
  wire n1787_o;
  wire [30:0] n1788_o;
  wire [31:0] n1789_o;
  wire n1791_o;
  wire n1792_o;
  wire n1795_o;
  wire n1812_o;
  wire [7:0] n1813_o;
  wire n1817_o;
  wire [30:0] n1818_o;
  wire [31:0] n1819_o;
  wire n1821_o;
  wire n1822_o;
  wire n1825_o;
  wire n1842_o;
  wire [7:0] n1843_o;
  wire n1847_o;
  wire [30:0] n1848_o;
  wire [31:0] n1849_o;
  wire n1851_o;
  wire n1852_o;
  wire n1855_o;
  wire n1872_o;
  wire [7:0] n1873_o;
  wire n1877_o;
  wire [30:0] n1878_o;
  wire [31:0] n1879_o;
  wire n1881_o;
  wire n1882_o;
  wire n1885_o;
  wire n1902_o;
  wire [7:0] n1903_o;
  wire n1907_o;
  wire [30:0] n1908_o;
  wire [31:0] n1909_o;
  wire n1911_o;
  wire n1912_o;
  wire n1915_o;
  wire n1932_o;
  wire [30:0] n1933_o;
  wire [31:0] n1934_o;
  wire n1936_o;
  wire n1937_o;
  wire n1942_o;
  wire n1961_o;
  wire [7:0] n1962_o;
  wire n1966_o;
  wire [30:0] n1967_o;
  wire [31:0] n1968_o;
  wire n1970_o;
  wire n1971_o;
  wire n1974_o;
  wire n1991_o;
  wire [30:0] n1992_o;
  wire [31:0] n1993_o;
  wire n1995_o;
  wire n1996_o;
  wire n2001_o;
  wire n2020_o;
  wire [30:0] n2021_o;
  wire [31:0] n2022_o;
  wire n2024_o;
  wire n2025_o;
  wire n2030_o;
  wire n2049_o;
  wire [30:0] n2050_o;
  wire [31:0] n2051_o;
  wire n2053_o;
  wire n2054_o;
  wire n2059_o;
  wire n2078_o;
  wire [30:0] n2079_o;
  wire [31:0] n2080_o;
  wire n2082_o;
  wire n2083_o;
  wire n2088_o;
  wire n2107_o;
  wire [30:0] n2108_o;
  wire [31:0] n2109_o;
  wire n2111_o;
  wire n2112_o;
  wire n2117_o;
  wire n2136_o;
  wire [30:0] n2137_o;
  wire [31:0] n2138_o;
  wire n2140_o;
  wire n2141_o;
  wire n2146_o;
  wire n2165_o;
  wire [30:0] n2166_o;
  wire [31:0] n2167_o;
  wire n2169_o;
  wire n2170_o;
  wire n2175_o;
  wire n2194_o;
  wire [30:0] n2195_o;
  wire [31:0] n2196_o;
  wire n2198_o;
  wire n2199_o;
  wire n2204_o;
  wire n2223_o;
  wire [30:0] n2224_o;
  wire [31:0] n2225_o;
  wire n2227_o;
  wire n2228_o;
  wire n2233_o;
  wire n2252_o;
  wire [30:0] n2253_o;
  wire [31:0] n2254_o;
  wire n2256_o;
  wire n2257_o;
  wire n2262_o;
  wire n2281_o;
  wire [7:0] n2282_o;
  wire n2286_o;
  wire [30:0] n2287_o;
  wire [31:0] n2288_o;
  wire n2290_o;
  wire n2291_o;
  wire n2294_o;
  wire n2311_o;
  wire [30:0] n2312_o;
  wire [31:0] n2313_o;
  wire n2315_o;
  wire n2316_o;
  wire n2321_o;
  wire n2340_o;
  wire [30:0] n2341_o;
  wire [31:0] n2342_o;
  wire n2344_o;
  wire n2345_o;
  wire n2350_o;
  wire n2369_o;
  wire [30:0] n2370_o;
  wire [31:0] n2371_o;
  wire n2373_o;
  wire n2374_o;
  wire n2379_o;
  wire n2398_o;
  wire [7:0] n2399_o;
  wire n2403_o;
  wire [30:0] n2404_o;
  wire [31:0] n2405_o;
  wire n2407_o;
  wire n2408_o;
  wire n2411_o;
  wire n2428_o;
  wire [30:0] n2429_o;
  wire [31:0] n2430_o;
  wire n2432_o;
  wire n2433_o;
  wire n2438_o;
  wire n2457_o;
  wire [30:0] n2458_o;
  wire [31:0] n2459_o;
  wire n2461_o;
  wire n2462_o;
  wire n2467_o;
  wire n2486_o;
  wire [30:0] n2487_o;
  wire [31:0] n2488_o;
  wire n2490_o;
  wire n2491_o;
  wire n2496_o;
  wire n2515_o;
  wire [30:0] n2516_o;
  wire [31:0] n2517_o;
  wire n2519_o;
  wire n2520_o;
  wire n2525_o;
  wire n2544_o;
  wire [7:0] n2545_o;
  wire n2549_o;
  wire [30:0] n2550_o;
  wire [31:0] n2551_o;
  wire n2553_o;
  wire n2554_o;
  wire n2557_o;
  wire n2574_o;
  wire [30:0] n2575_o;
  wire [31:0] n2576_o;
  wire n2578_o;
  wire n2579_o;
  wire n2584_o;
  wire n2603_o;
  wire [30:0] n2604_o;
  wire [31:0] n2605_o;
  wire n2607_o;
  wire n2608_o;
  wire n2613_o;
  wire n2632_o;
  wire [7:0] n2633_o;
  wire n2637_o;
  wire [30:0] n2638_o;
  wire [31:0] n2639_o;
  wire n2641_o;
  wire n2642_o;
  wire n2645_o;
  wire n2662_o;
  wire [30:0] n2663_o;
  wire [31:0] n2664_o;
  wire n2666_o;
  wire n2667_o;
  wire n2672_o;
  wire [7:0] n2685_o;
  wire [7:0] n2686_o;
  reg [7:0] n2687_q;
  wire [7:0] n2688_o;
  wire [7:0] n2689_o;
  reg [7:0] n2690_q;
  wire [7:0] n2691_o;
  wire [7:0] n2692_o;
  reg [7:0] n2693_q;
  wire [7:0] n2694_o;
  wire [7:0] n2695_o;
  reg [7:0] n2696_q;
  wire [7:0] n2697_o;
  wire [7:0] n2698_o;
  reg [7:0] n2699_q;
  wire [7:0] n2700_o;
  wire [7:0] n2701_o;
  reg [7:0] n2702_q;
  wire [7:0] n2703_o;
  wire [7:0] n2704_o;
  reg [7:0] n2705_q;
  wire [7:0] n2706_o;
  wire [7:0] n2707_o;
  reg [7:0] n2708_q;
  wire [7:0] n2709_o;
  wire [7:0] n2710_o;
  reg [7:0] n2711_q;
  wire [7:0] n2712_o;
  wire [7:0] n2713_o;
  reg [7:0] n2714_q;
  wire [7:0] n2715_o;
  wire [7:0] n2716_o;
  reg [7:0] n2717_q;
  wire [7:0] n2718_o;
  wire [7:0] n2719_o;
  reg [7:0] n2720_q;
  wire [7:0] n2721_o;
  wire [7:0] n2722_o;
  reg [7:0] n2723_q;
  wire [7:0] n2724_o;
  wire [7:0] n2725_o;
  reg [7:0] n2726_q;
  wire [7:0] n2727_o;
  wire [7:0] n2728_o;
  reg [7:0] n2729_q;
  wire [7:0] n2730_o;
  wire [7:0] n2731_o;
  reg [7:0] n2732_q;
  wire [7:0] n2733_o;
  wire [7:0] n2734_o;
  reg [7:0] n2735_q;
  wire [7:0] n2736_o;
  wire [7:0] n2737_o;
  reg [7:0] n2738_q;
  wire [7:0] n2739_o;
  wire [7:0] n2740_o;
  reg [7:0] n2741_q;
  wire [7:0] n2742_o;
  wire [7:0] n2743_o;
  reg [7:0] n2744_q;
  wire [7:0] n2745_o;
  wire [7:0] n2746_o;
  reg [7:0] n2747_q;
  wire [7:0] n2748_o;
  wire [7:0] n2749_o;
  reg [7:0] n2750_q;
  wire [7:0] n2751_o;
  wire [7:0] n2752_o;
  reg [7:0] n2753_q;
  wire [7:0] n2754_o;
  wire [7:0] n2755_o;
  reg [7:0] n2756_q;
  wire [7:0] n2757_o;
  wire [7:0] n2758_o;
  reg [7:0] n2759_q;
  wire [7:0] n2760_o;
  wire [7:0] n2761_o;
  reg [7:0] n2762_q;
  wire [7:0] n2763_o;
  wire [7:0] n2764_o;
  reg [7:0] n2765_q;
  wire [7:0] n2766_o;
  wire [7:0] n2767_o;
  reg [7:0] n2768_q;
  wire [7:0] n2769_o;
  wire [7:0] n2770_o;
  reg [7:0] n2771_q;
  wire [7:0] n2772_o;
  wire [7:0] n2773_o;
  reg [7:0] n2774_q;
  wire [7:0] n2775_o;
  wire [7:0] n2776_o;
  reg [7:0] n2777_q;
  wire [7:0] n2778_o;
  wire [7:0] n2779_o;
  reg [7:0] n2780_q;
  wire [255:0] n2781_o;
  reg [7:0] n2782_q;
  wire [7:0] n2783_o;
  wire [7:0] n2784_o;
  reg [7:0] n2785_q;
  reg [7:0] n2786_q;
  wire [7:0] n2787_o;
  wire [7:0] n2788_o;
  reg [7:0] n2789_q;
  wire [7:0] n2790_o;
  wire [7:0] n2791_o;
  reg [7:0] n2792_q;
  reg [7:0] n2793_q;
  wire [7:0] n2794_o;
  wire [7:0] n2795_o;
  reg [7:0] n2796_q;
  wire [7:0] n2797_o;
  wire [7:0] n2798_o;
  reg [7:0] n2799_q;
  wire [7:0] n2800_o;
  wire [7:0] n2801_o;
  reg [7:0] n2802_q;
  wire [7:0] n2803_o;
  wire [7:0] n2804_o;
  reg [7:0] n2805_q;
  reg [7:0] n2806_q;
  wire [7:0] n2807_o;
  wire [7:0] n2808_o;
  reg [7:0] n2809_q;
  wire [7:0] n2810_o;
  wire [7:0] n2811_o;
  reg [7:0] n2812_q;
  wire [7:0] n2813_o;
  wire [7:0] n2814_o;
  reg [7:0] n2815_q;
  reg [7:0] n2816_q;
  wire [7:0] n2817_o;
  wire [7:0] n2818_o;
  reg [7:0] n2819_q;
  wire [7:0] n2820_o;
  wire [7:0] n2821_o;
  reg [7:0] n2822_q;
  wire [7:0] n2823_o;
  wire [7:0] n2824_o;
  reg [7:0] n2825_q;
  wire [7:0] n2826_o;
  wire [7:0] n2827_o;
  reg [7:0] n2828_q;
  wire [7:0] n2829_o;
  wire [7:0] n2830_o;
  reg [7:0] n2831_q;
  wire [7:0] n2832_o;
  wire [7:0] n2833_o;
  reg [7:0] n2834_q;
  wire [7:0] n2835_o;
  wire [7:0] n2836_o;
  reg [7:0] n2837_q;
  wire [7:0] n2838_o;
  wire [7:0] n2839_o;
  reg [7:0] n2840_q;
  wire [7:0] n2841_o;
  wire [7:0] n2842_o;
  reg [7:0] n2843_q;
  wire [7:0] n2844_o;
  wire [7:0] n2845_o;
  reg [7:0] n2846_q;
  reg [7:0] n2847_q;
  wire [7:0] n2848_o;
  wire [7:0] n2849_o;
  reg [7:0] n2850_q;
  reg [7:0] n2851_q;
  reg [7:0] n2852_q;
  reg [7:0] n2853_q;
  reg [7:0] n2854_q;
  reg [7:0] n2855_q;
  reg [7:0] n2856_q;
  wire [255:0] n2857_o;
  reg n2858_q;
  reg n2859_q;
  reg n2860_q;
  reg n2861_q;
  reg n2862_q;
  reg n2863_q;
  reg n2864_q;
  reg n2865_q;
  reg n2866_q;
  reg n2867_q;
  reg n2868_q;
  reg n2869_q;
  reg n2870_q;
  reg n2871_q;
  reg n2872_q;
  reg n2873_q;
  reg n2874_q;
  reg n2875_q;
  reg n2876_q;
  reg n2877_q;
  reg n2878_q;
  reg n2879_q;
  reg n2880_q;
  reg n2881_q;
  reg n2882_q;
  reg n2883_q;
  reg n2884_q;
  reg n2885_q;
  reg n2886_q;
  reg n2887_q;
  reg n2888_q;
  reg n2889_q;
  wire [31:0] n2890_o;
  wire n2891_o;
  wire [7:0] n2892_o;
  reg [7:0] n2893_q;
  wire n2894_o;
  wire [7:0] n2895_o;
  reg [7:0] n2896_q;
  wire [7:0] n2897_o;
  wire [7:0] n2898_o;
  wire [7:0] n2899_o;
  wire [7:0] n2900_o;
  wire [7:0] n2901_o;
  wire [7:0] n2902_o;
  wire [7:0] n2903_o;
  wire [7:0] n2904_o;
  wire [7:0] n2905_o;
  wire [7:0] n2906_o;
  wire [7:0] n2907_o;
  wire [7:0] n2908_o;
  wire [7:0] n2909_o;
  wire [7:0] n2910_o;
  wire [7:0] n2911_o;
  wire [7:0] n2912_o;
  wire [7:0] n2913_o;
  wire [7:0] n2914_o;
  wire [7:0] n2915_o;
  wire [7:0] n2916_o;
  wire [7:0] n2917_o;
  wire [7:0] n2918_o;
  wire [7:0] n2919_o;
  wire [7:0] n2920_o;
  wire [7:0] n2921_o;
  wire [7:0] n2922_o;
  wire [7:0] n2923_o;
  wire [7:0] n2924_o;
  wire [7:0] n2925_o;
  wire [7:0] n2926_o;
  wire [7:0] n2927_o;
  wire [7:0] n2928_o;
  wire [1:0] n2929_o;
  reg [7:0] n2930_o;
  wire [1:0] n2931_o;
  reg [7:0] n2932_o;
  wire [1:0] n2933_o;
  reg [7:0] n2934_o;
  wire [1:0] n2935_o;
  reg [7:0] n2936_o;
  wire [1:0] n2937_o;
  reg [7:0] n2938_o;
  wire [1:0] n2939_o;
  reg [7:0] n2940_o;
  wire [1:0] n2941_o;
  reg [7:0] n2942_o;
  wire [1:0] n2943_o;
  reg [7:0] n2944_o;
  wire [1:0] n2945_o;
  reg [7:0] n2946_o;
  wire [1:0] n2947_o;
  reg [7:0] n2948_o;
  wire n2949_o;
  wire [7:0] n2950_o;
  wire [7:0] n2951_o;
  wire [7:0] n2952_o;
  wire [7:0] n2953_o;
  wire [7:0] n2954_o;
  wire [7:0] n2955_o;
  wire [7:0] n2956_o;
  wire [7:0] n2957_o;
  wire [7:0] n2958_o;
  wire [7:0] n2959_o;
  wire [7:0] n2960_o;
  wire [7:0] n2961_o;
  wire [7:0] n2962_o;
  wire [7:0] n2963_o;
  wire [7:0] n2964_o;
  wire [7:0] n2965_o;
  wire [7:0] n2966_o;
  wire [7:0] n2967_o;
  wire [7:0] n2968_o;
  wire [7:0] n2969_o;
  wire [7:0] n2970_o;
  wire [7:0] n2971_o;
  wire [7:0] n2972_o;
  wire [7:0] n2973_o;
  wire [7:0] n2974_o;
  wire [7:0] n2975_o;
  wire [7:0] n2976_o;
  wire [7:0] n2977_o;
  wire [7:0] n2978_o;
  wire [7:0] n2979_o;
  wire [7:0] n2980_o;
  wire [7:0] n2981_o;
  wire [7:0] n2982_o;
  wire [1:0] n2983_o;
  reg [7:0] n2984_o;
  wire [1:0] n2985_o;
  reg [7:0] n2986_o;
  wire [1:0] n2987_o;
  reg [7:0] n2988_o;
  wire [1:0] n2989_o;
  reg [7:0] n2990_o;
  wire [1:0] n2991_o;
  reg [7:0] n2992_o;
  wire [1:0] n2993_o;
  reg [7:0] n2994_o;
  wire [1:0] n2995_o;
  reg [7:0] n2996_o;
  wire [1:0] n2997_o;
  reg [7:0] n2998_o;
  wire [1:0] n2999_o;
  reg [7:0] n3000_o;
  wire [1:0] n3001_o;
  reg [7:0] n3002_o;
  wire n3003_o;
  wire [7:0] n3004_o;
  wire [7:0] n3005_o;
  wire [7:0] n3006_o;
  wire [7:0] n3007_o;
  wire [7:0] n3008_o;
  wire [7:0] n3009_o;
  wire [7:0] n3010_o;
  wire [7:0] n3011_o;
  wire [7:0] n3012_o;
  wire [7:0] n3013_o;
  wire [7:0] n3014_o;
  wire [7:0] n3015_o;
  wire [7:0] n3016_o;
  wire [7:0] n3017_o;
  wire [7:0] n3018_o;
  wire [7:0] n3019_o;
  wire [7:0] n3020_o;
  wire [7:0] n3021_o;
  wire [7:0] n3022_o;
  wire [7:0] n3023_o;
  wire [7:0] n3024_o;
  wire [7:0] n3025_o;
  wire [7:0] n3026_o;
  wire [7:0] n3027_o;
  wire [7:0] n3028_o;
  wire [7:0] n3029_o;
  wire [7:0] n3030_o;
  wire [7:0] n3031_o;
  wire [7:0] n3032_o;
  wire [7:0] n3033_o;
  wire [7:0] n3034_o;
  wire [7:0] n3035_o;
  wire [7:0] n3036_o;
  wire [1:0] n3037_o;
  reg [7:0] n3038_o;
  wire [1:0] n3039_o;
  reg [7:0] n3040_o;
  wire [1:0] n3041_o;
  reg [7:0] n3042_o;
  wire [1:0] n3043_o;
  reg [7:0] n3044_o;
  wire [1:0] n3045_o;
  reg [7:0] n3046_o;
  wire [1:0] n3047_o;
  reg [7:0] n3048_o;
  wire [1:0] n3049_o;
  reg [7:0] n3050_o;
  wire [1:0] n3051_o;
  reg [7:0] n3052_o;
  wire [1:0] n3053_o;
  reg [7:0] n3054_o;
  wire [1:0] n3055_o;
  reg [7:0] n3056_o;
  wire n3057_o;
  wire [7:0] n3058_o;
  assign mmmo = n2782_q; //(module output)
  assign mm_o = n2857_o; //(module output)
  assign mmuo = n2890_o; //(module output)
  assign mmapo = n2893_q; //(module output)
  assign mmbpo = n2896_q; //(module output)
  /* generated.vhdl:3596:12  */
  assign mm = n2781_o; // (signal)
  /* generated.vhdl:3605:19  */
  assign n1719_o = rw == 2'b10;
  /* generated.vhdl:3606:28  */
  assign n1722_o = 5'b11111 - addr;
  /* generated.vhdl:3605:13  */
  assign n1726_o = n1719_o ? n2950_o : 8'b00000000;
  /* generated.vhdl:3609:25  */
  assign n1730_o = 5'b11111 - mmapa;
  /* generated.vhdl:3610:25  */
  assign n1735_o = 5'b11111 - mmbpa;
  /* generated.vhdl:3642:28  */
  assign n1752_o = mmui[0]; // extract
  /* generated.vhdl:3643:38  */
  assign n1753_o = mm_i[255:248]; // extract
  /* generated.vhdl:3646:27  */
  assign n1757_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1758_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1759_o = {1'b0, n1758_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1761_o = n1759_o == 32'b00000000000000000000000000000000;
  /* generated.vhdl:3646:34  */
  assign n1762_o = n1761_o & n1757_o;
  /* generated.vhdl:3646:21  */
  assign n1765_o = n1762_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1782_o = mmui[1]; // extract
  /* generated.vhdl:3643:38  */
  assign n1783_o = mm_i[247:240]; // extract
  /* generated.vhdl:3646:27  */
  assign n1787_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1788_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1789_o = {1'b0, n1788_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1791_o = n1789_o == 32'b00000000000000000000000000000001;
  /* generated.vhdl:3646:34  */
  assign n1792_o = n1791_o & n1787_o;
  /* generated.vhdl:3646:21  */
  assign n1795_o = n1792_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1812_o = mmui[2]; // extract
  /* generated.vhdl:3643:38  */
  assign n1813_o = mm_i[239:232]; // extract
  /* generated.vhdl:3646:27  */
  assign n1817_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1818_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1819_o = {1'b0, n1818_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1821_o = n1819_o == 32'b00000000000000000000000000000010;
  /* generated.vhdl:3646:34  */
  assign n1822_o = n1821_o & n1817_o;
  /* generated.vhdl:3646:21  */
  assign n1825_o = n1822_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1842_o = mmui[3]; // extract
  /* generated.vhdl:3643:38  */
  assign n1843_o = mm_i[231:224]; // extract
  /* generated.vhdl:3646:27  */
  assign n1847_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1848_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1849_o = {1'b0, n1848_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1851_o = n1849_o == 32'b00000000000000000000000000000011;
  /* generated.vhdl:3646:34  */
  assign n1852_o = n1851_o & n1847_o;
  /* generated.vhdl:3646:21  */
  assign n1855_o = n1852_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1872_o = mmui[4]; // extract
  /* generated.vhdl:3643:38  */
  assign n1873_o = mm_i[223:216]; // extract
  /* generated.vhdl:3646:27  */
  assign n1877_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1878_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1879_o = {1'b0, n1878_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1881_o = n1879_o == 32'b00000000000000000000000000000100;
  /* generated.vhdl:3646:34  */
  assign n1882_o = n1881_o & n1877_o;
  /* generated.vhdl:3646:21  */
  assign n1885_o = n1882_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1902_o = mmui[5]; // extract
  /* generated.vhdl:3643:38  */
  assign n1903_o = mm_i[215:208]; // extract
  /* generated.vhdl:3646:27  */
  assign n1907_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1908_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1909_o = {1'b0, n1908_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1911_o = n1909_o == 32'b00000000000000000000000000000101;
  /* generated.vhdl:3646:34  */
  assign n1912_o = n1911_o & n1907_o;
  /* generated.vhdl:3646:21  */
  assign n1915_o = n1912_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1932_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1933_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1934_o = {1'b0, n1933_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1936_o = n1934_o == 32'b00000000000000000000000000000110;
  /* generated.vhdl:3623:34  */
  assign n1937_o = n1936_o & n1932_o;
  /* generated.vhdl:3623:21  */
  assign n1942_o = n1937_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n1961_o = mmui[7]; // extract
  /* generated.vhdl:3643:38  */
  assign n1962_o = mm_i[199:192]; // extract
  /* generated.vhdl:3646:27  */
  assign n1966_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n1967_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1968_o = {1'b0, n1967_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n1970_o = n1968_o == 32'b00000000000000000000000000000111;
  /* generated.vhdl:3646:34  */
  assign n1971_o = n1970_o & n1966_o;
  /* generated.vhdl:3646:21  */
  assign n1974_o = n1971_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n1991_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n1992_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1993_o = {1'b0, n1992_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n1995_o = n1993_o == 32'b00000000000000000000000000001000;
  /* generated.vhdl:3623:34  */
  assign n1996_o = n1995_o & n1991_o;
  /* generated.vhdl:3623:21  */
  assign n2001_o = n1996_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2020_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2021_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2022_o = {1'b0, n2021_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2024_o = n2022_o == 32'b00000000000000000000000000001001;
  /* generated.vhdl:3623:34  */
  assign n2025_o = n2024_o & n2020_o;
  /* generated.vhdl:3623:21  */
  assign n2030_o = n2025_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2049_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2050_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2051_o = {1'b0, n2050_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2053_o = n2051_o == 32'b00000000000000000000000000001010;
  /* generated.vhdl:3623:34  */
  assign n2054_o = n2053_o & n2049_o;
  /* generated.vhdl:3623:21  */
  assign n2059_o = n2054_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2078_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2079_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2080_o = {1'b0, n2079_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2082_o = n2080_o == 32'b00000000000000000000000000001011;
  /* generated.vhdl:3623:34  */
  assign n2083_o = n2082_o & n2078_o;
  /* generated.vhdl:3623:21  */
  assign n2088_o = n2083_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2107_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2108_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2109_o = {1'b0, n2108_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2111_o = n2109_o == 32'b00000000000000000000000000001100;
  /* generated.vhdl:3623:34  */
  assign n2112_o = n2111_o & n2107_o;
  /* generated.vhdl:3623:21  */
  assign n2117_o = n2112_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2136_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2137_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2138_o = {1'b0, n2137_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2140_o = n2138_o == 32'b00000000000000000000000000001101;
  /* generated.vhdl:3623:34  */
  assign n2141_o = n2140_o & n2136_o;
  /* generated.vhdl:3623:21  */
  assign n2146_o = n2141_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2165_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2166_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2167_o = {1'b0, n2166_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2169_o = n2167_o == 32'b00000000000000000000000000001110;
  /* generated.vhdl:3623:34  */
  assign n2170_o = n2169_o & n2165_o;
  /* generated.vhdl:3623:21  */
  assign n2175_o = n2170_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2194_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2195_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2196_o = {1'b0, n2195_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2198_o = n2196_o == 32'b00000000000000000000000000001111;
  /* generated.vhdl:3623:34  */
  assign n2199_o = n2198_o & n2194_o;
  /* generated.vhdl:3623:21  */
  assign n2204_o = n2199_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2223_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2224_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2225_o = {1'b0, n2224_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2227_o = n2225_o == 32'b00000000000000000000000000010000;
  /* generated.vhdl:3623:34  */
  assign n2228_o = n2227_o & n2223_o;
  /* generated.vhdl:3623:21  */
  assign n2233_o = n2228_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2252_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2253_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2254_o = {1'b0, n2253_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2256_o = n2254_o == 32'b00000000000000000000000000010001;
  /* generated.vhdl:3623:34  */
  assign n2257_o = n2256_o & n2252_o;
  /* generated.vhdl:3623:21  */
  assign n2262_o = n2257_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n2281_o = mmui[18]; // extract
  /* generated.vhdl:3643:38  */
  assign n2282_o = mm_i[111:104]; // extract
  /* generated.vhdl:3646:27  */
  assign n2286_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n2287_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2288_o = {1'b0, n2287_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2290_o = n2288_o == 32'b00000000000000000000000000010010;
  /* generated.vhdl:3646:34  */
  assign n2291_o = n2290_o & n2286_o;
  /* generated.vhdl:3646:21  */
  assign n2294_o = n2291_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2311_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2312_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2313_o = {1'b0, n2312_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2315_o = n2313_o == 32'b00000000000000000000000000010011;
  /* generated.vhdl:3623:34  */
  assign n2316_o = n2315_o & n2311_o;
  /* generated.vhdl:3623:21  */
  assign n2321_o = n2316_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2340_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2341_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2342_o = {1'b0, n2341_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2344_o = n2342_o == 32'b00000000000000000000000000010100;
  /* generated.vhdl:3623:34  */
  assign n2345_o = n2344_o & n2340_o;
  /* generated.vhdl:3623:21  */
  assign n2350_o = n2345_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2369_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2370_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2371_o = {1'b0, n2370_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2373_o = n2371_o == 32'b00000000000000000000000000010101;
  /* generated.vhdl:3623:34  */
  assign n2374_o = n2373_o & n2369_o;
  /* generated.vhdl:3623:21  */
  assign n2379_o = n2374_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n2398_o = mmui[22]; // extract
  /* generated.vhdl:3643:38  */
  assign n2399_o = mm_i[79:72]; // extract
  /* generated.vhdl:3646:27  */
  assign n2403_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n2404_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2405_o = {1'b0, n2404_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2407_o = n2405_o == 32'b00000000000000000000000000010110;
  /* generated.vhdl:3646:34  */
  assign n2408_o = n2407_o & n2403_o;
  /* generated.vhdl:3646:21  */
  assign n2411_o = n2408_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2428_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2429_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2430_o = {1'b0, n2429_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2432_o = n2430_o == 32'b00000000000000000000000000010111;
  /* generated.vhdl:3623:34  */
  assign n2433_o = n2432_o & n2428_o;
  /* generated.vhdl:3623:21  */
  assign n2438_o = n2433_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2457_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2458_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2459_o = {1'b0, n2458_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2461_o = n2459_o == 32'b00000000000000000000000000011000;
  /* generated.vhdl:3623:34  */
  assign n2462_o = n2461_o & n2457_o;
  /* generated.vhdl:3623:21  */
  assign n2467_o = n2462_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2486_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2487_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2488_o = {1'b0, n2487_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2490_o = n2488_o == 32'b00000000000000000000000000011001;
  /* generated.vhdl:3623:34  */
  assign n2491_o = n2490_o & n2486_o;
  /* generated.vhdl:3623:21  */
  assign n2496_o = n2491_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2515_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2516_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2517_o = {1'b0, n2516_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2519_o = n2517_o == 32'b00000000000000000000000000011010;
  /* generated.vhdl:3623:34  */
  assign n2520_o = n2519_o & n2515_o;
  /* generated.vhdl:3623:21  */
  assign n2525_o = n2520_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n2544_o = mmui[27]; // extract
  /* generated.vhdl:3643:38  */
  assign n2545_o = mm_i[39:32]; // extract
  /* generated.vhdl:3646:27  */
  assign n2549_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n2550_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2551_o = {1'b0, n2550_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2553_o = n2551_o == 32'b00000000000000000000000000011011;
  /* generated.vhdl:3646:34  */
  assign n2554_o = n2553_o & n2549_o;
  /* generated.vhdl:3646:21  */
  assign n2557_o = n2554_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2574_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2575_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2576_o = {1'b0, n2575_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2578_o = n2576_o == 32'b00000000000000000000000000011100;
  /* generated.vhdl:3623:34  */
  assign n2579_o = n2578_o & n2574_o;
  /* generated.vhdl:3623:21  */
  assign n2584_o = n2579_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2603_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2604_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2605_o = {1'b0, n2604_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2607_o = n2605_o == 32'b00000000000000000000000000011101;
  /* generated.vhdl:3623:34  */
  assign n2608_o = n2607_o & n2603_o;
  /* generated.vhdl:3623:21  */
  assign n2613_o = n2608_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3642:28  */
  assign n2632_o = mmui[30]; // extract
  /* generated.vhdl:3643:38  */
  assign n2633_o = mm_i[15:8]; // extract
  /* generated.vhdl:3646:27  */
  assign n2637_o = rw == 2'b01;
  /* generated.vhdl:3646:38  */
  assign n2638_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2639_o = {1'b0, n2638_o};  //  uext
  /* generated.vhdl:3646:55  */
  assign n2641_o = n2639_o == 32'b00000000000000000000000000011110;
  /* generated.vhdl:3646:34  */
  assign n2642_o = n2641_o & n2637_o;
  /* generated.vhdl:3646:21  */
  assign n2645_o = n2642_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3623:27  */
  assign n2662_o = rw == 2'b01;
  /* generated.vhdl:3623:38  */
  assign n2663_o = {26'b0, addr};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2664_o = {1'b0, n2663_o};  //  uext
  /* generated.vhdl:3623:55  */
  assign n2666_o = n2664_o == 32'b00000000000000000000000000011111;
  /* generated.vhdl:3623:34  */
  assign n2667_o = n2666_o & n2662_o;
  /* generated.vhdl:3623:21  */
  assign n2672_o = n2667_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3622:17  */
  assign n2685_o = mm[7:0]; // extract
  /* generated.vhdl:3622:17  */
  assign n2686_o = n2667_o ? mmmi : n2685_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2687_q <= 8'b00000000;
    else
      n2687_q <= n2686_o;
  /* generated.vhdl:3639:17  */
  assign n2688_o = mm[15:8]; // extract
  /* generated.vhdl:3639:17  */
  assign n2689_o = n2632_o ? n2633_o : n2688_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2690_q <= 8'b00000000;
    else
      n2690_q <= n2689_o;
  /* generated.vhdl:3622:17  */
  assign n2691_o = mm[23:16]; // extract
  /* generated.vhdl:3622:17  */
  assign n2692_o = n2608_o ? mmmi : n2691_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2693_q <= 8'b00000000;
    else
      n2693_q <= n2692_o;
  /* generated.vhdl:3622:17  */
  assign n2694_o = mm[31:24]; // extract
  /* generated.vhdl:3622:17  */
  assign n2695_o = n2579_o ? mmmi : n2694_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2696_q <= 8'b00000000;
    else
      n2696_q <= n2695_o;
  /* generated.vhdl:3639:17  */
  assign n2697_o = mm[39:32]; // extract
  /* generated.vhdl:3639:17  */
  assign n2698_o = n2544_o ? n2545_o : n2697_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2699_q <= 8'b00000000;
    else
      n2699_q <= n2698_o;
  /* generated.vhdl:3622:17  */
  assign n2700_o = mm[47:40]; // extract
  /* generated.vhdl:3622:17  */
  assign n2701_o = n2520_o ? mmmi : n2700_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2702_q <= 8'b00000000;
    else
      n2702_q <= n2701_o;
  /* generated.vhdl:3622:17  */
  assign n2703_o = mm[55:48]; // extract
  /* generated.vhdl:3622:17  */
  assign n2704_o = n2491_o ? mmmi : n2703_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2705_q <= 8'b00000000;
    else
      n2705_q <= n2704_o;
  /* generated.vhdl:3622:17  */
  assign n2706_o = mm[63:56]; // extract
  /* generated.vhdl:3622:17  */
  assign n2707_o = n2462_o ? mmmi : n2706_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2708_q <= 8'b00000000;
    else
      n2708_q <= n2707_o;
  /* generated.vhdl:3622:17  */
  assign n2709_o = mm[71:64]; // extract
  /* generated.vhdl:3622:17  */
  assign n2710_o = n2433_o ? mmmi : n2709_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2711_q <= 8'b00000000;
    else
      n2711_q <= n2710_o;
  /* generated.vhdl:3639:17  */
  assign n2712_o = mm[79:72]; // extract
  /* generated.vhdl:3639:17  */
  assign n2713_o = n2398_o ? n2399_o : n2712_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2714_q <= 8'b00000000;
    else
      n2714_q <= n2713_o;
  /* generated.vhdl:3622:17  */
  assign n2715_o = mm[87:80]; // extract
  /* generated.vhdl:3622:17  */
  assign n2716_o = n2374_o ? mmmi : n2715_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2717_q <= 8'b00000000;
    else
      n2717_q <= n2716_o;
  /* generated.vhdl:3622:17  */
  assign n2718_o = mm[95:88]; // extract
  /* generated.vhdl:3622:17  */
  assign n2719_o = n2345_o ? mmmi : n2718_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2720_q <= 8'b00000000;
    else
      n2720_q <= n2719_o;
  /* generated.vhdl:3622:17  */
  assign n2721_o = mm[103:96]; // extract
  /* generated.vhdl:3622:17  */
  assign n2722_o = n2316_o ? mmmi : n2721_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2723_q <= 8'b00000000;
    else
      n2723_q <= n2722_o;
  /* generated.vhdl:3639:17  */
  assign n2724_o = mm[111:104]; // extract
  /* generated.vhdl:3639:17  */
  assign n2725_o = n2281_o ? n2282_o : n2724_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2726_q <= 8'b00000000;
    else
      n2726_q <= n2725_o;
  /* generated.vhdl:3622:17  */
  assign n2727_o = mm[119:112]; // extract
  /* generated.vhdl:3622:17  */
  assign n2728_o = n2257_o ? mmmi : n2727_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2729_q <= 8'b00000000;
    else
      n2729_q <= n2728_o;
  /* generated.vhdl:3622:17  */
  assign n2730_o = mm[127:120]; // extract
  /* generated.vhdl:3622:17  */
  assign n2731_o = n2228_o ? mmmi : n2730_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2732_q <= 8'b00000000;
    else
      n2732_q <= n2731_o;
  /* generated.vhdl:3622:17  */
  assign n2733_o = mm[135:128]; // extract
  /* generated.vhdl:3622:17  */
  assign n2734_o = n2199_o ? mmmi : n2733_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2735_q <= 8'b00000000;
    else
      n2735_q <= n2734_o;
  /* generated.vhdl:3622:17  */
  assign n2736_o = mm[143:136]; // extract
  /* generated.vhdl:3622:17  */
  assign n2737_o = n2170_o ? mmmi : n2736_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2738_q <= 8'b00000000;
    else
      n2738_q <= n2737_o;
  /* generated.vhdl:3622:17  */
  assign n2739_o = mm[151:144]; // extract
  /* generated.vhdl:3622:17  */
  assign n2740_o = n2141_o ? mmmi : n2739_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2741_q <= 8'b00000000;
    else
      n2741_q <= n2740_o;
  /* generated.vhdl:3622:17  */
  assign n2742_o = mm[159:152]; // extract
  /* generated.vhdl:3622:17  */
  assign n2743_o = n2112_o ? mmmi : n2742_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2744_q <= 8'b00000000;
    else
      n2744_q <= n2743_o;
  /* generated.vhdl:3622:17  */
  assign n2745_o = mm[167:160]; // extract
  /* generated.vhdl:3622:17  */
  assign n2746_o = n2083_o ? mmmi : n2745_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2747_q <= 8'b00000000;
    else
      n2747_q <= n2746_o;
  /* generated.vhdl:3622:17  */
  assign n2748_o = mm[175:168]; // extract
  /* generated.vhdl:3622:17  */
  assign n2749_o = n2054_o ? mmmi : n2748_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2750_q <= 8'b00000000;
    else
      n2750_q <= n2749_o;
  /* generated.vhdl:3622:17  */
  assign n2751_o = mm[183:176]; // extract
  /* generated.vhdl:3622:17  */
  assign n2752_o = n2025_o ? mmmi : n2751_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2753_q <= 8'b00000000;
    else
      n2753_q <= n2752_o;
  /* generated.vhdl:3622:17  */
  assign n2754_o = mm[191:184]; // extract
  /* generated.vhdl:3622:17  */
  assign n2755_o = n1996_o ? mmmi : n2754_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2756_q <= 8'b00000000;
    else
      n2756_q <= n2755_o;
  /* generated.vhdl:3639:17  */
  assign n2757_o = mm[199:192]; // extract
  /* generated.vhdl:3639:17  */
  assign n2758_o = n1961_o ? n1962_o : n2757_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2759_q <= 8'b00000000;
    else
      n2759_q <= n2758_o;
  /* generated.vhdl:3622:17  */
  assign n2760_o = mm[207:200]; // extract
  /* generated.vhdl:3622:17  */
  assign n2761_o = n1937_o ? mmmi : n2760_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2762_q <= 8'b00000000;
    else
      n2762_q <= n2761_o;
  /* generated.vhdl:3639:17  */
  assign n2763_o = mm[215:208]; // extract
  /* generated.vhdl:3639:17  */
  assign n2764_o = n1902_o ? n1903_o : n2763_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2765_q <= 8'b00000000;
    else
      n2765_q <= n2764_o;
  /* generated.vhdl:3639:17  */
  assign n2766_o = mm[223:216]; // extract
  /* generated.vhdl:3639:17  */
  assign n2767_o = n1872_o ? n1873_o : n2766_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2768_q <= 8'b00000000;
    else
      n2768_q <= n2767_o;
  /* generated.vhdl:3639:17  */
  assign n2769_o = mm[231:224]; // extract
  /* generated.vhdl:3639:17  */
  assign n2770_o = n1842_o ? n1843_o : n2769_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2771_q <= 8'b00000000;
    else
      n2771_q <= n2770_o;
  /* generated.vhdl:3639:17  */
  assign n2772_o = mm[239:232]; // extract
  /* generated.vhdl:3639:17  */
  assign n2773_o = n1812_o ? n1813_o : n2772_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2774_q <= 8'b00000000;
    else
      n2774_q <= n2773_o;
  /* generated.vhdl:3639:17  */
  assign n2775_o = mm[247:240]; // extract
  /* generated.vhdl:3639:17  */
  assign n2776_o = n1782_o ? n1783_o : n2775_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2777_q <= 8'b00000000;
    else
      n2777_q <= n2776_o;
  /* generated.vhdl:3639:17  */
  assign n2778_o = mm[255:248]; // extract
  /* generated.vhdl:3639:17  */
  assign n2779_o = n1752_o ? n1753_o : n2778_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2780_q <= 8'b00000000;
    else
      n2780_q <= n2779_o;
  /* generated.vhdl:3635:17  */
  assign n2781_o = {n2780_q, n2777_q, n2774_q, n2771_q, n2768_q, n2765_q, n2762_q, n2759_q, n2756_q, n2753_q, n2750_q, n2747_q, n2744_q, n2741_q, n2738_q, n2735_q, n2732_q, n2729_q, n2726_q, n2723_q, n2720_q, n2717_q, n2714_q, n2711_q, n2708_q, n2705_q, n2702_q, n2699_q, n2696_q, n2693_q, n2690_q, n2687_q};
  /* generated.vhdl:3602:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2782_q <= 8'b00000000;
    else
      n2782_q <= n1726_o;
  /* generated.vhdl:3622:17  */
  assign n2783_o = n2857_o[7:0]; // extract
  /* generated.vhdl:3622:17  */
  assign n2784_o = n2667_o ? mmmi : n2783_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2785_q <= 8'b00000000;
    else
      n2785_q <= n2784_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2786_q <= 8'b00000000;
    else
      n2786_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2787_o = n2857_o[23:16]; // extract
  /* generated.vhdl:3622:17  */
  assign n2788_o = n2608_o ? mmmi : n2787_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2789_q <= 8'b00000000;
    else
      n2789_q <= n2788_o;
  /* generated.vhdl:3622:17  */
  assign n2790_o = n2857_o[31:24]; // extract
  /* generated.vhdl:3622:17  */
  assign n2791_o = n2579_o ? mmmi : n2790_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2792_q <= 8'b00000000;
    else
      n2792_q <= n2791_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2793_q <= 8'b00000000;
    else
      n2793_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2794_o = n2857_o[47:40]; // extract
  /* generated.vhdl:3622:17  */
  assign n2795_o = n2520_o ? mmmi : n2794_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2796_q <= 8'b00000000;
    else
      n2796_q <= n2795_o;
  /* generated.vhdl:3622:17  */
  assign n2797_o = n2857_o[55:48]; // extract
  /* generated.vhdl:3622:17  */
  assign n2798_o = n2491_o ? mmmi : n2797_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2799_q <= 8'b00000000;
    else
      n2799_q <= n2798_o;
  /* generated.vhdl:3622:17  */
  assign n2800_o = n2857_o[63:56]; // extract
  /* generated.vhdl:3622:17  */
  assign n2801_o = n2462_o ? mmmi : n2800_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2802_q <= 8'b00000000;
    else
      n2802_q <= n2801_o;
  /* generated.vhdl:3622:17  */
  assign n2803_o = n2857_o[71:64]; // extract
  /* generated.vhdl:3622:17  */
  assign n2804_o = n2433_o ? mmmi : n2803_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2805_q <= 8'b00000000;
    else
      n2805_q <= n2804_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2806_q <= 8'b00000000;
    else
      n2806_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2807_o = n2857_o[87:80]; // extract
  /* generated.vhdl:3622:17  */
  assign n2808_o = n2374_o ? mmmi : n2807_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2809_q <= 8'b00000000;
    else
      n2809_q <= n2808_o;
  /* generated.vhdl:3622:17  */
  assign n2810_o = n2857_o[95:88]; // extract
  /* generated.vhdl:3622:17  */
  assign n2811_o = n2345_o ? mmmi : n2810_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2812_q <= 8'b00000000;
    else
      n2812_q <= n2811_o;
  /* generated.vhdl:3622:17  */
  assign n2813_o = n2857_o[103:96]; // extract
  /* generated.vhdl:3622:17  */
  assign n2814_o = n2316_o ? mmmi : n2813_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2815_q <= 8'b00000000;
    else
      n2815_q <= n2814_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2816_q <= 8'b00000000;
    else
      n2816_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2817_o = n2857_o[119:112]; // extract
  /* generated.vhdl:3622:17  */
  assign n2818_o = n2257_o ? mmmi : n2817_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2819_q <= 8'b00000000;
    else
      n2819_q <= n2818_o;
  /* generated.vhdl:3622:17  */
  assign n2820_o = n2857_o[127:120]; // extract
  /* generated.vhdl:3622:17  */
  assign n2821_o = n2228_o ? mmmi : n2820_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2822_q <= 8'b00000000;
    else
      n2822_q <= n2821_o;
  /* generated.vhdl:3622:17  */
  assign n2823_o = n2857_o[135:128]; // extract
  /* generated.vhdl:3622:17  */
  assign n2824_o = n2199_o ? mmmi : n2823_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2825_q <= 8'b00000000;
    else
      n2825_q <= n2824_o;
  /* generated.vhdl:3622:17  */
  assign n2826_o = n2857_o[143:136]; // extract
  /* generated.vhdl:3622:17  */
  assign n2827_o = n2170_o ? mmmi : n2826_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2828_q <= 8'b00000000;
    else
      n2828_q <= n2827_o;
  /* generated.vhdl:3622:17  */
  assign n2829_o = n2857_o[151:144]; // extract
  /* generated.vhdl:3622:17  */
  assign n2830_o = n2141_o ? mmmi : n2829_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2831_q <= 8'b00000000;
    else
      n2831_q <= n2830_o;
  /* generated.vhdl:3622:17  */
  assign n2832_o = n2857_o[159:152]; // extract
  /* generated.vhdl:3622:17  */
  assign n2833_o = n2112_o ? mmmi : n2832_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2834_q <= 8'b00000000;
    else
      n2834_q <= n2833_o;
  /* generated.vhdl:3622:17  */
  assign n2835_o = n2857_o[167:160]; // extract
  /* generated.vhdl:3622:17  */
  assign n2836_o = n2083_o ? mmmi : n2835_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2837_q <= 8'b00000000;
    else
      n2837_q <= n2836_o;
  /* generated.vhdl:3622:17  */
  assign n2838_o = n2857_o[175:168]; // extract
  /* generated.vhdl:3622:17  */
  assign n2839_o = n2054_o ? mmmi : n2838_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2840_q <= 8'b00000000;
    else
      n2840_q <= n2839_o;
  /* generated.vhdl:3622:17  */
  assign n2841_o = n2857_o[183:176]; // extract
  /* generated.vhdl:3622:17  */
  assign n2842_o = n2025_o ? mmmi : n2841_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2843_q <= 8'b00000000;
    else
      n2843_q <= n2842_o;
  /* generated.vhdl:3622:17  */
  assign n2844_o = n2857_o[191:184]; // extract
  /* generated.vhdl:3622:17  */
  assign n2845_o = n1996_o ? mmmi : n2844_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2846_q <= 8'b00000000;
    else
      n2846_q <= n2845_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2847_q <= 8'b00000000;
    else
      n2847_q <= 8'b00000000;
  /* generated.vhdl:3622:17  */
  assign n2848_o = n2857_o[207:200]; // extract
  /* generated.vhdl:3622:17  */
  assign n2849_o = n1937_o ? mmmi : n2848_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2850_q <= 8'b00000000;
    else
      n2850_q <= n2849_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2851_q <= 8'b00000000;
    else
      n2851_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2852_q <= 8'b00000000;
    else
      n2852_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2853_q <= 8'b00000000;
    else
      n2853_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2854_q <= 8'b00000000;
    else
      n2854_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2855_q <= 8'b00000000;
    else
      n2855_q <= 8'b00000000;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2856_q <= 8'b00000000;
    else
      n2856_q <= 8'b00000000;
  /* generated.vhdl:3635:17  */
  assign n2857_o = {n2856_q, n2855_q, n2854_q, n2853_q, n2852_q, n2851_q, n2850_q, n2847_q, n2846_q, n2843_q, n2840_q, n2837_q, n2834_q, n2831_q, n2828_q, n2825_q, n2822_q, n2819_q, n2816_q, n2815_q, n2812_q, n2809_q, n2806_q, n2805_q, n2802_q, n2799_q, n2796_q, n2793_q, n2792_q, n2789_q, n2786_q, n2785_q};
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2858_q <= 1'b0;
    else
      n2858_q <= n2672_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2859_q <= 1'b0;
    else
      n2859_q <= n2645_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2860_q <= 1'b0;
    else
      n2860_q <= n2613_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2861_q <= 1'b0;
    else
      n2861_q <= n2584_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2862_q <= 1'b0;
    else
      n2862_q <= n2557_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2863_q <= 1'b0;
    else
      n2863_q <= n2525_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2864_q <= 1'b0;
    else
      n2864_q <= n2496_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2865_q <= 1'b0;
    else
      n2865_q <= n2467_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2866_q <= 1'b0;
    else
      n2866_q <= n2438_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2867_q <= 1'b0;
    else
      n2867_q <= n2411_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2868_q <= 1'b0;
    else
      n2868_q <= n2379_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2869_q <= 1'b0;
    else
      n2869_q <= n2350_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2870_q <= 1'b0;
    else
      n2870_q <= n2321_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2871_q <= 1'b0;
    else
      n2871_q <= n2294_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2872_q <= 1'b0;
    else
      n2872_q <= n2262_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2873_q <= 1'b0;
    else
      n2873_q <= n2233_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2874_q <= 1'b0;
    else
      n2874_q <= n2204_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2875_q <= 1'b0;
    else
      n2875_q <= n2175_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2876_q <= 1'b0;
    else
      n2876_q <= n2146_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2877_q <= 1'b0;
    else
      n2877_q <= n2117_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2878_q <= 1'b0;
    else
      n2878_q <= n2088_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2879_q <= 1'b0;
    else
      n2879_q <= n2059_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2880_q <= 1'b0;
    else
      n2880_q <= n2030_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2881_q <= 1'b0;
    else
      n2881_q <= n2001_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2882_q <= 1'b0;
    else
      n2882_q <= n1974_o;
  /* generated.vhdl:3622:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2883_q <= 1'b0;
    else
      n2883_q <= n1942_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2884_q <= 1'b0;
    else
      n2884_q <= n1915_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2885_q <= 1'b0;
    else
      n2885_q <= n1885_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2886_q <= 1'b0;
    else
      n2886_q <= n1855_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2887_q <= 1'b0;
    else
      n2887_q <= n1825_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2888_q <= 1'b0;
    else
      n2888_q <= n1795_o;
  /* generated.vhdl:3639:17  */
  always @(posedge clk or posedge rst)
    if (rst)
      n2889_q <= 1'b0;
    else
      n2889_q <= n1765_o;
  /* generated.vhdl:3635:17  */
  assign n2890_o = {n2858_q, n2859_q, n2860_q, n2861_q, n2862_q, n2863_q, n2864_q, n2865_q, n2866_q, n2867_q, n2868_q, n2869_q, n2870_q, n2871_q, n2872_q, n2873_q, n2874_q, n2875_q, n2876_q, n2877_q, n2878_q, n2879_q, n2880_q, n2881_q, n2882_q, n2883_q, n2884_q, n2885_q, n2886_q, n2887_q, n2888_q, n2889_q};
  /* generated.vhdl:3598:5  */
  assign n2891_o = ~rst;
  /* generated.vhdl:3602:9  */
  assign n2892_o = n2891_o ? n3004_o : n2893_q;
  /* generated.vhdl:3602:9  */
  always @(posedge clk)
    n2893_q <= n2892_o;
  /* generated.vhdl:3598:5  */
  assign n2894_o = ~rst;
  /* generated.vhdl:3602:9  */
  assign n2895_o = n2894_o ? n3058_o : n2896_q;
  /* generated.vhdl:3602:9  */
  always @(posedge clk)
    n2896_q <= n2895_o;
  /* generated.vhdl:3591:9  */
  assign n2897_o = mm[7:0]; // extract
  /* generated.vhdl:3588:9  */
  assign n2898_o = mm[15:8]; // extract
  /* generated.vhdl:3584:9  */
  assign n2899_o = mm[23:16]; // extract
  /* generated.vhdl:3583:9  */
  assign n2900_o = mm[31:24]; // extract
  /* generated.vhdl:3577:9  */
  assign n2901_o = mm[39:32]; // extract
  assign n2902_o = mm[47:40]; // extract
  /* generated.vhdl:3622:17  */
  assign n2903_o = mm[55:48]; // extract
  assign n2904_o = mm[63:56]; // extract
  assign n2905_o = mm[71:64]; // extract
  /* generated.vhdl:3622:17  */
  assign n2906_o = mm[79:72]; // extract
  assign n2907_o = mm[87:80]; // extract
  assign n2908_o = mm[95:88]; // extract
  assign n2909_o = mm[103:96]; // extract
  /* generated.vhdl:3616:13  */
  assign n2910_o = mm[111:104]; // extract
  assign n2911_o = mm[119:112]; // extract
  /* generated.vhdl:3639:17  */
  assign n2912_o = mm[127:120]; // extract
  assign n2913_o = mm[135:128]; // extract
  assign n2914_o = mm[143:136]; // extract
  assign n2915_o = mm[151:144]; // extract
  assign n2916_o = mm[159:152]; // extract
  /* generated.vhdl:3633:13  */
  assign n2917_o = mm[167:160]; // extract
  assign n2918_o = mm[175:168]; // extract
  /* generated.vhdl:3622:17  */
  assign n2919_o = mm[183:176]; // extract
  assign n2920_o = mm[191:184]; // extract
  assign n2921_o = mm[199:192]; // extract
  /* generated.vhdl:3622:17  */
  assign n2922_o = mm[207:200]; // extract
  assign n2923_o = mm[215:208]; // extract
  assign n2924_o = mm[223:216]; // extract
  assign n2925_o = mm[231:224]; // extract
  /* generated.vhdl:3616:13  */
  assign n2926_o = mm[239:232]; // extract
  assign n2927_o = mm[247:240]; // extract
  /* generated.vhdl:3622:17  */
  assign n2928_o = mm[255:248]; // extract
  /* generated.vhdl:3606:27  */
  assign n2929_o = n1722_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2929_o)
      2'b00: n2930_o = n2897_o;
      2'b01: n2930_o = n2898_o;
      2'b10: n2930_o = n2899_o;
      2'b11: n2930_o = n2900_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2931_o = n1722_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2931_o)
      2'b00: n2932_o = n2901_o;
      2'b01: n2932_o = n2902_o;
      2'b10: n2932_o = n2903_o;
      2'b11: n2932_o = n2904_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2933_o = n1722_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2933_o)
      2'b00: n2934_o = n2905_o;
      2'b01: n2934_o = n2906_o;
      2'b10: n2934_o = n2907_o;
      2'b11: n2934_o = n2908_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2935_o = n1722_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2935_o)
      2'b00: n2936_o = n2909_o;
      2'b01: n2936_o = n2910_o;
      2'b10: n2936_o = n2911_o;
      2'b11: n2936_o = n2912_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2937_o = n1722_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2937_o)
      2'b00: n2938_o = n2913_o;
      2'b01: n2938_o = n2914_o;
      2'b10: n2938_o = n2915_o;
      2'b11: n2938_o = n2916_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2939_o = n1722_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2939_o)
      2'b00: n2940_o = n2917_o;
      2'b01: n2940_o = n2918_o;
      2'b10: n2940_o = n2919_o;
      2'b11: n2940_o = n2920_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2941_o = n1722_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2941_o)
      2'b00: n2942_o = n2921_o;
      2'b01: n2942_o = n2922_o;
      2'b10: n2942_o = n2923_o;
      2'b11: n2942_o = n2924_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2943_o = n1722_o[1:0]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2943_o)
      2'b00: n2944_o = n2925_o;
      2'b01: n2944_o = n2926_o;
      2'b10: n2944_o = n2927_o;
      2'b11: n2944_o = n2928_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2945_o = n1722_o[3:2]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2945_o)
      2'b00: n2946_o = n2930_o;
      2'b01: n2946_o = n2932_o;
      2'b10: n2946_o = n2934_o;
      2'b11: n2946_o = n2936_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2947_o = n1722_o[3:2]; // extract
  /* generated.vhdl:3606:27  */
  always @*
    case (n2947_o)
      2'b00: n2948_o = n2938_o;
      2'b01: n2948_o = n2940_o;
      2'b10: n2948_o = n2942_o;
      2'b11: n2948_o = n2944_o;
    endcase
  /* generated.vhdl:3606:27  */
  assign n2949_o = n1722_o[4]; // extract
  /* generated.vhdl:3606:27  */
  assign n2950_o = n2949_o ? n2948_o : n2946_o;
  /* generated.vhdl:3606:27  */
  assign n2951_o = mm[7:0]; // extract
  /* generated.vhdl:3606:28  */
  assign n2952_o = mm[15:8]; // extract
  /* generated.vhdl:3616:13  */
  assign n2953_o = mm[23:16]; // extract
  assign n2954_o = mm[31:24]; // extract
  /* generated.vhdl:3622:17  */
  assign n2955_o = mm[39:32]; // extract
  assign n2956_o = mm[47:40]; // extract
  assign n2957_o = mm[55:48]; // extract
  /* generated.vhdl:3622:17  */
  assign n2958_o = mm[63:56]; // extract
  assign n2959_o = mm[71:64]; // extract
  assign n2960_o = mm[79:72]; // extract
  assign n2961_o = mm[87:80]; // extract
  /* generated.vhdl:3616:13  */
  assign n2962_o = mm[95:88]; // extract
  assign n2963_o = mm[103:96]; // extract
  /* generated.vhdl:3622:17  */
  assign n2964_o = mm[111:104]; // extract
  assign n2965_o = mm[119:112]; // extract
  assign n2966_o = mm[127:120]; // extract
  /* generated.vhdl:3622:17  */
  assign n2967_o = mm[135:128]; // extract
  assign n2968_o = mm[143:136]; // extract
  assign n2969_o = mm[151:144]; // extract
  assign n2970_o = mm[159:152]; // extract
  /* generated.vhdl:3616:13  */
  assign n2971_o = mm[167:160]; // extract
  assign n2972_o = mm[175:168]; // extract
  /* generated.vhdl:3622:17  */
  assign n2973_o = mm[183:176]; // extract
  assign n2974_o = mm[191:184]; // extract
  assign n2975_o = mm[199:192]; // extract
  /* generated.vhdl:3622:17  */
  assign n2976_o = mm[207:200]; // extract
  assign n2977_o = mm[215:208]; // extract
  assign n2978_o = mm[223:216]; // extract
  assign n2979_o = mm[231:224]; // extract
  /* generated.vhdl:3616:13  */
  assign n2980_o = mm[239:232]; // extract
  assign n2981_o = mm[247:240]; // extract
  /* generated.vhdl:3639:17  */
  assign n2982_o = mm[255:248]; // extract
  /* generated.vhdl:3609:24  */
  assign n2983_o = n1730_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2983_o)
      2'b00: n2984_o = n2951_o;
      2'b01: n2984_o = n2952_o;
      2'b10: n2984_o = n2953_o;
      2'b11: n2984_o = n2954_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2985_o = n1730_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2985_o)
      2'b00: n2986_o = n2955_o;
      2'b01: n2986_o = n2956_o;
      2'b10: n2986_o = n2957_o;
      2'b11: n2986_o = n2958_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2987_o = n1730_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2987_o)
      2'b00: n2988_o = n2959_o;
      2'b01: n2988_o = n2960_o;
      2'b10: n2988_o = n2961_o;
      2'b11: n2988_o = n2962_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2989_o = n1730_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2989_o)
      2'b00: n2990_o = n2963_o;
      2'b01: n2990_o = n2964_o;
      2'b10: n2990_o = n2965_o;
      2'b11: n2990_o = n2966_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2991_o = n1730_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2991_o)
      2'b00: n2992_o = n2967_o;
      2'b01: n2992_o = n2968_o;
      2'b10: n2992_o = n2969_o;
      2'b11: n2992_o = n2970_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2993_o = n1730_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2993_o)
      2'b00: n2994_o = n2971_o;
      2'b01: n2994_o = n2972_o;
      2'b10: n2994_o = n2973_o;
      2'b11: n2994_o = n2974_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2995_o = n1730_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2995_o)
      2'b00: n2996_o = n2975_o;
      2'b01: n2996_o = n2976_o;
      2'b10: n2996_o = n2977_o;
      2'b11: n2996_o = n2978_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2997_o = n1730_o[1:0]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2997_o)
      2'b00: n2998_o = n2979_o;
      2'b01: n2998_o = n2980_o;
      2'b10: n2998_o = n2981_o;
      2'b11: n2998_o = n2982_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n2999_o = n1730_o[3:2]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n2999_o)
      2'b00: n3000_o = n2984_o;
      2'b01: n3000_o = n2986_o;
      2'b10: n3000_o = n2988_o;
      2'b11: n3000_o = n2990_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n3001_o = n1730_o[3:2]; // extract
  /* generated.vhdl:3609:24  */
  always @*
    case (n3001_o)
      2'b00: n3002_o = n2992_o;
      2'b01: n3002_o = n2994_o;
      2'b10: n3002_o = n2996_o;
      2'b11: n3002_o = n2998_o;
    endcase
  /* generated.vhdl:3609:24  */
  assign n3003_o = n1730_o[4]; // extract
  /* generated.vhdl:3609:24  */
  assign n3004_o = n3003_o ? n3002_o : n3000_o;
  /* generated.vhdl:3609:24  */
  assign n3005_o = mm[7:0]; // extract
  /* generated.vhdl:3609:25  */
  assign n3006_o = mm[15:8]; // extract
  /* generated.vhdl:3616:13  */
  assign n3007_o = mm[23:16]; // extract
  assign n3008_o = mm[31:24]; // extract
  /* generated.vhdl:3622:17  */
  assign n3009_o = mm[39:32]; // extract
  assign n3010_o = mm[47:40]; // extract
  assign n3011_o = mm[55:48]; // extract
  /* generated.vhdl:3622:17  */
  assign n3012_o = mm[63:56]; // extract
  assign n3013_o = mm[71:64]; // extract
  assign n3014_o = mm[79:72]; // extract
  assign n3015_o = mm[87:80]; // extract
  /* generated.vhdl:3616:13  */
  assign n3016_o = mm[95:88]; // extract
  assign n3017_o = mm[103:96]; // extract
  /* generated.vhdl:3639:17  */
  assign n3018_o = mm[111:104]; // extract
  assign n3019_o = mm[119:112]; // extract
  assign n3020_o = mm[127:120]; // extract
  assign n3021_o = mm[135:128]; // extract
  assign n3022_o = mm[143:136]; // extract
  /* generated.vhdl:3633:13  */
  assign n3023_o = mm[151:144]; // extract
  assign n3024_o = mm[159:152]; // extract
  /* generated.vhdl:3622:17  */
  assign n3025_o = mm[167:160]; // extract
  assign n3026_o = mm[175:168]; // extract
  assign n3027_o = mm[183:176]; // extract
  /* generated.vhdl:3622:17  */
  assign n3028_o = mm[191:184]; // extract
  assign n3029_o = mm[199:192]; // extract
  assign n3030_o = mm[207:200]; // extract
  assign n3031_o = mm[215:208]; // extract
  /* generated.vhdl:3616:13  */
  assign n3032_o = mm[223:216]; // extract
  assign n3033_o = mm[231:224]; // extract
  /* generated.vhdl:3622:17  */
  assign n3034_o = mm[239:232]; // extract
  assign n3035_o = mm[247:240]; // extract
  assign n3036_o = mm[255:248]; // extract
  /* generated.vhdl:3610:24  */
  assign n3037_o = n1735_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3037_o)
      2'b00: n3038_o = n3005_o;
      2'b01: n3038_o = n3006_o;
      2'b10: n3038_o = n3007_o;
      2'b11: n3038_o = n3008_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3039_o = n1735_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3039_o)
      2'b00: n3040_o = n3009_o;
      2'b01: n3040_o = n3010_o;
      2'b10: n3040_o = n3011_o;
      2'b11: n3040_o = n3012_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3041_o = n1735_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3041_o)
      2'b00: n3042_o = n3013_o;
      2'b01: n3042_o = n3014_o;
      2'b10: n3042_o = n3015_o;
      2'b11: n3042_o = n3016_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3043_o = n1735_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3043_o)
      2'b00: n3044_o = n3017_o;
      2'b01: n3044_o = n3018_o;
      2'b10: n3044_o = n3019_o;
      2'b11: n3044_o = n3020_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3045_o = n1735_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3045_o)
      2'b00: n3046_o = n3021_o;
      2'b01: n3046_o = n3022_o;
      2'b10: n3046_o = n3023_o;
      2'b11: n3046_o = n3024_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3047_o = n1735_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3047_o)
      2'b00: n3048_o = n3025_o;
      2'b01: n3048_o = n3026_o;
      2'b10: n3048_o = n3027_o;
      2'b11: n3048_o = n3028_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3049_o = n1735_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3049_o)
      2'b00: n3050_o = n3029_o;
      2'b01: n3050_o = n3030_o;
      2'b10: n3050_o = n3031_o;
      2'b11: n3050_o = n3032_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3051_o = n1735_o[1:0]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3051_o)
      2'b00: n3052_o = n3033_o;
      2'b01: n3052_o = n3034_o;
      2'b10: n3052_o = n3035_o;
      2'b11: n3052_o = n3036_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3053_o = n1735_o[3:2]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3053_o)
      2'b00: n3054_o = n3038_o;
      2'b01: n3054_o = n3040_o;
      2'b10: n3054_o = n3042_o;
      2'b11: n3054_o = n3044_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3055_o = n1735_o[3:2]; // extract
  /* generated.vhdl:3610:24  */
  always @*
    case (n3055_o)
      2'b00: n3056_o = n3046_o;
      2'b01: n3056_o = n3048_o;
      2'b10: n3056_o = n3050_o;
      2'b11: n3056_o = n3052_o;
    endcase
  /* generated.vhdl:3610:24  */
  assign n3057_o = n1735_o[4]; // extract
  /* generated.vhdl:3610:24  */
  assign n3058_o = n3057_o ? n3056_o : n3054_o;
endmodule

module registerbank
  (input  clk,
   input  rst,
   input  [1:0] phase_o,
   input  [1:0] phase_advp,
   input  phase_adv,
   input  rotate,
   input  [1:0] rw,
   input  [7:0] addr,
   input  [7:0] din,
   input  [7:0] addr_a,
   input  [7:0] addr_b,
   input  [2:0] mmsc,
   input  [7:0] mmsa,
   input  [7:0] mmsi,
   input  [2:0] exc,
   input  [7:0] exa,
   input  [7:0] exi,
   input  [7:0] mmmo,
   input  [7:0] mmapo,
   input  [7:0] mmbpo,
   input  [7:0] ms0o0,
   input  [7:0] ms0o1,
   input  [7:0] ms1o0,
   input  [7:0] ms1o1,
   input  [7:0] ss0o0,
   input  [7:0] ss0o1,
   input  [7:0] ss1o0,
   input  [7:0] ss1o1,
   output [7:0] dout,
   output [7:0] dout_a,
   output [7:0] dout_b,
   output [7:0] mmso,
   output mmsu,
   output [7:0] exo,
   output [1:0] mmmc,
   output [4:0] mmma,
   output [7:0] mmmi,
   output [4:0] mmapa,
   output [4:0] mmbpa,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1);
  wire [4:0] n1281_o;
  wire [2:0] ss;
  wire [2:0] ssn;
  wire phasef;
  wire phasestillf;
  wire m0w;
  wire [7:0] m0a;
  wire [7:0] m0i;
  wire [7:0] m0o;
  wire m1w;
  wire [7:0] m1a;
  wire [7:0] m1i;
  wire [7:0] m1o;
  wire s0w;
  wire [7:0] s0a;
  wire [7:0] s0i;
  wire [7:0] s0o;
  wire s1w;
  wire [7:0] s1a;
  wire [7:0] s1i;
  wire [7:0] s1o;
  wire maw;
  wire [7:0] maa;
  wire [7:0] mai;
  wire [7:0] mao;
  wire mbw;
  wire [7:0] mba;
  wire [7:0] mbi;
  wire [7:0] mbo;
  wire saw;
  wire [7:0] saa;
  wire [7:0] sai;
  wire [7:0] sao;
  wire sbw;
  wire [7:0] sba;
  wire [7:0] sbi;
  wire [2:0] sc;
  wire [2:0] scff;
  wire [7:0] sa;
  wire [7:0] saff;
  wire [7:0] si;
  wire [7:0] siff;
  wire [7:0] so;
  wire [7:0] soff;
  wire [2:0] isc;
  wire [7:0] isa;
  wire [7:0] isi;
  wire [7:0] iso;
  wire rotint;
  wire amms;
  wire bmms;
  wire amma;
  wire bmma;
  wire ammi;
  wire bmmi;
  wire mmasliceff;
  wire fdelay_o;
  wire n1319_o;
  wire [1:0] n1320_o;
  wire n1322_o;
  wire n1323_o;
  wire n1324_o;
  wire [2:0] n1346_o;
  wire n1347_o;
  wire n1372_o;
  wire [1:0] n1374_o;
  wire n1375_o;
  wire [2:0] n1376_o;
  wire n1379_o;
  wire n1381_o;
  wire [1:0] n1383_o;
  wire n1385_o;
  wire n1386_o;
  wire [2:0] n1387_o;
  wire n1390_o;
  wire [1:0] n1392_o;
  wire n1394_o;
  wire [2:0] n1395_o;
  wire [1:0] n1397_o;
  wire n1399_o;
  wire [2:0] n1400_o;
  wire n1403_o;
  wire n1405_o;
  wire n1407_o;
  wire n1409_o;
  wire [7:0] n1410_o;
  reg [2:0] n1416_o;
  wire n1420_o;
  wire n1422_o;
  wire n1424_o;
  wire n1426_o;
  wire n1428_o;
  wire n1430_o;
  wire n1432_o;
  wire [1:0] n1433_o;
  wire n1435_o;
  wire [7:0] n1437_o;
  wire n1439_o;
  wire [7:0] n1440_o;
  reg [7:0] n1442_o;
  reg n1446_o;
  reg [2:0] n1449_o;
  reg [7:0] n1451_o;
  reg [7:0] n1453_o;
  reg [7:0] n1455_o;
  reg [2:0] n1457_o;
  reg [7:0] n1460_o;
  reg [7:0] n1463_o;
  wire [7:0] mergem0_t_o;
  wire mergem0_s0w;
  wire [6:0] mergem0_s0a;
  wire [7:0] mergem0_s0i;
  wire mergem0_s1w;
  wire [6:0] mergem0_s1a;
  wire [7:0] mergem0_s1i;
  wire [7:0] mergem1_t_o;
  wire mergem1_s0w;
  wire [6:0] mergem1_s0a;
  wire [7:0] mergem1_s0i;
  wire mergem1_s1w;
  wire [6:0] mergem1_s1a;
  wire [7:0] mergem1_s1i;
  wire [7:0] merges0_t_o;
  wire merges0_s0w;
  wire [6:0] merges0_s0a;
  wire [7:0] merges0_s0i;
  wire merges0_s1w;
  wire [6:0] merges0_s1a;
  wire [7:0] merges0_s1i;
  wire [7:0] merges1_t_o;
  wire merges1_s0w;
  wire [6:0] merges1_s0a;
  wire [7:0] merges1_s0i;
  wire merges1_s1w;
  wire [6:0] merges1_s1a;
  wire [7:0] merges1_s1i;
  wire [7:0] muxifa_tao;
  wire [7:0] muxifa_tbo;
  wire muxifa_saw;
  wire [7:0] muxifa_saa;
  wire [7:0] muxifa_sai;
  wire muxifa_sbw;
  wire [7:0] muxifa_sba;
  wire [7:0] muxifa_sbi;
  wire [7:0] muxifb_tao;
  wire [7:0] muxifb_tbo;
  wire muxifb_saw;
  wire [7:0] muxifb_saa;
  wire [7:0] muxifb_sai;
  wire muxifb_sbw;
  wire [7:0] muxifb_sba;
  wire [7:0] muxifb_sbi;
  wire muxguard_o;
  wire [1:0] n1513_o;
  wire [2:0] n1514_o;
  wire n1515_o;
  wire [2:0] n1516_o;
  wire n1517_o;
  wire n1518_o;
  wire [4:0] n1519_o;
  wire [7:0] n1520_o;
  wire [4:0] n1522_o;
  wire [7:0] n1524_o;
  wire n1525_o;
  wire [4:0] n1526_o;
  wire [7:0] n1527_o;
  wire [4:0] n1529_o;
  wire [7:0] n1531_o;
  wire n1533_o;
  wire [2:0] n1534_o;
  wire n1535_o;
  wire n1536_o;
  wire [4:0] n1537_o;
  wire n1540_o;
  wire n1541_o;
  wire [7:0] n1543_o;
  wire [1:0] n1545_o;
  wire [4:0] n1547_o;
  wire [7:0] n1549_o;
  wire n1551_o;
  wire [7:0] n1553_o;
  wire [7:0] n1555_o;
  wire n1557_o;
  wire n1558_o;
  wire [1:0] n1560_o;
  wire n1562_o;
  wire n1563_o;
  wire [1:0] n1566_o;
  wire n1568_o;
  wire n1569_o;
  wire n1572_o;
  wire [7:0] n1574_o;
  wire [7:0] n1576_o;
  wire n1578_o;
  wire [7:0] n1580_o;
  wire [7:0] n1582_o;
  wire [7:0] n1583_o;
  wire n1585_o;
  wire [2:0] n1586_o;
  wire n1587_o;
  wire n1588_o;
  wire [1:0] n1589_o;
  wire [4:0] n1590_o;
  wire [1:0] n1592_o;
  wire n1594_o;
  wire n1595_o;
  wire [7:0] n1597_o;
  wire [1:0] n1599_o;
  wire [4:0] n1601_o;
  wire [7:0] n1603_o;
  wire n1605_o;
  wire [7:0] n1607_o;
  wire [7:0] n1609_o;
  wire [1:0] n1611_o;
  wire n1613_o;
  wire n1614_o;
  wire [7:0] n1616_o;
  wire [1:0] n1618_o;
  wire [4:0] n1620_o;
  wire [7:0] n1622_o;
  wire n1624_o;
  wire [7:0] n1626_o;
  wire [7:0] n1628_o;
  wire n1630_o;
  wire [7:0] n1632_o;
  wire [7:0] n1634_o;
  wire [2:0] n1635_o;
  reg [7:0] n1637_o;
  reg [7:0] n1640_o;
  reg [7:0] n1643_o;
  reg [7:0] n1646_o;
  reg [1:0] n1649_o;
  reg [4:0] n1652_o;
  reg [7:0] n1655_o;
  reg [4:0] n1658_o;
  reg [4:0] n1661_o;
  reg n1664_o;
  reg [7:0] n1666_o;
  reg [7:0] n1669_o;
  reg [7:0] n1672_o;
  reg n1675_o;
  reg [7:0] n1678_o;
  reg [7:0] n1681_o;
  reg [7:0] n1684_o;
  reg n1687_o;
  reg n1690_o;
  reg [2:0] n1698_q;
  reg [2:0] n1702_q;
  reg [7:0] n1703_q;
  reg [7:0] n1704_q;
  reg [7:0] n1705_q;
  reg n1706_q;
  reg n1707_q;
  reg n1708_q;
  reg n1709_q;
  reg n1710_q;
  assign dout = n1637_o; //(module output)
  assign dout_a = n1640_o; //(module output)
  assign dout_b = n1643_o; //(module output)
  assign mmso = n1442_o; //(module output)
  assign mmsu = n1446_o; //(module output)
  assign exo = n1646_o; //(module output)
  assign mmmc = n1649_o; //(module output)
  assign mmma = n1652_o; //(module output)
  assign mmmi = n1655_o; //(module output)
  assign mmapa = n1658_o; //(module output)
  assign mmbpa = n1661_o; //(module output)
  assign ms0w0 = mergem0_s0w; //(module output)
  assign ms0a0 = mergem0_s0a; //(module output)
  assign ms0i0 = mergem0_s0i; //(module output)
  assign ms0w1 = mergem1_s0w; //(module output)
  assign ms0a1 = mergem1_s0a; //(module output)
  assign ms0i1 = mergem1_s0i; //(module output)
  assign ms1w0 = mergem0_s1w; //(module output)
  assign ms1a0 = mergem0_s1a; //(module output)
  assign ms1i0 = mergem0_s1i; //(module output)
  assign ms1w1 = mergem1_s1w; //(module output)
  assign ms1a1 = mergem1_s1a; //(module output)
  assign ms1i1 = mergem1_s1i; //(module output)
  assign ss0w0 = merges0_s0w; //(module output)
  assign ss0a0 = merges0_s0a; //(module output)
  assign ss0i0 = merges0_s0i; //(module output)
  assign ss0w1 = merges1_s0w; //(module output)
  assign ss0a1 = merges1_s0a; //(module output)
  assign ss0i1 = merges1_s0i; //(module output)
  assign ss1w0 = merges0_s1w; //(module output)
  assign ss1a0 = merges0_s1a; //(module output)
  assign ss1i0 = merges0_s1i; //(module output)
  assign ss1w1 = merges1_s1w; //(module output)
  assign ss1a1 = merges1_s1a; //(module output)
  assign ss1i1 = merges1_s1i; //(module output)
  assign n1281_o = {phase_adv, phase_advp, phase_o};
  /* generated.vhdl:3136:16  */
  assign ss = n1698_q; // (signal)
  /* generated.vhdl:3136:20  */
  assign ssn = n1416_o; // (signal)
  /* generated.vhdl:3137:16  */
  assign phasef = n1324_o; // (signal)
  /* generated.vhdl:3137:24  */
  assign phasestillf = fdelay_o; // (signal)
  /* generated.vhdl:3140:16  */
  assign m0w = muxifa_saw; // (signal)
  /* generated.vhdl:3141:16  */
  assign m0a = muxifa_saa; // (signal)
  /* generated.vhdl:3142:16  */
  assign m0i = muxifa_sai; // (signal)
  /* generated.vhdl:3143:16  */
  assign m0o = mergem0_t_o; // (signal)
  /* generated.vhdl:3145:16  */
  assign m1w = muxifb_saw; // (signal)
  /* generated.vhdl:3146:16  */
  assign m1a = muxifb_saa; // (signal)
  /* generated.vhdl:3147:16  */
  assign m1i = muxifb_sai; // (signal)
  /* generated.vhdl:3148:16  */
  assign m1o = mergem1_t_o; // (signal)
  /* generated.vhdl:3150:16  */
  assign s0w = muxifa_sbw; // (signal)
  /* generated.vhdl:3151:16  */
  assign s0a = muxifa_sba; // (signal)
  /* generated.vhdl:3152:16  */
  assign s0i = muxifa_sbi; // (signal)
  /* generated.vhdl:3153:16  */
  assign s0o = merges0_t_o; // (signal)
  /* generated.vhdl:3155:16  */
  assign s1w = muxifb_sbw; // (signal)
  /* generated.vhdl:3156:16  */
  assign s1a = muxifb_sba; // (signal)
  /* generated.vhdl:3157:16  */
  assign s1i = muxifb_sbi; // (signal)
  /* generated.vhdl:3158:16  */
  assign s1o = merges1_t_o; // (signal)
  /* generated.vhdl:3161:16  */
  assign maw = n1664_o; // (signal)
  /* generated.vhdl:3162:16  */
  assign maa = n1666_o; // (signal)
  /* generated.vhdl:3163:16  */
  assign mai = n1669_o; // (signal)
  /* generated.vhdl:3164:16  */
  assign mao = muxifa_tao; // (signal)
  /* generated.vhdl:3166:16  */
  assign mbw = 1'b0; // (signal)
  /* generated.vhdl:3167:16  */
  assign mba = n1672_o; // (signal)
  /* generated.vhdl:3168:16  */
  assign mbi = 8'b00000000; // (signal)
  /* generated.vhdl:3169:16  */
  assign mbo = muxifb_tao; // (signal)
  /* generated.vhdl:3171:16  */
  assign saw = n1675_o; // (signal)
  /* generated.vhdl:3172:16  */
  assign saa = n1678_o; // (signal)
  /* generated.vhdl:3173:16  */
  assign sai = n1681_o; // (signal)
  /* generated.vhdl:3174:16  */
  assign sao = muxifa_tbo; // (signal)
  /* generated.vhdl:3176:16  */
  assign sbw = 1'bX; // (signal)
  /* generated.vhdl:3177:16  */
  assign sba = 8'bX; // (signal)
  /* generated.vhdl:3178:16  */
  assign sbi = 8'bX; // (signal)
  /* generated.vhdl:3182:16  */
  assign sc = n1449_o; // (signal)
  /* generated.vhdl:3182:20  */
  assign scff = n1702_q; // (signal)
  /* generated.vhdl:3183:16  */
  assign sa = n1451_o; // (signal)
  /* generated.vhdl:3183:20  */
  assign saff = n1703_q; // (signal)
  /* generated.vhdl:3184:16  */
  assign si = n1453_o; // (signal)
  /* generated.vhdl:3184:20  */
  assign siff = n1704_q; // (signal)
  /* generated.vhdl:3185:16  */
  assign so = n1455_o; // (signal)
  /* generated.vhdl:3185:20  */
  assign soff = n1705_q; // (signal)
  /* generated.vhdl:3187:16  */
  assign isc = n1457_o; // (signal)
  /* generated.vhdl:3188:16  */
  assign isa = n1460_o; // (signal)
  /* generated.vhdl:3189:16  */
  assign isi = n1463_o; // (signal)
  /* generated.vhdl:3190:16  */
  assign iso = n1684_o; // (signal)
  /* generated.vhdl:3193:16  */
  assign rotint = muxguard_o; // (signal)
  /* generated.vhdl:3194:16  */
  assign amms = n1706_q; // (signal)
  /* generated.vhdl:3194:22  */
  assign bmms = n1707_q; // (signal)
  /* generated.vhdl:3195:16  */
  assign amma = n1687_o; // (signal)
  /* generated.vhdl:3195:22  */
  assign bmma = n1690_o; // (signal)
  /* generated.vhdl:3196:16  */
  assign ammi = n1708_q; // (signal)
  /* generated.vhdl:3196:22  */
  assign bmmi = n1709_q; // (signal)
  /* generated.vhdl:3197:16  */
  assign mmasliceff = n1710_q; // (signal)
  /* generated.vhdl:3200:9  */
  n_delay_3 fdelay (
    .clk(clk),
    .rst(rst),
    .i(phasef),
    .o(fdelay_o));
  /* generated.vhdl:3209:37  */
  assign n1319_o = n1281_o[4]; // extract
  /* generated.vhdl:3209:57  */
  assign n1320_o = n1281_o[3:2]; // extract
  /* generated.vhdl:3209:62  */
  assign n1322_o = n1320_o == 2'b01;
  /* generated.vhdl:3209:47  */
  assign n1323_o = n1322_o & n1319_o;
  /* generated.vhdl:3209:26  */
  assign n1324_o = n1323_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3225:63  */
  assign n1346_o = addr[7:5]; // extract
  /* generated.vhdl:3225:55  */
  assign n1347_o = &(n1346_o);
  /* generated.vhdl:3254:17  */
  assign n1372_o = ss == 3'b000;
  /* generated.vhdl:3255:53  */
  assign n1374_o = mmsc[1:0]; // extract
  /* generated.vhdl:3255:45  */
  assign n1375_o = ^(n1374_o);
  /* generated.vhdl:3255:39  */
  assign n1376_o = n1375_o ? 3'b010 : 3'b001;
  /* generated.vhdl:3255:17  */
  assign n1379_o = ss == 3'b001;
  /* generated.vhdl:3256:17  */
  assign n1381_o = ss == 3'b010;
  /* generated.vhdl:3257:50  */
  assign n1383_o = n1281_o[1:0]; // extract
  /* generated.vhdl:3257:52  */
  assign n1385_o = n1383_o == 2'b00;
  /* generated.vhdl:3257:56  */
  assign n1386_o = n1385_o | phasestillf;
  /* generated.vhdl:3257:39  */
  assign n1387_o = n1386_o ? 3'b100 : 3'b011;
  /* generated.vhdl:3257:17  */
  assign n1390_o = ss == 3'b011;
  /* generated.vhdl:3258:48  */
  assign n1392_o = scff[1:0]; // extract
  /* generated.vhdl:3258:61  */
  assign n1394_o = n1392_o == 2'b10;
  /* generated.vhdl:3258:39  */
  assign n1395_o = n1394_o ? 3'b110 : n1400_o;
  /* generated.vhdl:3259:48  */
  assign n1397_o = scff[1:0]; // extract
  /* generated.vhdl:3259:61  */
  assign n1399_o = n1397_o == 2'b01;
  /* generated.vhdl:3259:31  */
  assign n1400_o = n1399_o ? 3'b101 : 3'b000;
  /* generated.vhdl:3258:17  */
  assign n1403_o = ss == 3'b100;
  /* generated.vhdl:3261:17  */
  assign n1405_o = ss == 3'b110;
  /* generated.vhdl:3262:17  */
  assign n1407_o = ss == 3'b101;
  /* generated.vhdl:3263:17  */
  assign n1409_o = ss == 3'b111;
  assign n1410_o = {n1409_o, n1407_o, n1405_o, n1403_o, n1390_o, n1381_o, n1379_o, n1372_o};
  /* generated.vhdl:3253:13  */
  always @*
    case (n1410_o)
      8'b10000000: n1416_o = 3'b000;
      8'b01000000: n1416_o = 3'b111;
      8'b00100000: n1416_o = 3'b111;
      8'b00010000: n1416_o = n1395_o;
      8'b00001000: n1416_o = n1387_o;
      8'b00000100: n1416_o = 3'b011;
      8'b00000010: n1416_o = n1376_o;
      8'b00000001: n1416_o = 3'b001;
      default: n1416_o = ss;
    endcase
  /* generated.vhdl:3283:17  */
  assign n1420_o = ss == 3'b000;
  /* generated.vhdl:3289:17  */
  assign n1422_o = ss == 3'b001;
  /* generated.vhdl:3293:17  */
  assign n1424_o = ss == 3'b010;
  /* generated.vhdl:3294:17  */
  assign n1426_o = ss == 3'b011;
  /* generated.vhdl:3295:17  */
  assign n1428_o = ss == 3'b100;
  /* generated.vhdl:3299:17  */
  assign n1430_o = ss == 3'b101;
  /* generated.vhdl:3303:17  */
  assign n1432_o = ss == 3'b110;
  /* generated.vhdl:3307:43  */
  assign n1433_o = scff[1:0]; // extract
  /* generated.vhdl:3307:56  */
  assign n1435_o = n1433_o == 2'b10;
  /* generated.vhdl:3307:21  */
  assign n1437_o = n1435_o ? soff : 8'b00000000;
  /* generated.vhdl:3305:17  */
  assign n1439_o = ss == 3'b111;
  assign n1440_o = {n1439_o, n1432_o, n1430_o, n1428_o, n1426_o, n1424_o, n1422_o, n1420_o};
  /* generated.vhdl:3282:13  */
  always @*
    case (n1440_o)
      8'b10000000: n1442_o = n1437_o;
      8'b01000000: n1442_o = 8'b00000000;
      8'b00100000: n1442_o = 8'b00000000;
      8'b00010000: n1442_o = 8'b00000000;
      8'b00001000: n1442_o = 8'b00000000;
      8'b00000100: n1442_o = 8'b00000000;
      8'b00000010: n1442_o = 8'b00000000;
      8'b00000001: n1442_o = 8'b00000000;
      default: n1442_o = 8'b00000000;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1440_o)
      8'b10000000: n1446_o = 1'b1;
      8'b01000000: n1446_o = 1'b0;
      8'b00100000: n1446_o = 1'b0;
      8'b00010000: n1446_o = 1'b0;
      8'b00001000: n1446_o = 1'b0;
      8'b00000100: n1446_o = 1'b0;
      8'b00000010: n1446_o = 1'b0;
      8'b00000001: n1446_o = 1'b0;
      default: n1446_o = 1'b0;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1440_o)
      8'b10000000: n1449_o = scff;
      8'b01000000: n1449_o = scff;
      8'b00100000: n1449_o = scff;
      8'b00010000: n1449_o = scff;
      8'b00001000: n1449_o = scff;
      8'b00000100: n1449_o = scff;
      8'b00000010: n1449_o = mmsc;
      8'b00000001: n1449_o = 3'b000;
      default: n1449_o = scff;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1440_o)
      8'b10000000: n1451_o = saff;
      8'b01000000: n1451_o = saff;
      8'b00100000: n1451_o = saff;
      8'b00010000: n1451_o = saff;
      8'b00001000: n1451_o = saff;
      8'b00000100: n1451_o = saff;
      8'b00000010: n1451_o = mmsa;
      8'b00000001: n1451_o = 8'b00000000;
      default: n1451_o = saff;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1440_o)
      8'b10000000: n1453_o = siff;
      8'b01000000: n1453_o = siff;
      8'b00100000: n1453_o = siff;
      8'b00010000: n1453_o = siff;
      8'b00001000: n1453_o = siff;
      8'b00000100: n1453_o = siff;
      8'b00000010: n1453_o = mmsi;
      8'b00000001: n1453_o = 8'b00000000;
      default: n1453_o = siff;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1440_o)
      8'b10000000: n1455_o = soff;
      8'b01000000: n1455_o = iso;
      8'b00100000: n1455_o = soff;
      8'b00010000: n1455_o = soff;
      8'b00001000: n1455_o = soff;
      8'b00000100: n1455_o = soff;
      8'b00000010: n1455_o = soff;
      8'b00000001: n1455_o = 8'b00000000;
      default: n1455_o = soff;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1440_o)
      8'b10000000: n1457_o = 3'b000;
      8'b01000000: n1457_o = 3'b000;
      8'b00100000: n1457_o = sc;
      8'b00010000: n1457_o = sc;
      8'b00001000: n1457_o = 3'b000;
      8'b00000100: n1457_o = 3'b000;
      8'b00000010: n1457_o = 3'b000;
      8'b00000001: n1457_o = 3'b000;
      default: n1457_o = 3'b000;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1440_o)
      8'b10000000: n1460_o = 8'b00000000;
      8'b01000000: n1460_o = 8'b00000000;
      8'b00100000: n1460_o = sa;
      8'b00010000: n1460_o = sa;
      8'b00001000: n1460_o = 8'b00000000;
      8'b00000100: n1460_o = 8'b00000000;
      8'b00000010: n1460_o = 8'b00000000;
      8'b00000001: n1460_o = 8'b00000000;
      default: n1460_o = 8'b00000000;
    endcase
  /* generated.vhdl:3282:13  */
  always @*
    case (n1440_o)
      8'b10000000: n1463_o = 8'b00000000;
      8'b01000000: n1463_o = 8'b00000000;
      8'b00100000: n1463_o = si;
      8'b00010000: n1463_o = si;
      8'b00001000: n1463_o = 8'b00000000;
      8'b00000100: n1463_o = 8'b00000000;
      8'b00000010: n1463_o = 8'b00000000;
      8'b00000001: n1463_o = 8'b00000000;
      default: n1463_o = 8'b00000000;
    endcase
  /* generated.vhdl:3312:9  */
  srammergeif mergem0 (
    .clk(clk),
    .rst(rst),
    .t_w(m0w),
    .t_a(m0a),
    .t_i(m0i),
    .s0o(ms0o0),
    .s1o(ms1o0),
    .t_o(mergem0_t_o),
    .s0w(mergem0_s0w),
    .s0a(mergem0_s0a),
    .s0i(mergem0_s0i),
    .s1w(mergem0_s1w),
    .s1a(mergem0_s1a),
    .s1i(mergem0_s1i));
  /* generated.vhdl:3329:9  */
  srammergeif mergem1 (
    .clk(clk),
    .rst(rst),
    .t_w(m1w),
    .t_a(m1a),
    .t_i(m1i),
    .s0o(ms0o1),
    .s1o(ms1o1),
    .t_o(mergem1_t_o),
    .s0w(mergem1_s0w),
    .s0a(mergem1_s0a),
    .s0i(mergem1_s0i),
    .s1w(mergem1_s1w),
    .s1a(mergem1_s1a),
    .s1i(mergem1_s1i));
  /* generated.vhdl:3346:9  */
  srammergeif merges0 (
    .clk(clk),
    .rst(rst),
    .t_w(s0w),
    .t_a(s0a),
    .t_i(s0i),
    .s0o(ss0o0),
    .s1o(ss1o0),
    .t_o(merges0_t_o),
    .s0w(merges0_s0w),
    .s0a(merges0_s0a),
    .s0i(merges0_s0i),
    .s1w(merges0_s1w),
    .s1a(merges0_s1a),
    .s1i(merges0_s1i));
  /* generated.vhdl:3363:9  */
  srammergeif merges1 (
    .clk(clk),
    .rst(rst),
    .t_w(s1w),
    .t_a(s1a),
    .t_i(s1i),
    .s0o(ss0o1),
    .s1o(ss1o1),
    .t_o(merges1_t_o),
    .s0w(merges1_s0w),
    .s0a(merges1_s0a),
    .s0i(merges1_s0i),
    .s1w(merges1_s1w),
    .s1a(merges1_s1a),
    .s1i(merges1_s1i));
  /* generated.vhdl:3381:9  */
  sramcrossoverif muxifa (
    .sel(rotint),
    .taw(maw),
    .taa(maa),
    .tai(mai),
    .tbw(saw),
    .tba(saa),
    .tbi(sai),
    .sao(m0o),
    .sbo(s0o),
    .tao(muxifa_tao),
    .tbo(muxifa_tbo),
    .saw(muxifa_saw),
    .saa(muxifa_saa),
    .sai(muxifa_sai),
    .sbw(muxifa_sbw),
    .sba(muxifa_sba),
    .sbi(muxifa_sbi));
  /* generated.vhdl:3404:9  */
  sramcrossoverif muxifb (
    .sel(rotint),
    .taw(mbw),
    .taa(mba),
    .tai(mbi),
    .tbw(sbw),
    .tba(sba),
    .tbi(sbi),
    .sao(m1o),
    .sbo(s1o),
    .tao(muxifb_tao),
    .tbo(),
    .saw(muxifb_saw),
    .saa(muxifb_saa),
    .sai(muxifb_sai),
    .sbw(muxifb_sbw),
    .sba(muxifb_sba),
    .sbi(muxifb_sbi));
  /* generated.vhdl:3428:9  */
  phasedupdateguardif muxguard (
    .clk(clk),
    .rst(rst),
    .phase_allow(phasef),
    .trq(rotate),
    .o(muxguard_o));
  /* generated.vhdl:3471:24  */
  assign n1513_o = n1281_o[1:0]; // extract
  /* generated.vhdl:3473:39  */
  assign n1514_o = addr_a[7:5]; // extract
  /* generated.vhdl:3473:29  */
  assign n1515_o = &(n1514_o);
  /* generated.vhdl:3474:39  */
  assign n1516_o = addr_b[7:5]; // extract
  /* generated.vhdl:3474:29  */
  assign n1517_o = &(n1516_o);
  /* generated.vhdl:3476:30  */
  assign n1518_o = amms | ammi;
  /* generated.vhdl:3477:40  */
  assign n1519_o = addr_a[4:0]; // extract
  /* generated.vhdl:3476:21  */
  assign n1520_o = n1518_o ? mmapo : mao;
  /* generated.vhdl:3476:21  */
  assign n1522_o = n1518_o ? n1519_o : 5'b00000;
  /* generated.vhdl:3476:21  */
  assign n1524_o = n1518_o ? 8'b00000000 : addr_a;
  /* generated.vhdl:3486:30  */
  assign n1525_o = bmms | bmmi;
  /* generated.vhdl:3487:40  */
  assign n1526_o = addr_b[4:0]; // extract
  /* generated.vhdl:3486:21  */
  assign n1527_o = n1525_o ? mmbpo : mbo;
  /* generated.vhdl:3486:21  */
  assign n1529_o = n1525_o ? n1526_o : 5'b00000;
  /* generated.vhdl:3486:21  */
  assign n1531_o = n1525_o ? 8'b00000000 : addr_b;
  /* generated.vhdl:3472:17  */
  assign n1533_o = n1513_o == 2'b10;
  /* generated.vhdl:3496:41  */
  assign n1534_o = addr[7:5]; // extract
  /* generated.vhdl:3496:33  */
  assign n1535_o = &(n1534_o);
  /* generated.vhdl:3498:34  */
  assign n1536_o = n1535_o | mmasliceff;
  /* generated.vhdl:3500:37  */
  assign n1537_o = addr[4:0]; // extract
  /* generated.vhdl:3504:44  */
  assign n1540_o = rw == 2'b01;
  /* generated.vhdl:3504:36  */
  assign n1541_o = n1540_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3498:21  */
  assign n1543_o = n1536_o ? mmmo : mao;
  /* generated.vhdl:3498:21  */
  assign n1545_o = n1536_o ? rw : 2'b00;
  /* generated.vhdl:3498:21  */
  assign n1547_o = n1536_o ? n1537_o : 5'b00000;
  /* generated.vhdl:3498:21  */
  assign n1549_o = n1536_o ? din : 8'b00000000;
  /* generated.vhdl:3498:21  */
  assign n1551_o = n1536_o ? 1'b0 : n1541_o;
  /* generated.vhdl:3498:21  */
  assign n1553_o = n1536_o ? 8'b00000000 : addr;
  /* generated.vhdl:3498:21  */
  assign n1555_o = n1536_o ? 8'b00000000 : din;
  /* generated.vhdl:3495:17  */
  assign n1557_o = n1513_o == 2'b11;
  /* generated.vhdl:3510:27  */
  assign n1558_o = isc[2]; // extract
  /* generated.vhdl:3511:44  */
  assign n1560_o = isc[1:0]; // extract
  /* generated.vhdl:3511:57  */
  assign n1562_o = n1560_o == 2'b01;
  /* generated.vhdl:3511:36  */
  assign n1563_o = n1562_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3516:44  */
  assign n1566_o = isc[1:0]; // extract
  /* generated.vhdl:3516:57  */
  assign n1568_o = n1566_o == 2'b01;
  /* generated.vhdl:3516:36  */
  assign n1569_o = n1568_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3510:21  */
  assign n1572_o = n1558_o ? n1563_o : 1'b0;
  /* generated.vhdl:3510:21  */
  assign n1574_o = n1558_o ? isa : 8'b00000000;
  /* generated.vhdl:3510:21  */
  assign n1576_o = n1558_o ? isi : 8'b00000000;
  /* generated.vhdl:3510:21  */
  assign n1578_o = n1558_o ? 1'b0 : n1569_o;
  /* generated.vhdl:3510:21  */
  assign n1580_o = n1558_o ? 8'b00000000 : isa;
  /* generated.vhdl:3510:21  */
  assign n1582_o = n1558_o ? 8'b00000000 : isi;
  /* generated.vhdl:3510:21  */
  assign n1583_o = n1558_o ? mao : sao;
  /* generated.vhdl:3509:17  */
  assign n1585_o = n1513_o == 2'b01;
  /* generated.vhdl:3522:40  */
  assign n1586_o = exa[7:5]; // extract
  /* generated.vhdl:3522:33  */
  assign n1587_o = &(n1586_o);
  /* generated.vhdl:3523:27  */
  assign n1588_o = exc[2]; // extract
  /* generated.vhdl:3525:40  */
  assign n1589_o = exc[1:0]; // extract
  /* generated.vhdl:3526:40  */
  assign n1590_o = exa[4:0]; // extract
  /* generated.vhdl:3530:48  */
  assign n1592_o = exc[1:0]; // extract
  /* generated.vhdl:3530:61  */
  assign n1594_o = n1592_o == 2'b01;
  /* generated.vhdl:3530:40  */
  assign n1595_o = n1594_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3524:25  */
  assign n1597_o = n1587_o ? mmmo : mao;
  /* generated.vhdl:3524:25  */
  assign n1599_o = n1587_o ? n1589_o : 2'b00;
  /* generated.vhdl:3524:25  */
  assign n1601_o = n1587_o ? n1590_o : 5'b00000;
  /* generated.vhdl:3524:25  */
  assign n1603_o = n1587_o ? exi : 8'b00000000;
  /* generated.vhdl:3524:25  */
  assign n1605_o = n1587_o ? 1'b0 : n1595_o;
  /* generated.vhdl:3524:25  */
  assign n1607_o = n1587_o ? 8'b00000000 : exa;
  /* generated.vhdl:3524:25  */
  assign n1609_o = n1587_o ? 8'b00000000 : exi;
  /* generated.vhdl:3536:44  */
  assign n1611_o = exc[1:0]; // extract
  /* generated.vhdl:3536:57  */
  assign n1613_o = n1611_o == 2'b01;
  /* generated.vhdl:3536:36  */
  assign n1614_o = n1613_o ? 1'b1 : 1'b0;
  /* generated.vhdl:3523:21  */
  assign n1616_o = n1588_o ? n1597_o : sao;
  /* generated.vhdl:3523:21  */
  assign n1618_o = n1588_o ? n1599_o : 2'b00;
  /* generated.vhdl:3523:21  */
  assign n1620_o = n1588_o ? n1601_o : 5'b00000;
  /* generated.vhdl:3523:21  */
  assign n1622_o = n1588_o ? n1603_o : 8'b00000000;
  /* generated.vhdl:3523:21  */
  assign n1624_o = n1588_o ? n1605_o : 1'b0;
  /* generated.vhdl:3523:21  */
  assign n1626_o = n1588_o ? n1607_o : 8'b00000000;
  /* generated.vhdl:3523:21  */
  assign n1628_o = n1588_o ? n1609_o : 8'b00000000;
  /* generated.vhdl:3523:21  */
  assign n1630_o = n1588_o ? 1'b0 : n1614_o;
  /* generated.vhdl:3523:21  */
  assign n1632_o = n1588_o ? 8'b00000000 : exa;
  /* generated.vhdl:3523:21  */
  assign n1634_o = n1588_o ? 8'b00000000 : exi;
  assign n1635_o = {n1585_o, n1557_o, n1533_o};
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1637_o = 8'b00000000;
      3'b010: n1637_o = n1543_o;
      3'b001: n1637_o = 8'b00000000;
      default: n1637_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1640_o = 8'b00000000;
      3'b010: n1640_o = 8'b00000000;
      3'b001: n1640_o = n1520_o;
      default: n1640_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1643_o = 8'b00000000;
      3'b010: n1643_o = 8'b00000000;
      3'b001: n1643_o = n1527_o;
      default: n1643_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1646_o = 8'b00000000;
      3'b010: n1646_o = 8'b00000000;
      3'b001: n1646_o = 8'b00000000;
      default: n1646_o = n1616_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1649_o = 2'b00;
      3'b010: n1649_o = n1545_o;
      3'b001: n1649_o = 2'b00;
      default: n1649_o = n1618_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1652_o = 5'b00000;
      3'b010: n1652_o = n1547_o;
      3'b001: n1652_o = 5'b00000;
      default: n1652_o = n1620_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1655_o = 8'b00000000;
      3'b010: n1655_o = n1549_o;
      3'b001: n1655_o = 8'b00000000;
      default: n1655_o = n1622_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1658_o = 5'b00000;
      3'b010: n1658_o = 5'b00000;
      3'b001: n1658_o = n1522_o;
      default: n1658_o = 5'b00000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1661_o = 5'b00000;
      3'b010: n1661_o = 5'b00000;
      3'b001: n1661_o = n1529_o;
      default: n1661_o = 5'b00000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1664_o = n1572_o;
      3'b010: n1664_o = n1551_o;
      3'b001: n1664_o = 1'b0;
      default: n1664_o = n1624_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1666_o = n1574_o;
      3'b010: n1666_o = n1553_o;
      3'b001: n1666_o = n1524_o;
      default: n1666_o = n1626_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1669_o = n1576_o;
      3'b010: n1669_o = n1555_o;
      3'b001: n1669_o = 8'b00000000;
      default: n1669_o = n1628_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1672_o = 8'b00000000;
      3'b010: n1672_o = 8'b00000000;
      3'b001: n1672_o = n1531_o;
      default: n1672_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1675_o = n1578_o;
      3'b010: n1675_o = 1'b0;
      3'b001: n1675_o = 1'b0;
      default: n1675_o = n1630_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1678_o = n1580_o;
      3'b010: n1678_o = 8'b00000000;
      3'b001: n1678_o = 8'b00000000;
      default: n1678_o = n1632_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1681_o = n1582_o;
      3'b010: n1681_o = 8'b00000000;
      3'b001: n1681_o = 8'b00000000;
      default: n1681_o = n1634_o;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1684_o = n1583_o;
      3'b010: n1684_o = 8'b00000000;
      3'b001: n1684_o = 8'b00000000;
      default: n1684_o = 8'b00000000;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1687_o = 1'b0;
      3'b010: n1687_o = 1'b0;
      3'b001: n1687_o = n1515_o;
      default: n1687_o = 1'b0;
    endcase
  /* generated.vhdl:3471:13  */
  always @*
    case (n1635_o)
      3'b100: n1690_o = 1'b0;
      3'b010: n1690_o = 1'b0;
      3'b001: n1690_o = n1517_o;
      default: n1690_o = 1'b0;
    endcase
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1698_q <= 3'b000;
    else
      n1698_q <= ssn;
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1702_q <= 3'b000;
    else
      n1702_q <= sc;
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1703_q <= 8'b00000000;
    else
      n1703_q <= sa;
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1704_q <= 8'b00000000;
    else
      n1704_q <= si;
  /* generated.vhdl:3241:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1705_q <= 8'b00000000;
    else
      n1705_q <= so;
  /* generated.vhdl:3213:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1706_q <= 1'b0;
    else
      n1706_q <= ammi;
  /* generated.vhdl:3219:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1707_q <= 1'b0;
    else
      n1707_q <= bmmi;
  /* generated.vhdl:3213:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1708_q <= 1'b0;
    else
      n1708_q <= amma;
  /* generated.vhdl:3219:13  */
  always @(negedge clk or posedge rst)
    if (rst)
      n1709_q <= 1'b0;
    else
      n1709_q <= bmma;
  /* generated.vhdl:3225:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1710_q <= 1'b0;
    else
      n1710_q <= n1347_o;
endmodule

module fsmphaseif_3_6_5_4
  (input  clk,
   input  rst,
   input  en,
   output [1:0] p_o,
   output [1:0] p_advp,
   output p_adv);
  wire [1:0] n1206_o;
  wire [1:0] n1207_o;
  wire n1208_o;
  wire [2:0] cf;
  wire [2:0] ca;
  wire [2:0] ce;
  wire n1212_o;
  wire n1214_o;
  wire n1216_o;
  wire [2:0] n1218_o;
  wire [4:0] n1221_o;
  wire [2:0] n1223_o;
  wire [2:0] n1225_o;
  wire [2:0] n1227_o;
  wire n1229_o;
  wire [2:0] n1231_o;
  wire [2:0] n1233_o;
  wire [4:0] n1236_o;
  wire [2:0] n1237_o;
  wire [4:0] n1238_o;
  wire n1239_o;
  wire [2:0] n1240_o;
  wire [2:0] n1241_o;
  wire n1243_o;
  wire [2:0] n1245_o;
  wire [2:0] n1247_o;
  wire [4:0] n1250_o;
  wire [2:0] n1251_o;
  wire [4:0] n1252_o;
  wire [2:0] n1253_o;
  wire [2:0] n1254_o;
  wire n1255_o;
  wire [4:0] n1257_o;
  wire [2:0] n1259_o;
  wire [2:0] n1261_o;
  wire [2:0] n1263_o;
  reg [2:0] n1277_q;
  reg [2:0] n1278_q;
  reg [2:0] n1279_q;
  reg [4:0] n1280_q;
  assign p_o = n1206_o; //(module output)
  assign p_advp = n1207_o; //(module output)
  assign p_adv = n1208_o; //(module output)
  assign n1206_o = n1280_q[1:0]; // extract
  /* generated.vhdl:407:17  */
  assign n1207_o = n1280_q[3:2]; // extract
  assign n1208_o = n1280_q[4]; // extract
  /* generated.vhdl:1859:12  */
  assign cf = n1277_q; // (signal)
  /* generated.vhdl:1859:15  */
  assign ca = n1278_q; // (signal)
  /* generated.vhdl:1859:18  */
  assign ce = n1279_q; // (signal)
  /* generated.vhdl:1872:23  */
  assign n1212_o = cf == 3'b110;
  /* generated.vhdl:1874:27  */
  assign n1214_o = ca == 3'b101;
  /* generated.vhdl:1876:31  */
  assign n1216_o = ce == 3'b011;
  /* generated.vhdl:1883:38  */
  assign n1218_o = ce + 3'b001;
  /* generated.vhdl:1876:25  */
  assign n1221_o = n1216_o ? 5'b10111 : 5'b00111;
  /* generated.vhdl:1874:21  */
  assign n1223_o = n1239_o ? 3'b000 : cf;
  /* generated.vhdl:1876:25  */
  assign n1225_o = n1216_o ? 3'b000 : ca;
  /* generated.vhdl:1876:25  */
  assign n1227_o = n1216_o ? 3'b000 : n1218_o;
  /* generated.vhdl:1887:31  */
  assign n1229_o = ca == 3'b100;
  /* generated.vhdl:1888:38  */
  assign n1231_o = ca + 3'b001;
  /* generated.vhdl:1891:38  */
  assign n1233_o = ca + 3'b001;
  /* generated.vhdl:1887:25  */
  assign n1236_o = n1229_o ? 5'b11110 : 5'b01110;
  /* generated.vhdl:1887:25  */
  assign n1237_o = n1229_o ? n1231_o : n1233_o;
  /* generated.vhdl:1874:21  */
  assign n1238_o = n1214_o ? n1221_o : n1236_o;
  /* generated.vhdl:1874:21  */
  assign n1239_o = n1216_o & n1214_o;
  /* generated.vhdl:1874:21  */
  assign n1240_o = n1214_o ? n1225_o : n1237_o;
  /* generated.vhdl:1872:17  */
  assign n1241_o = n1255_o ? n1227_o : ce;
  /* generated.vhdl:1896:27  */
  assign n1243_o = cf == 3'b101;
  /* generated.vhdl:1897:34  */
  assign n1245_o = cf + 3'b001;
  /* generated.vhdl:1900:34  */
  assign n1247_o = cf + 3'b001;
  /* generated.vhdl:1896:21  */
  assign n1250_o = n1243_o ? 5'b11001 : 5'b01001;
  /* generated.vhdl:1896:21  */
  assign n1251_o = n1243_o ? n1245_o : n1247_o;
  /* generated.vhdl:1872:17  */
  assign n1252_o = n1212_o ? n1238_o : n1250_o;
  /* generated.vhdl:1872:17  */
  assign n1253_o = n1212_o ? n1223_o : n1251_o;
  /* generated.vhdl:1872:17  */
  assign n1254_o = n1212_o ? n1240_o : ca;
  /* generated.vhdl:1872:17  */
  assign n1255_o = n1214_o & n1212_o;
  /* generated.vhdl:1871:13  */
  assign n1257_o = en ? n1252_o : 5'b00000;
  /* generated.vhdl:1871:13  */
  assign n1259_o = en ? n1253_o : 3'b000;
  /* generated.vhdl:1871:13  */
  assign n1261_o = en ? n1254_o : 3'b000;
  /* generated.vhdl:1871:13  */
  assign n1263_o = en ? n1241_o : 3'b000;
  /* generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1277_q <= 3'b000;
    else
      n1277_q <= n1259_o;
  /* generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1278_q <= 3'b000;
    else
      n1278_q <= n1261_o;
  /* generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1279_q <= 3'b000;
    else
      n1279_q <= n1263_o;
  /* generated.vhdl:1870:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1280_q <= 5'b00000;
    else
      n1280_q <= n1257_o;
endmodule

module edgendr_618693d4c2afb4e3ef2e619ba31282512d1bc813
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n1202_o;
  reg n1204_q;
  assign o = n1202_o; //(module output)
  /* generated.vhdl:393:16  */
  always @*
    prev = n1204_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:408:28  */
  assign n1202_o = i ^ prev;
  /* generated.vhdl:400:21  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1204_q <= 1'b0;
    else
      n1204_q <= i;
endmodule

module den_ffn_2
  (input  clk,
   input  rst,
   input  en,
   input  [1:0] i,
   output [1:0] o);
  wire [1:0] n1188_o;
  reg [1:0] n1189_q;
  assign o = n1189_q; //(module output)
  /* generated.vhdl:117:13  */
  assign n1188_o = en ? i : n1189_q;
  /* generated.vhdl:117:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1189_q <= 2'b00;
    else
      n1189_q <= n1188_o;
endmodule

module sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e
  (input  clk,
   input  s,
   input  r,
   output o);
  wire n1174_o;
  wire n1176_o;
  reg n1179_q;
  assign o = n1179_q; //(module output)
  /* generated.vhdl:150:21  */
  assign n1174_o = s ? 1'b1 : n1179_q;
  /* generated.vhdl:148:21  */
  assign n1176_o = r ? 1'b0 : n1174_o;
  /* generated.vhdl:147:17  */
  always @(posedge clk)
    n1179_q <= n1176_o;
  initial
    n1179_q = 1'b0;
endmodule

module edgendr_5040372d2656ec5c7d07bb1171905cc70d066a1a
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg prev;
  wire n1164_o;
  wire n1165_o;
  reg n1167_q;
  assign o = n1165_o; //(module output)
  /* generated.vhdl:393:16  */
  always @*
    prev = n1167_q; // (isignal)
  initial
    prev = 1'b0;
  /* generated.vhdl:425:33  */
  assign n1164_o = ~prev;
  /* generated.vhdl:425:28  */
  assign n1165_o = i & n1164_o;
  /* generated.vhdl:417:21  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1167_q <= 1'b0;
    else
      n1167_q <= i;
endmodule

module uartrxif
  (input  clk,
   input  rst,
   input  [23:0] ticks,
   input  rx,
   input  ack,
   output av,
   output [7:0] o);
  wire [3:0] s;
  wire [3:0] sn;
  wire rxs;
  wire rxf;
  wire rx_en;
  wire cdr;
  wire cd;
  wire [2:0] bc;
  wire [2:0] bcff;
  wire [7:0] d;
  wire [7:0] dff;
  wire rx_sync_o;
  wire rxf_edge_o;
  wire rxen_o;
  wire clkif_cx;
  wire clkif_cy;
  wire n1019_o;
  wire [3:0] n1021_o;
  wire n1024_o;
  wire [3:0] n1026_o;
  wire n1029_o;
  wire n1031_o;
  wire [3:0] n1032_o;
  wire n1035_o;
  wire [3:0] n1037_o;
  wire n1040_o;
  wire n1043_o;
  wire [3:0] n1044_o;
  wire n1047_o;
  wire [3:0] n1049_o;
  wire n1052_o;
  wire [3:0] n1054_o;
  wire n1057_o;
  wire [3:0] n1059_o;
  wire n1062_o;
  wire [8:0] n1063_o;
  reg [3:0] n1065_o;
  wire n1069_o;
  wire n1071_o;
  wire n1073_o;
  wire n1075_o;
  wire n1077_o;
  wire [2:0] n1079_o;
  wire n1084_o;
  wire n1086_o;
  wire n1088_o;
  wire n1090_o;
  wire [8:0] n1091_o;
  reg n1095_o;
  reg [7:0] n1099_o;
  reg n1105_o;
  reg [2:0] n1109_o;
  reg [7:0] n1112_o;
  reg [3:0] n1114_q;
  reg [2:0] n1115_q;
  reg [7:0] n1116_q;
  wire n1117_o;
  wire n1118_o;
  wire n1119_o;
  wire n1120_o;
  wire n1121_o;
  wire n1122_o;
  wire n1123_o;
  wire n1124_o;
  wire n1125_o;
  wire n1126_o;
  wire n1127_o;
  wire n1128_o;
  wire n1129_o;
  wire n1130_o;
  wire n1131_o;
  wire n1132_o;
  wire n1133_o;
  wire n1134_o;
  wire n1135_o;
  wire n1136_o;
  wire n1137_o;
  wire n1138_o;
  wire n1139_o;
  wire n1140_o;
  wire n1141_o;
  wire n1142_o;
  wire n1143_o;
  wire n1144_o;
  wire n1145_o;
  wire n1146_o;
  wire n1147_o;
  wire n1148_o;
  wire n1149_o;
  wire n1150_o;
  wire [7:0] n1151_o;
  assign av = n1095_o; //(module output)
  assign o = n1099_o; //(module output)
  /* generated.vhdl:1555:12  */
  assign s = n1114_q; // (signal)
  /* generated.vhdl:1555:15  */
  assign sn = n1065_o; // (signal)
  /* generated.vhdl:1557:12  */
  assign rxs = rx_sync_o; // (signal)
  /* generated.vhdl:1557:17  */
  assign rxf = rxf_edge_o; // (signal)
  /* generated.vhdl:1558:12  */
  assign rx_en = rxen_o; // (signal)
  /* generated.vhdl:1560:12  */
  assign cdr = n1105_o; // (signal)
  /* generated.vhdl:1560:17  */
  assign cd = clkif_cy; // (signal)
  /* generated.vhdl:1562:12  */
  assign bc = n1109_o; // (signal)
  /* generated.vhdl:1562:16  */
  assign bcff = n1115_q; // (signal)
  /* generated.vhdl:1563:12  */
  assign d = n1112_o; // (signal)
  /* generated.vhdl:1563:15  */
  assign dff = n1116_q; // (signal)
  /* generated.vhdl:1566:9  */
  sync2 rx_sync (
    .clk(clk),
    .rst(rst),
    .i(rx),
    .o(rx_sync_o));
  /* generated.vhdl:1573:9  */
  edger_444d4678962b430a220e65fc651441febdde9a5b rxf_edge (
    .clk(clk),
    .rst(rst),
    .i(rxs),
    .o(rxf_edge_o));
  /* generated.vhdl:1583:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e rxen (
    .clk(clk),
    .s(rxf),
    .r(cdr),
    .o(rxen_o));
  /* generated.vhdl:1592:9  */
  uartclkif clkif (
    .clk(clk),
    .rst(rst),
    .en(rx_en),
    .ticks(ticks),
    .cx(),
    .cy(clkif_cy));
  /* generated.vhdl:1622:17  */
  assign n1019_o = s == 4'b0000;
  /* generated.vhdl:1623:39  */
  assign n1021_o = rxf ? 4'b0010 : 4'b0001;
  /* generated.vhdl:1623:17  */
  assign n1024_o = s == 4'b0001;
  /* generated.vhdl:1624:38  */
  assign n1026_o = cd ? 4'b0011 : 4'b0010;
  /* generated.vhdl:1624:17  */
  assign n1029_o = s == 4'b0010;
  /* generated.vhdl:1625:48  */
  assign n1031_o = ~rxs;
  /* generated.vhdl:1625:39  */
  assign n1032_o = n1031_o ? 4'b0100 : 4'b0000;
  /* generated.vhdl:1625:17  */
  assign n1035_o = s == 4'b0011;
  /* generated.vhdl:1626:38  */
  assign n1037_o = cd ? 4'b0101 : 4'b0100;
  /* generated.vhdl:1626:17  */
  assign n1040_o = s == 4'b0100;
  /* generated.vhdl:1627:49  */
  assign n1043_o = bcff == 3'b111;
  /* generated.vhdl:1627:39  */
  assign n1044_o = n1043_o ? 4'b0110 : 4'b0100;
  /* generated.vhdl:1627:17  */
  assign n1047_o = s == 4'b0101;
  /* generated.vhdl:1628:38  */
  assign n1049_o = cd ? 4'b0111 : 4'b0110;
  /* generated.vhdl:1628:17  */
  assign n1052_o = s == 4'b0110;
  /* generated.vhdl:1629:39  */
  assign n1054_o = rxs ? 4'b1000 : 4'b0000;
  /* generated.vhdl:1629:17  */
  assign n1057_o = s == 4'b0111;
  /* generated.vhdl:1630:39  */
  assign n1059_o = ack ? 4'b0000 : 4'b1000;
  /* generated.vhdl:1630:17  */
  assign n1062_o = s == 4'b1000;
  assign n1063_o = {n1062_o, n1057_o, n1052_o, n1047_o, n1040_o, n1035_o, n1029_o, n1024_o, n1019_o};
  /* generated.vhdl:1621:13  */
  always @*
    case (n1063_o)
      9'b100000000: n1065_o = n1059_o;
      9'b010000000: n1065_o = n1054_o;
      9'b001000000: n1065_o = n1049_o;
      9'b000100000: n1065_o = n1044_o;
      9'b000010000: n1065_o = n1037_o;
      9'b000001000: n1065_o = n1032_o;
      9'b000000100: n1065_o = n1026_o;
      9'b000000010: n1065_o = n1021_o;
      9'b000000001: n1065_o = 4'b0001;
      default: n1065_o = s;
    endcase
  /* generated.vhdl:1646:17  */
  assign n1069_o = s == 4'b0000;
  /* generated.vhdl:1650:17  */
  assign n1071_o = s == 4'b0001;
  /* generated.vhdl:1651:17  */
  assign n1073_o = s == 4'b0010;
  /* generated.vhdl:1652:17  */
  assign n1075_o = s == 4'b0011;
  /* generated.vhdl:1653:17  */
  assign n1077_o = s == 4'b0100;
  /* generated.vhdl:1655:32  */
  assign n1079_o = bcff + 3'b001;
  /* generated.vhdl:1654:17  */
  assign n1084_o = s == 4'b0101;
  /* generated.vhdl:1657:17  */
  assign n1086_o = s == 4'b0110;
  /* generated.vhdl:1658:17  */
  assign n1088_o = s == 4'b0111;
  /* generated.vhdl:1660:17  */
  assign n1090_o = s == 4'b1000;
  assign n1091_o = {n1090_o, n1088_o, n1086_o, n1084_o, n1077_o, n1075_o, n1073_o, n1071_o, n1069_o};
  /* generated.vhdl:1645:13  */
  always @*
    case (n1091_o)
      9'b100000000: n1095_o = 1'b1;
      9'b010000000: n1095_o = 1'b0;
      9'b001000000: n1095_o = 1'b0;
      9'b000100000: n1095_o = 1'b0;
      9'b000010000: n1095_o = 1'b0;
      9'b000001000: n1095_o = 1'b0;
      9'b000000100: n1095_o = 1'b0;
      9'b000000010: n1095_o = 1'b0;
      9'b000000001: n1095_o = 1'b0;
      default: n1095_o = 1'bX;
    endcase
  /* generated.vhdl:1645:13  */
  always @*
    case (n1091_o)
      9'b100000000: n1099_o = dff;
      9'b010000000: n1099_o = 8'b00000000;
      9'b001000000: n1099_o = 8'b00000000;
      9'b000100000: n1099_o = 8'b00000000;
      9'b000010000: n1099_o = 8'b00000000;
      9'b000001000: n1099_o = 8'b00000000;
      9'b000000100: n1099_o = 8'b00000000;
      9'b000000010: n1099_o = 8'b00000000;
      9'b000000001: n1099_o = 8'b00000000;
      default: n1099_o = 8'bX;
    endcase
  /* generated.vhdl:1645:13  */
  always @*
    case (n1091_o)
      9'b100000000: n1105_o = 1'b0;
      9'b010000000: n1105_o = 1'b1;
      9'b001000000: n1105_o = 1'b0;
      9'b000100000: n1105_o = 1'b0;
      9'b000010000: n1105_o = 1'b0;
      9'b000001000: n1105_o = 1'b0;
      9'b000000100: n1105_o = 1'b0;
      9'b000000010: n1105_o = 1'b0;
      9'b000000001: n1105_o = 1'b1;
      default: n1105_o = 1'bX;
    endcase
  /* generated.vhdl:1645:13  */
  always @*
    case (n1091_o)
      9'b100000000: n1109_o = bcff;
      9'b010000000: n1109_o = bcff;
      9'b001000000: n1109_o = bcff;
      9'b000100000: n1109_o = n1079_o;
      9'b000010000: n1109_o = bcff;
      9'b000001000: n1109_o = bcff;
      9'b000000100: n1109_o = bcff;
      9'b000000010: n1109_o = bcff;
      9'b000000001: n1109_o = 3'b000;
      default: n1109_o = 3'bX;
    endcase
  /* generated.vhdl:1645:13  */
  always @*
    case (n1091_o)
      9'b100000000: n1112_o = dff;
      9'b010000000: n1112_o = dff;
      9'b001000000: n1112_o = dff;
      9'b000100000: n1112_o = n1151_o;
      9'b000010000: n1112_o = dff;
      9'b000001000: n1112_o = dff;
      9'b000000100: n1112_o = dff;
      9'b000000010: n1112_o = dff;
      9'b000000001: n1112_o = 8'b00000000;
      default: n1112_o = 8'bX;
    endcase
  /* generated.vhdl:1611:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1114_q <= 4'b0000;
    else
      n1114_q <= sn;
  /* generated.vhdl:1611:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1115_q <= 3'b000;
    else
      n1115_q <= bc;
  /* generated.vhdl:1611:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n1116_q <= 8'b00000000;
    else
      n1116_q <= d;
  /* generated.vhdl:1656:21  */
  assign n1117_o = bcff[2]; // extract
  /* generated.vhdl:1656:21  */
  assign n1118_o = ~n1117_o;
  /* generated.vhdl:1656:21  */
  assign n1119_o = bcff[1]; // extract
  /* generated.vhdl:1656:21  */
  assign n1120_o = ~n1119_o;
  /* generated.vhdl:1656:21  */
  assign n1121_o = n1118_o & n1120_o;
  /* generated.vhdl:1656:21  */
  assign n1122_o = n1118_o & n1119_o;
  /* generated.vhdl:1656:21  */
  assign n1123_o = n1117_o & n1120_o;
  /* generated.vhdl:1656:21  */
  assign n1124_o = n1117_o & n1119_o;
  /* generated.vhdl:1656:21  */
  assign n1125_o = bcff[0]; // extract
  /* generated.vhdl:1656:21  */
  assign n1126_o = ~n1125_o;
  /* generated.vhdl:1656:21  */
  assign n1127_o = n1121_o & n1126_o;
  /* generated.vhdl:1656:21  */
  assign n1128_o = n1121_o & n1125_o;
  /* generated.vhdl:1656:21  */
  assign n1129_o = n1122_o & n1126_o;
  /* generated.vhdl:1656:21  */
  assign n1130_o = n1122_o & n1125_o;
  /* generated.vhdl:1656:21  */
  assign n1131_o = n1123_o & n1126_o;
  /* generated.vhdl:1656:21  */
  assign n1132_o = n1123_o & n1125_o;
  /* generated.vhdl:1656:21  */
  assign n1133_o = n1124_o & n1126_o;
  /* generated.vhdl:1656:21  */
  assign n1134_o = n1124_o & n1125_o;
  /* generated.vhdl:1606:13  */
  assign n1135_o = dff[0]; // extract
  /* generated.vhdl:1656:21  */
  assign n1136_o = n1127_o ? rxs : n1135_o;
  assign n1137_o = dff[1]; // extract
  /* generated.vhdl:1656:21  */
  assign n1138_o = n1128_o ? rxs : n1137_o;
  assign n1139_o = dff[2]; // extract
  /* generated.vhdl:1656:21  */
  assign n1140_o = n1129_o ? rxs : n1139_o;
  assign n1141_o = dff[3]; // extract
  /* generated.vhdl:1656:21  */
  assign n1142_o = n1130_o ? rxs : n1141_o;
  assign n1143_o = dff[4]; // extract
  /* generated.vhdl:1656:21  */
  assign n1144_o = n1131_o ? rxs : n1143_o;
  assign n1145_o = dff[5]; // extract
  /* generated.vhdl:1656:21  */
  assign n1146_o = n1132_o ? rxs : n1145_o;
  assign n1147_o = dff[6]; // extract
  /* generated.vhdl:1656:21  */
  assign n1148_o = n1133_o ? rxs : n1147_o;
  assign n1149_o = dff[7]; // extract
  /* generated.vhdl:1656:21  */
  assign n1150_o = n1134_o ? rxs : n1149_o;
  assign n1151_o = {n1150_o, n1148_o, n1146_o, n1144_o, n1142_o, n1140_o, n1138_o, n1136_o};
endmodule

module uarttxif
  (input  clk,
   input  rst,
   input  [23:0] ticks,
   input  en,
   input  [7:0] i,
   output tx,
   output rdy,
   output fin);
  wire [2:0] s;
  wire [2:0] sn;
  wire cx;
  wire txen;
  wire [7:0] idly;
  wire [9:0] id;
  wire [9:0] idff;
  wire [7:0] c;
  wire [7:0] cff;
  wire txn;
  wire txff;
  wire [7:0] ishift_o;
  wire clkif_cx;
  wire clkif_cy;
  wire n895_o;
  wire [2:0] n897_o;
  wire n900_o;
  wire n902_o;
  wire n905_o;
  wire [2:0] n906_o;
  wire n909_o;
  wire [2:0] n911_o;
  wire n914_o;
  wire [2:0] n916_o;
  wire n919_o;
  wire n921_o;
  wire [6:0] n922_o;
  reg [2:0] n926_o;
  wire n930_o;
  wire n932_o;
  wire [8:0] n934_o;
  wire [9:0] n936_o;
  wire n938_o;
  wire [7:0] n940_o;
  wire [3:0] n942_o;
  wire n946_o;
  wire n948_o;
  wire n950_o;
  wire n952_o;
  wire [6:0] n953_o;
  reg n956_o;
  reg n960_o;
  reg n967_o;
  reg [9:0] n969_o;
  reg [7:0] n971_o;
  reg n973_o;
  reg [2:0] n975_q;
  reg [9:0] n976_q;
  reg [7:0] n977_q;
  reg n978_q;
  wire n979_o;
  wire n980_o;
  wire n981_o;
  wire n982_o;
  wire n983_o;
  wire n984_o;
  wire n985_o;
  wire n986_o;
  wire n987_o;
  wire n988_o;
  wire [1:0] n989_o;
  reg n990_o;
  wire [1:0] n991_o;
  reg n992_o;
  wire n993_o;
  wire n994_o;
  wire n995_o;
  wire n996_o;
  wire n997_o;
  wire n998_o;
  assign tx = txff; //(module output)
  assign rdy = n956_o; //(module output)
  assign fin = n960_o; //(module output)
  /* generated.vhdl:1703:12  */
  assign s = n975_q; // (signal)
  /* generated.vhdl:1703:15  */
  assign sn = n926_o; // (signal)
  /* generated.vhdl:1705:12  */
  assign cx = clkif_cx; // (signal)
  /* generated.vhdl:1705:16  */
  assign txen = n967_o; // (signal)
  /* generated.vhdl:1707:12  */
  assign idly = ishift_o; // (signal)
  /* generated.vhdl:1709:12  */
  assign id = n969_o; // (signal)
  /* generated.vhdl:1709:16  */
  assign idff = n976_q; // (signal)
  /* generated.vhdl:1710:12  */
  assign c = n971_o; // (signal)
  /* generated.vhdl:1710:15  */
  assign cff = n977_q; // (signal)
  /* generated.vhdl:1711:12  */
  assign txn = n973_o; // (signal)
  /* generated.vhdl:1711:17  */
  assign txff = n978_q; // (signal)
  /* generated.vhdl:1714:9  */
  n_shift_1_8 ishift (
    .clk(clk),
    .rst(rst),
    .i(i),
    .o(ishift_o));
  /* generated.vhdl:1727:9  */
  uartclkif clkif (
    .clk(clk),
    .rst(rst),
    .en(txen),
    .ticks(ticks),
    .cx(clkif_cx),
    .cy());
  /* generated.vhdl:1756:17  */
  assign n895_o = s == 3'b000;
  /* generated.vhdl:1757:38  */
  assign n897_o = en ? 3'b010 : 3'b001;
  /* generated.vhdl:1757:17  */
  assign n900_o = s == 3'b001;
  /* generated.vhdl:1758:17  */
  assign n902_o = s == 3'b010;
  /* generated.vhdl:1759:48  */
  assign n905_o = cff == 8'b00001001;
  /* generated.vhdl:1759:39  */
  assign n906_o = n905_o ? 3'b101 : 3'b100;
  /* generated.vhdl:1759:17  */
  assign n909_o = s == 3'b011;
  /* generated.vhdl:1760:38  */
  assign n911_o = cx ? 3'b011 : 3'b100;
  /* generated.vhdl:1760:17  */
  assign n914_o = s == 3'b100;
  /* generated.vhdl:1761:38  */
  assign n916_o = cx ? 3'b110 : 3'b101;
  /* generated.vhdl:1761:17  */
  assign n919_o = s == 3'b101;
  /* generated.vhdl:1762:17  */
  assign n921_o = s == 3'b110;
  assign n922_o = {n921_o, n919_o, n914_o, n909_o, n902_o, n900_o, n895_o};
  /* generated.vhdl:1755:13  */
  always @*
    case (n922_o)
      7'b1000000: n926_o = 3'b000;
      7'b0100000: n926_o = n916_o;
      7'b0010000: n926_o = n911_o;
      7'b0001000: n926_o = n906_o;
      7'b0000100: n926_o = 3'b011;
      7'b0000010: n926_o = n897_o;
      7'b0000001: n926_o = 3'b001;
      default: n926_o = s;
    endcase
  /* generated.vhdl:1779:17  */
  assign n930_o = s == 3'b000;
  /* generated.vhdl:1782:17  */
  assign n932_o = s == 3'b001;
  /* generated.vhdl:1785:31  */
  assign n934_o = {1'b1, idly};
  /* generated.vhdl:1785:38  */
  assign n936_o = {n934_o, 1'b0};
  /* generated.vhdl:1784:17  */
  assign n938_o = s == 3'b010;
  /* generated.vhdl:1787:30  */
  assign n940_o = cff + 8'b00000001;
  /* generated.vhdl:1788:33  */
  assign n942_o = cff[3:0];  // trunc
  /* generated.vhdl:1786:17  */
  assign n946_o = s == 3'b011;
  /* generated.vhdl:1789:17  */
  assign n948_o = s == 3'b100;
  /* generated.vhdl:1790:17  */
  assign n950_o = s == 3'b101;
  /* generated.vhdl:1791:17  */
  assign n952_o = s == 3'b110;
  assign n953_o = {n952_o, n950_o, n948_o, n946_o, n938_o, n932_o, n930_o};
  /* generated.vhdl:1778:13  */
  always @*
    case (n953_o)
      7'b1000000: n956_o = 1'b0;
      7'b0100000: n956_o = 1'b0;
      7'b0010000: n956_o = 1'b0;
      7'b0001000: n956_o = 1'b0;
      7'b0000100: n956_o = 1'b0;
      7'b0000010: n956_o = 1'b1;
      7'b0000001: n956_o = 1'b0;
      default: n956_o = 1'b0;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n953_o)
      7'b1000000: n960_o = 1'b1;
      7'b0100000: n960_o = 1'b0;
      7'b0010000: n960_o = 1'b0;
      7'b0001000: n960_o = 1'b0;
      7'b0000100: n960_o = 1'b0;
      7'b0000010: n960_o = 1'b0;
      7'b0000001: n960_o = 1'b0;
      default: n960_o = 1'b0;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n953_o)
      7'b1000000: n967_o = 1'b0;
      7'b0100000: n967_o = 1'b1;
      7'b0010000: n967_o = 1'b1;
      7'b0001000: n967_o = 1'b1;
      7'b0000100: n967_o = 1'b1;
      7'b0000010: n967_o = 1'b0;
      7'b0000001: n967_o = 1'b0;
      default: n967_o = 1'b0;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n953_o)
      7'b1000000: n969_o = idff;
      7'b0100000: n969_o = idff;
      7'b0010000: n969_o = idff;
      7'b0001000: n969_o = idff;
      7'b0000100: n969_o = n936_o;
      7'b0000010: n969_o = idff;
      7'b0000001: n969_o = idff;
      default: n969_o = idff;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n953_o)
      7'b1000000: n971_o = cff;
      7'b0100000: n971_o = cff;
      7'b0010000: n971_o = cff;
      7'b0001000: n971_o = n940_o;
      7'b0000100: n971_o = cff;
      7'b0000010: n971_o = cff;
      7'b0000001: n971_o = 8'b00000000;
      default: n971_o = cff;
    endcase
  /* generated.vhdl:1778:13  */
  always @*
    case (n953_o)
      7'b1000000: n973_o = txff;
      7'b0100000: n973_o = txff;
      7'b0010000: n973_o = txff;
      7'b0001000: n973_o = n998_o;
      7'b0000100: n973_o = txff;
      7'b0000010: n973_o = txff;
      7'b0000001: n973_o = 1'b1;
      default: n973_o = txff;
    endcase
  /* generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n975_q <= 3'b000;
    else
      n975_q <= sn;
  /* generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n976_q <= 10'b0000000000;
    else
      n976_q <= id;
  /* generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n977_q <= 8'b00000000;
    else
      n977_q <= c;
  /* generated.vhdl:1745:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n978_q <= 1'b1;
    else
      n978_q <= txn;
  /* generated.vhdl:1733:23  */
  assign n979_o = idff[0]; // extract
  /* generated.vhdl:1723:24  */
  assign n980_o = idff[1]; // extract
  /* generated.vhdl:1697:9  */
  assign n981_o = idff[2]; // extract
  /* generated.vhdl:1696:9  */
  assign n982_o = idff[3]; // extract
  /* generated.vhdl:1691:9  */
  assign n983_o = idff[4]; // extract
  assign n984_o = idff[5]; // extract
  assign n985_o = idff[6]; // extract
  assign n986_o = idff[7]; // extract
  assign n987_o = idff[8]; // extract
  /* generated.vhdl:1788:33  */
  assign n988_o = idff[9]; // extract
  /* generated.vhdl:1788:32  */
  assign n989_o = n942_o[1:0]; // extract
  /* generated.vhdl:1788:32  */
  always @*
    case (n989_o)
      2'b00: n990_o = n979_o;
      2'b01: n990_o = n980_o;
      2'b10: n990_o = n981_o;
      2'b11: n990_o = n982_o;
    endcase
  /* generated.vhdl:1788:32  */
  assign n991_o = n942_o[1:0]; // extract
  /* generated.vhdl:1788:32  */
  always @*
    case (n991_o)
      2'b00: n992_o = n983_o;
      2'b01: n992_o = n984_o;
      2'b10: n992_o = n985_o;
      2'b11: n992_o = n986_o;
    endcase
  /* generated.vhdl:1738:9  */
  assign n993_o = n942_o[0]; // extract
  /* generated.vhdl:1788:32  */
  assign n994_o = n993_o ? n988_o : n987_o;
  /* generated.vhdl:1740:13  */
  assign n995_o = n942_o[2]; // extract
  /* generated.vhdl:1788:32  */
  assign n996_o = n995_o ? n992_o : n990_o;
  /* generated.vhdl:1740:13  */
  assign n997_o = n942_o[3]; // extract
  /* generated.vhdl:1788:32  */
  assign n998_o = n997_o ? n994_o : n996_o;
endmodule

module gpsmiif
  (input  clk,
   input  rst,
   input  [47:0] gpsmi_mm_i,
   input  [5:0] gpsmi_mm_u,
   input  [5:0] gpsmi_i,
   output [47:0] gpsmi_mm_o,
   output [5:0] gpsmi_mm_n,
   output [5:0] gpsmi_o);
  wire in_gpsmi_n1_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n1_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n1_gpsmi_gpsmi_u;
  localparam n816_o = 1'b0;
  localparam [7:0] n817_o = 8'b00000000;
  wire n820_o;
  wire in_gpsmi_n2_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n2_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n2_gpsmi_gpsmi_u;
  localparam n821_o = 1'b0;
  localparam [7:0] n822_o = 8'b00000000;
  wire n825_o;
  wire in_gpsmi_n3_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n3_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n3_gpsmi_gpsmi_u;
  localparam n826_o = 1'b0;
  localparam [7:0] n827_o = 8'b00000000;
  wire n830_o;
  wire in_gpsmi_n4_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n4_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n4_gpsmi_gpsmi_u;
  localparam n831_o = 1'b0;
  localparam [7:0] n832_o = 8'b00000000;
  wire n835_o;
  wire in_gpsmi_n5_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n5_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n5_gpsmi_gpsmi_u;
  localparam n836_o = 1'b0;
  localparam [7:0] n837_o = 8'b00000000;
  wire n840_o;
  wire in_gpsmi_n6_gpsmi_gpsmi_o;
  wire [7:0] in_gpsmi_n6_gpsmi_gpsmi_mm_o;
  wire in_gpsmi_n6_gpsmi_gpsmi_u;
  localparam n841_o = 1'b0;
  localparam [7:0] n842_o = 8'b00000000;
  wire n845_o;
  wire out_gpsmi_n1_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n1_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n1_gpsmi_gpsmi_u;
  wire n846_o;
  wire [7:0] n847_o;
  localparam n849_o = 1'b0;
  wire out_gpsmi_n2_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n2_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n2_gpsmi_gpsmi_u;
  wire n850_o;
  wire [7:0] n851_o;
  localparam n853_o = 1'b0;
  wire out_gpsmi_n3_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n3_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n3_gpsmi_gpsmi_u;
  wire n854_o;
  wire [7:0] n855_o;
  localparam n857_o = 1'b0;
  wire out_gpsmi_n4_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n4_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n4_gpsmi_gpsmi_u;
  wire n858_o;
  wire [7:0] n859_o;
  localparam n861_o = 1'b0;
  wire out_gpsmi_n5_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n5_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n5_gpsmi_gpsmi_u;
  wire n862_o;
  wire [7:0] n863_o;
  localparam n865_o = 1'b0;
  wire out_gpsmi_n6_gpsmi_gpsmi_o;
  wire [7:0] out_gpsmi_n6_gpsmi_gpsmi_mm_o;
  wire out_gpsmi_n6_gpsmi_gpsmi_u;
  wire n866_o;
  wire [7:0] n867_o;
  localparam n869_o = 1'b0;
  wire [47:0] n870_o;
  wire [5:0] n871_o;
  wire [5:0] n872_o;
  assign gpsmi_mm_o = n870_o; //(module output)
  assign gpsmi_mm_n = n871_o; //(module output)
  assign gpsmi_o = n872_o; //(module output)
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n1_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n816_o),
    .gpsmi_mm_i(n817_o),
    .gpsmi_i(n820_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n1_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n1_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n820_o = gpsmi_i[0]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n2_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n821_o),
    .gpsmi_mm_i(n822_o),
    .gpsmi_i(n825_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n2_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n2_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n825_o = gpsmi_i[1]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n3_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n826_o),
    .gpsmi_mm_i(n827_o),
    .gpsmi_i(n830_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n3_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n3_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n830_o = gpsmi_i[2]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n4_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n831_o),
    .gpsmi_mm_i(n832_o),
    .gpsmi_i(n835_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n4_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n4_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n835_o = gpsmi_i[3]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n5_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n836_o),
    .gpsmi_mm_i(n837_o),
    .gpsmi_i(n840_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n5_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n5_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n840_o = gpsmi_i[4]; // extract
  /* generated.vhdl:3692:9  */
  gpsmiconverter_0 in_gpsmi_n6_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n841_o),
    .gpsmi_mm_i(n842_o),
    .gpsmi_i(n845_o),
    .gpsmi_o(),
    .gpsmi_mm_o(in_gpsmi_n6_gpsmi_gpsmi_mm_o),
    .gpsmi_u(in_gpsmi_n6_gpsmi_gpsmi_u));
  /* generated.vhdl:3704:38  */
  assign n845_o = gpsmi_i[5]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n1_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n846_o),
    .gpsmi_mm_i(n847_o),
    .gpsmi_i(n849_o),
    .gpsmi_o(out_gpsmi_n1_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n846_o = gpsmi_mm_u[0]; // extract
  /* generated.vhdl:3717:41  */
  assign n847_o = gpsmi_mm_i[47:40]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n2_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n850_o),
    .gpsmi_mm_i(n851_o),
    .gpsmi_i(n853_o),
    .gpsmi_o(out_gpsmi_n2_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n850_o = gpsmi_mm_u[1]; // extract
  /* generated.vhdl:3717:41  */
  assign n851_o = gpsmi_mm_i[39:32]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n3_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n854_o),
    .gpsmi_mm_i(n855_o),
    .gpsmi_i(n857_o),
    .gpsmi_o(out_gpsmi_n3_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n854_o = gpsmi_mm_u[2]; // extract
  /* generated.vhdl:3717:41  */
  assign n855_o = gpsmi_mm_i[31:24]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n4_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n858_o),
    .gpsmi_mm_i(n859_o),
    .gpsmi_i(n861_o),
    .gpsmi_o(out_gpsmi_n4_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n858_o = gpsmi_mm_u[3]; // extract
  /* generated.vhdl:3717:41  */
  assign n859_o = gpsmi_mm_i[23:16]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n5_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n862_o),
    .gpsmi_mm_i(n863_o),
    .gpsmi_i(n865_o),
    .gpsmi_o(out_gpsmi_n5_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n862_o = gpsmi_mm_u[4]; // extract
  /* generated.vhdl:3717:41  */
  assign n863_o = gpsmi_mm_i[15:8]; // extract
  /* generated.vhdl:3709:9  */
  gpsmiconverter_1 out_gpsmi_n6_gpsmi (
    .clk(clk),
    .rst(rst),
    .gpsmi_o_en(n866_o),
    .gpsmi_mm_i(n867_o),
    .gpsmi_i(n869_o),
    .gpsmi_o(out_gpsmi_n6_gpsmi_gpsmi_o),
    .gpsmi_mm_o(),
    .gpsmi_u());
  /* generated.vhdl:3716:41  */
  assign n866_o = gpsmi_mm_u[5]; // extract
  /* generated.vhdl:3717:41  */
  assign n867_o = gpsmi_mm_i[7:0]; // extract
  /* generated.vhdl:4979:13  */
  assign n870_o = {in_gpsmi_n1_gpsmi_gpsmi_mm_o, in_gpsmi_n2_gpsmi_gpsmi_mm_o, in_gpsmi_n3_gpsmi_gpsmi_mm_o, in_gpsmi_n4_gpsmi_gpsmi_mm_o, in_gpsmi_n5_gpsmi_gpsmi_mm_o, in_gpsmi_n6_gpsmi_gpsmi_mm_o};
  /* generated.vhdl:4978:13  */
  assign n871_o = {in_gpsmi_n6_gpsmi_gpsmi_u, in_gpsmi_n5_gpsmi_gpsmi_u, in_gpsmi_n4_gpsmi_gpsmi_u, in_gpsmi_n3_gpsmi_gpsmi_u, in_gpsmi_n2_gpsmi_gpsmi_u, in_gpsmi_n1_gpsmi_gpsmi_u};
  /* generated.vhdl:4975:13  */
  assign n872_o = {out_gpsmi_n6_gpsmi_gpsmi_o, out_gpsmi_n5_gpsmi_gpsmi_o, out_gpsmi_n4_gpsmi_gpsmi_o, out_gpsmi_n3_gpsmi_gpsmi_o, out_gpsmi_n2_gpsmi_gpsmi_o, out_gpsmi_n1_gpsmi_gpsmi_o};
endmodule

module mmuartif
  (input  clk,
   input  rst,
   input  rx_av,
   input  [7:0] rx_o,
   input  tx_rdy,
   input  tx_fin,
   input  mmmu,
   input  [7:0] mmmo,
   input  msui,
   input  [23:0] mmmc,
   input  mmuc,
   output rx_ack,
   output [23:0] ux_ticks,
   output tx_en,
   output [7:0] tx_i,
   output [1:0] mmstp,
   output mustp,
   output mmsu,
   output [7:0] mmmi);
  wire txu;
  wire rxu;
  wire txrdyedge_o;
  wire rxavedge_o;
  wire [7:0] n798_o;
  wire [7:0] n799_o;
  wire [15:0] n800_o;
  wire [7:0] n801_o;
  wire [23:0] n802_o;
  wire [1:0] n808_o;
  wire n809_o;
  wire n810_o;
  wire [23:0] n811_o;
  reg [23:0] n812_q;
  assign rx_ack = msui; //(module output)
  assign ux_ticks = n812_q; //(module output)
  assign tx_en = mmmu; //(module output)
  assign tx_i = mmmo; //(module output)
  assign mmstp = n808_o; //(module output)
  assign mustp = n810_o; //(module output)
  assign mmsu = rxu; //(module output)
  assign mmmi = rx_o; //(module output)
  /* generated.vhdl:4409:12  */
  assign txu = rxavedge_o; // (signal)
  /* generated.vhdl:4409:17  */
  assign rxu = txrdyedge_o; // (signal)
  /* generated.vhdl:4411:5  */
  edger_618693d4c2afb4e3ef2e619ba31282512d1bc813 txrdyedge (
    .clk(clk),
    .rst(rst),
    .i(rx_av),
    .o(txrdyedge_o));
  /* generated.vhdl:4422:5  */
  edger_5040372d2656ec5c7d07bb1171905cc70d066a1a rxavedge (
    .clk(clk),
    .rst(rst),
    .i(tx_rdy),
    .o(rxavedge_o));
  /* generated.vhdl:4439:33  */
  assign n798_o = mmmc[23:16]; // extract
  /* generated.vhdl:4439:43  */
  assign n799_o = mmmc[15:8]; // extract
  /* generated.vhdl:4439:37  */
  assign n800_o = {n798_o, n799_o};
  /* generated.vhdl:4439:53  */
  assign n801_o = mmmc[7:0]; // extract
  /* generated.vhdl:4439:47  */
  assign n802_o = {n800_o, n801_o};
  /* generated.vhdl:4447:21  */
  assign n808_o = {tx_rdy, rx_av};
  /* generated.vhdl:4448:18  */
  assign n809_o = txu | tx_fin;
  /* generated.vhdl:4448:28  */
  assign n810_o = n809_o | rxu;
  /* generated.vhdl:4437:9  */
  assign n811_o = mmuc ? n802_o : n812_q;
  /* generated.vhdl:4437:9  */
  always @(posedge clk or posedge rst)
    if (rst)
      n812_q <= 24'b000000000000000011101010;
    else
      n812_q <= n811_o;
endmodule

module toplevel
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] dmi,
   input  [2:0] exc,
   input  [7:0] exa,
   input  [7:0] exi,
   input  [255:0] mmoi,
   input  [31:0] muoi,
   input  [7:0] ms0o0,
   input  [7:0] ms0o1,
   input  [7:0] ms1o0,
   input  [7:0] ms1o1,
   input  [7:0] ss0o0,
   input  [7:0] ss0o1,
   input  [7:0] ss1o0,
   input  [7:0] ss1o1,
   output [1:0] o,
   output [7:0] doe,
   output [7:0] dmo,
   output [7:0] exo,
   output [255:0] mmoo,
   output [31:0] muoo,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1);
  wire [4:0] p;
  wire advf;
  wire adva;
  wire adve;
  wire pf;
  wire pa;
  wire pe;
  wire enre;
  wire enrst;
  wire ena;
  wire enu;
  wire [1:0] rm_cmd;
  wire [7:0] rm_addr;
  wire [7:0] rm_i;
  wire [7:0] rm_o;
  wire [7:0] rp_addr_a;
  wire [7:0] rp_addr_b;
  wire [7:0] rp_dout_a;
  wire [7:0] rp_dout_b;
  wire [1:0] pc_cmd;
  wire [15:0] pc_ovr;
  wire [15:0] pc_out;
  wire [1:0] flag;
  wire arif_en;
  wire arif_rst;
  wire [23:0] arif_ins_o;
  wire exu_en;
  wire [23:0] ins_o;
  wire sif_pre;
  wire [1:0] mmmc;
  wire [4:0] mmma;
  wire [7:0] mmmi;
  wire [7:0] mmmo;
  wire [255:0] mmii;
  wire [255:0] mmio;
  wire [31:0] mmui;
  wire [31:0] mmuo;
  wire [4:0] mmapa;
  wire [7:0] mmapo;
  wire [4:0] mmbpa;
  wire [7:0] mmbpo;
  wire enedge_o;
  wire enff_o;
  wire n601_o;
  wire n602_o;
  wire [1:0] o_dff_o;
  wire enfedge_o;
  wire [1:0] phaseif_p_o;
  wire [1:0] phaseif_p_advp;
  wire phaseif_p_adv;
  wire [4:0] n605_o;
  wire [1:0] n608_o;
  wire n610_o;
  wire n611_o;
  wire [1:0] n614_o;
  wire n616_o;
  wire n617_o;
  wire [1:0] n620_o;
  wire n622_o;
  wire n623_o;
  wire n625_o;
  wire n626_o;
  wire n627_o;
  wire n628_o;
  wire n629_o;
  wire n630_o;
  wire n631_o;
  wire [7:0] regb_dout;
  wire [7:0] regb_dout_a;
  wire [7:0] regb_dout_b;
  wire [7:0] regb_mmso;
  wire regb_mmsu;
  wire [7:0] regb_exo;
  wire [1:0] regb_mmmc;
  wire [4:0] regb_mmma;
  wire [7:0] regb_mmmi;
  wire [4:0] regb_mmapa;
  wire [4:0] regb_mmbpa;
  wire regb_ms0w0;
  wire [6:0] regb_ms0a0;
  wire [7:0] regb_ms0i0;
  wire regb_ms0w1;
  wire [6:0] regb_ms0a1;
  wire [7:0] regb_ms0i1;
  wire regb_ms1w0;
  wire [6:0] regb_ms1a0;
  wire [7:0] regb_ms1i0;
  wire regb_ms1w1;
  wire [6:0] regb_ms1a1;
  wire [7:0] regb_ms1i1;
  wire regb_ss0w0;
  wire [6:0] regb_ss0a0;
  wire [7:0] regb_ss0i0;
  wire regb_ss0w1;
  wire [6:0] regb_ss0a1;
  wire [7:0] regb_ss0i1;
  wire regb_ss1w0;
  wire [6:0] regb_ss1a0;
  wire [7:0] regb_ss1i0;
  wire regb_ss1w1;
  wire [6:0] regb_ss1a1;
  wire [7:0] regb_ss1i1;
  wire [1:0] n632_o;
  wire [1:0] n633_o;
  wire n634_o;
  wire n635_o;
  wire [2:0] n639_o;
  wire [7:0] n640_o;
  wire [7:0] n641_o;
  wire [7:0] mmiob_mmmo;
  wire [255:0] mmiob_mm_o;
  wire [31:0] mmiob_mmuo;
  wire [7:0] mmiob_mmapo;
  wire [7:0] mmiob_mmbpo;
  wire [7:0] n679_o;
  wire n680_o;
  wire [7:0] n681_o;
  wire n682_o;
  wire [7:0] n683_o;
  wire n684_o;
  wire [7:0] n685_o;
  wire n686_o;
  wire [7:0] n687_o;
  wire n688_o;
  wire [7:0] n689_o;
  wire n690_o;
  wire [7:0] n691_o;
  wire n692_o;
  wire [7:0] n693_o;
  wire n694_o;
  wire [7:0] n695_o;
  wire n696_o;
  wire [7:0] n697_o;
  wire n698_o;
  wire [7:0] n699_o;
  wire n700_o;
  wire [7:0] n701_o;
  wire n702_o;
  wire [7:0] n703_o;
  wire n704_o;
  wire [7:0] n705_o;
  wire n706_o;
  wire [7:0] n707_o;
  wire n708_o;
  wire [7:0] n709_o;
  wire n710_o;
  wire [7:0] n711_o;
  wire n712_o;
  wire [7:0] n713_o;
  wire n714_o;
  wire [7:0] n715_o;
  wire n716_o;
  wire [7:0] n717_o;
  wire n718_o;
  wire n719_o;
  wire [7:0] n720_o;
  wire n721_o;
  wire [5:0] n722_o;
  wire n723_o;
  wire n724_o;
  wire boolean_mmm_mmsu;
  wire [7:0] boolean_mmm_mmmq;
  wire n725_o;
  wire [7:0] n727_o;
  wire [7:0] n728_o;
  wire [7:0] n729_o;
  wire [1:0] arif_flag;
  wire [7:0] arif_addr_a;
  wire [7:0] arif_addr_b;
  wire [1:0] arif_ins_o_depth0;
  wire [1:0] arif_ins_o_depth1;
  wire [3:0] arif_ins_o_cmd;
  wire [7:0] arif_ins_o_param0;
  wire [7:0] arif_ins_o_param1;
  wire [1:0] n734_o;
  wire [1:0] n735_o;
  wire [3:0] n736_o;
  wire [7:0] n737_o;
  wire [7:0] n738_o;
  wire [23:0] n739_o;
  wire [7:0] smif_doe;
  wire [7:0] smif_dmo;
  wire [1:0] smif_ins_depth0;
  wire [1:0] smif_ins_depth1;
  wire [3:0] smif_ins_cmd;
  wire [7:0] smif_ins_param0;
  wire [7:0] smif_ins_param1;
  wire [23:0] n743_o;
  wire [15:0] pcif_pc;
  wire [1:0] exu_pc_cmd;
  wire [15:0] exu_pc_ovr;
  wire [1:0] exu_reg_cmd;
  wire [7:0] exu_reg_addr;
  wire [7:0] exu_reg_din;
  wire [1:0] n751_o;
  wire [1:0] n752_o;
  wire [3:0] n753_o;
  wire [7:0] n754_o;
  wire [7:0] n755_o;
  wire n757_o;
  wire n758_o;
  wire n759_o;
  wire n760_o;
  wire [255:0] n767_o;
  wire [31:0] n774_o;
  wire [255:0] n780_o;
  wire [31:0] n785_o;
  assign o = o_dff_o; //(module output)
  assign doe = smif_doe; //(module output)
  assign dmo = smif_dmo; //(module output)
  assign exo = regb_exo; //(module output)
  assign mmoo = n780_o; //(module output)
  assign muoo = n785_o; //(module output)
  assign ms0w0 = regb_ms0w0; //(module output)
  assign ms0a0 = regb_ms0a0; //(module output)
  assign ms0i0 = regb_ms0i0; //(module output)
  assign ms0w1 = regb_ms0w1; //(module output)
  assign ms0a1 = regb_ms0a1; //(module output)
  assign ms0i1 = regb_ms0i1; //(module output)
  assign ms1w0 = regb_ms1w0; //(module output)
  assign ms1a0 = regb_ms1a0; //(module output)
  assign ms1i0 = regb_ms1i0; //(module output)
  assign ms1w1 = regb_ms1w1; //(module output)
  assign ms1a1 = regb_ms1a1; //(module output)
  assign ms1i1 = regb_ms1i1; //(module output)
  assign ss0w0 = regb_ss0w0; //(module output)
  assign ss0a0 = regb_ss0a0; //(module output)
  assign ss0i0 = regb_ss0i0; //(module output)
  assign ss0w1 = regb_ss0w1; //(module output)
  assign ss0a1 = regb_ss0a1; //(module output)
  assign ss0i1 = regb_ss0i1; //(module output)
  assign ss1w0 = regb_ss1w0; //(module output)
  assign ss1a0 = regb_ss1a0; //(module output)
  assign ss1i0 = regb_ss1i0; //(module output)
  assign ss1w1 = regb_ss1w1; //(module output)
  assign ss1a1 = regb_ss1a1; //(module output)
  assign ss1i1 = regb_ss1i1; //(module output)
  /* generated.vhdl:5042:16  */
  assign p = n605_o; // (signal)
  /* generated.vhdl:5044:16  */
  assign advf = n627_o; // (signal)
  /* generated.vhdl:5044:22  */
  assign adva = n629_o; // (signal)
  /* generated.vhdl:5044:28  */
  assign adve = n631_o; // (signal)
  /* generated.vhdl:5045:16  */
  assign pf = n611_o; // (signal)
  /* generated.vhdl:5045:20  */
  assign pa = n617_o; // (signal)
  /* generated.vhdl:5045:24  */
  assign pe = n623_o; // (signal)
  /* generated.vhdl:5047:16  */
  assign enre = enedge_o; // (signal)
  /* generated.vhdl:5047:22  */
  assign enrst = n602_o; // (signal)
  /* generated.vhdl:5047:29  */
  assign ena = enff_o; // (signal)
  /* generated.vhdl:5047:34  */
  assign enu = enfedge_o; // (signal)
  /* generated.vhdl:5049:16  */
  assign rm_cmd = exu_reg_cmd; // (signal)
  /* generated.vhdl:5050:16  */
  assign rm_addr = exu_reg_addr; // (signal)
  /* generated.vhdl:5051:16  */
  assign rm_i = exu_reg_din; // (signal)
  /* generated.vhdl:5052:16  */
  assign rm_o = regb_dout; // (signal)
  /* generated.vhdl:5054:16  */
  assign rp_addr_a = arif_addr_a; // (signal)
  /* generated.vhdl:5055:16  */
  assign rp_addr_b = arif_addr_b; // (signal)
  /* generated.vhdl:5056:16  */
  assign rp_dout_a = regb_dout_a; // (signal)
  /* generated.vhdl:5057:16  */
  assign rp_dout_b = regb_dout_b; // (signal)
  /* generated.vhdl:5060:16  */
  assign pc_cmd = exu_pc_cmd; // (signal)
  /* generated.vhdl:5061:16  */
  assign pc_ovr = exu_pc_ovr; // (signal)
  /* generated.vhdl:5062:16  */
  assign pc_out = pcif_pc; // (signal)
  /* generated.vhdl:5065:16  */
  assign flag = arif_flag; // (signal)
  /* generated.vhdl:5066:16  */
  assign arif_en = n757_o; // (signal)
  /* generated.vhdl:5067:16  */
  assign arif_rst = n758_o; // (signal)
  /* generated.vhdl:5068:16  */
  assign arif_ins_o = n739_o; // (signal)
  /* generated.vhdl:5071:16  */
  assign exu_en = pe; // (signal)
  /* generated.vhdl:5074:16  */
  assign ins_o = n743_o; // (signal)
  /* generated.vhdl:5075:16  */
  assign sif_pre = n760_o; // (signal)
  /* generated.vhdl:5078:16  */
  assign mmmc = regb_mmmc; // (signal)
  /* generated.vhdl:5079:16  */
  assign mmma = regb_mmma; // (signal)
  /* generated.vhdl:5080:16  */
  assign mmmi = regb_mmmi; // (signal)
  /* generated.vhdl:5081:16  */
  assign mmmo = mmiob_mmmo; // (signal)
  /* generated.vhdl:5083:16  */
  assign mmii = n767_o; // (signal)
  /* generated.vhdl:5084:16  */
  assign mmio = mmiob_mm_o; // (signal)
  /* generated.vhdl:5085:16  */
  assign mmui = n774_o; // (signal)
  /* generated.vhdl:5086:16  */
  assign mmuo = mmiob_mmuo; // (signal)
  /* generated.vhdl:5089:16  */
  assign mmapa = regb_mmapa; // (signal)
  /* generated.vhdl:5090:16  */
  assign mmapo = mmiob_mmapo; // (signal)
  /* generated.vhdl:5092:16  */
  assign mmbpa = regb_mmbpa; // (signal)
  /* generated.vhdl:5093:16  */
  assign mmbpo = mmiob_mmbpo; // (signal)
  /* generated.vhdl:5097:9  */
  edgendr_5040372d2656ec5c7d07bb1171905cc70d066a1a enedge (
    .clk(clk),
    .rst(rst),
    .i(en),
    .o(enedge_o));
  /* generated.vhdl:5108:9  */
  sr_ff_6f5d5ee242a663bca2429f86eeeb139a34f1bc2e enff (
    .clk(clk),
    .s(enre),
    .r(enrst),
    .o(enff_o));
  /* generated.vhdl:5114:22  */
  assign n601_o = |(flag);
  /* generated.vhdl:5114:31  */
  assign n602_o = n601_o | rst;
  /* generated.vhdl:5116:9  */
  den_ffn_2 o_dff (
    .clk(clk),
    .rst(rst),
    .en(ena),
    .i(flag),
    .o(o_dff_o));
  /* generated.vhdl:5127:9  */
  edgendr_618693d4c2afb4e3ef2e619ba31282512d1bc813 enfedge (
    .clk(clk),
    .rst(rst),
    .i(ena),
    .o(enfedge_o));
  /* generated.vhdl:5139:9  */
  fsmphaseif_3_6_5_4 phaseif (
    .clk(clk),
    .rst(rst),
    .en(ena),
    .p_o(phaseif_p_o),
    .p_advp(phaseif_p_advp),
    .p_adv(phaseif_p_adv));
  assign n605_o = {phaseif_p_adv, phaseif_p_advp, phaseif_p_o};
  /* generated.vhdl:5152:26  */
  assign n608_o = p[1:0]; // extract
  /* generated.vhdl:5152:28  */
  assign n610_o = n608_o == 2'b01;
  /* generated.vhdl:5152:19  */
  assign n611_o = n610_o ? 1'b1 : 1'b0;
  /* generated.vhdl:5153:26  */
  assign n614_o = p[1:0]; // extract
  /* generated.vhdl:5153:28  */
  assign n616_o = n614_o == 2'b10;
  /* generated.vhdl:5153:19  */
  assign n617_o = n616_o ? 1'b1 : 1'b0;
  /* generated.vhdl:5154:26  */
  assign n620_o = p[1:0]; // extract
  /* generated.vhdl:5154:28  */
  assign n622_o = n620_o == 2'b11;
  /* generated.vhdl:5154:19  */
  assign n623_o = n622_o ? 1'b1 : 1'b0;
  /* generated.vhdl:5156:20  */
  assign n625_o = p[4]; // extract
  /* generated.vhdl:5156:24  */
  assign n626_o = n625_o & pe;
  /* generated.vhdl:5156:32  */
  assign n627_o = n626_o | enre;
  /* generated.vhdl:5157:19  */
  assign n628_o = p[4]; // extract
  /* generated.vhdl:5157:23  */
  assign n629_o = n628_o & pf;
  /* generated.vhdl:5158:19  */
  assign n630_o = p[4]; // extract
  /* generated.vhdl:5158:23  */
  assign n631_o = n630_o & pa;
  /* generated.vhdl:5162:9  */
  registerbank regb (
    .clk(clk),
    .rst(rst),
    .phase_o(n632_o),
    .phase_advp(n633_o),
    .phase_adv(n634_o),
    .rotate(n635_o),
    .rw(rm_cmd),
    .addr(rm_addr),
    .din(rm_i),
    .addr_a(rp_addr_a),
    .addr_b(rp_addr_b),
    .mmsc(n639_o),
    .mmsa(n640_o),
    .mmsi(n641_o),
    .exc(exc),
    .exa(exa),
    .exi(exi),
    .mmmo(mmmo),
    .mmapo(mmapo),
    .mmbpo(mmbpo),
    .ms0o0(ms0o0),
    .ms0o1(ms0o1),
    .ms1o0(ms1o0),
    .ms1o1(ms1o1),
    .ss0o0(ss0o0),
    .ss0o1(ss0o1),
    .ss1o0(ss1o0),
    .ss1o1(ss1o1),
    .dout(regb_dout),
    .dout_a(regb_dout_a),
    .dout_b(regb_dout_b),
    .mmso(regb_mmso),
    .mmsu(regb_mmsu),
    .exo(regb_exo),
    .mmmc(regb_mmmc),
    .mmma(regb_mmma),
    .mmmi(regb_mmmi),
    .mmapa(regb_mmapa),
    .mmbpa(regb_mmbpa),
    .ms0w0(regb_ms0w0),
    .ms0a0(regb_ms0a0),
    .ms0i0(regb_ms0i0),
    .ms0w1(regb_ms0w1),
    .ms0a1(regb_ms0a1),
    .ms0i1(regb_ms0i1),
    .ms1w0(regb_ms1w0),
    .ms1a0(regb_ms1a0),
    .ms1i0(regb_ms1i0),
    .ms1w1(regb_ms1w1),
    .ms1a1(regb_ms1a1),
    .ms1i1(regb_ms1i1),
    .ss0w0(regb_ss0w0),
    .ss0a0(regb_ss0a0),
    .ss0i0(regb_ss0i0),
    .ss0w1(regb_ss0w1),
    .ss0a1(regb_ss0a1),
    .ss0i1(regb_ss0i1),
    .ss1w0(regb_ss1w0),
    .ss1a0(regb_ss1a0),
    .ss1i0(regb_ss1i0),
    .ss1w1(regb_ss1w1),
    .ss1a1(regb_ss1a1),
    .ss1i1(regb_ss1i1));
  assign n632_o = p[1:0]; // extract
  assign n633_o = p[3:2]; // extract
  assign n634_o = p[4]; // extract
  /* generated.vhdl:5167:31  */
  assign n635_o = mmuo[31]; // extract
  /* generated.vhdl:5176:41  */
  assign n639_o = mmio[98:96]; // extract
  /* generated.vhdl:5177:40  */
  assign n640_o = mmio[95:88]; // extract
  /* generated.vhdl:5178:31  */
  assign n641_o = mmio[87:80]; // extract
  /* generated.vhdl:5228:13  */
  mmiobankif_cc92828180ac9519547c9760317e014c3142fa1f mmiob (
    .clk(clk),
    .rst(rst),
    .rw(mmmc),
    .addr(mmma),
    .mmmi(mmmi),
    .mm_i(mmii),
    .mmui(mmui),
    .mmapa(mmapa),
    .mmbpa(mmbpa),
    .mmmo(mmiob_mmmo),
    .mm_o(mmiob_mm_o),
    .mmuo(mmiob_mmuo),
    .mmapo(mmiob_mmapo),
    .mmbpo(mmiob_mmbpo));
  /* generated.vhdl:5250:49  */
  assign n679_o = mmoi[255:248]; // extract
  /* generated.vhdl:5251:49  */
  assign n680_o = muoi[0]; // extract
  /* generated.vhdl:5250:49  */
  assign n681_o = mmoi[247:240]; // extract
  /* generated.vhdl:5251:49  */
  assign n682_o = muoi[1]; // extract
  /* generated.vhdl:5250:49  */
  assign n683_o = mmoi[239:232]; // extract
  /* generated.vhdl:5251:49  */
  assign n684_o = muoi[2]; // extract
  /* generated.vhdl:5250:49  */
  assign n685_o = mmoi[231:224]; // extract
  /* generated.vhdl:5251:49  */
  assign n686_o = muoi[3]; // extract
  /* generated.vhdl:5250:49  */
  assign n687_o = mmoi[223:216]; // extract
  /* generated.vhdl:5251:49  */
  assign n688_o = muoi[4]; // extract
  /* generated.vhdl:5250:49  */
  assign n689_o = mmoi[215:208]; // extract
  /* generated.vhdl:5251:49  */
  assign n690_o = muoi[5]; // extract
  /* generated.vhdl:5255:49  */
  assign n691_o = mmio[191:184]; // extract
  /* generated.vhdl:5256:49  */
  assign n692_o = mmuo[8]; // extract
  /* generated.vhdl:5255:49  */
  assign n693_o = mmio[183:176]; // extract
  /* generated.vhdl:5256:49  */
  assign n694_o = mmuo[9]; // extract
  /* generated.vhdl:5255:49  */
  assign n695_o = mmio[175:168]; // extract
  /* generated.vhdl:5256:49  */
  assign n696_o = mmuo[10]; // extract
  /* generated.vhdl:5255:49  */
  assign n697_o = mmio[167:160]; // extract
  /* generated.vhdl:5256:49  */
  assign n698_o = mmuo[11]; // extract
  /* generated.vhdl:5255:49  */
  assign n699_o = mmio[159:152]; // extract
  /* generated.vhdl:5256:49  */
  assign n700_o = mmuo[12]; // extract
  /* generated.vhdl:5255:49  */
  assign n701_o = mmio[151:144]; // extract
  /* generated.vhdl:5256:49  */
  assign n702_o = mmuo[13]; // extract
  /* generated.vhdl:5260:39  */
  assign n703_o = mmio[127:120]; // extract
  /* generated.vhdl:5261:39  */
  assign n704_o = mmuo[16]; // extract
  /* generated.vhdl:5262:39  */
  assign n705_o = mmio[119:112]; // extract
  /* generated.vhdl:5263:39  */
  assign n706_o = mmuo[17]; // extract
  /* generated.vhdl:5265:39  */
  assign n707_o = mmoi[111:104]; // extract
  /* generated.vhdl:5266:39  */
  assign n708_o = muoi[18]; // extract
  /* generated.vhdl:5270:46  */
  assign n709_o = mmio[143:136]; // extract
  /* generated.vhdl:5271:46  */
  assign n710_o = mmuo[14]; // extract
  /* generated.vhdl:5270:46  */
  assign n711_o = mmio[135:128]; // extract
  /* generated.vhdl:5271:46  */
  assign n712_o = mmuo[15]; // extract
  /* generated.vhdl:5270:46  */
  assign n713_o = mmio[71:64]; // extract
  /* generated.vhdl:5271:46  */
  assign n714_o = mmuo[23]; // extract
  /* generated.vhdl:5274:39  */
  assign n715_o = mmio[207:200]; // extract
  /* generated.vhdl:5275:39  */
  assign n716_o = mmuo[6]; // extract
  /* generated.vhdl:5277:39  */
  assign n717_o = mmoi[199:192]; // extract
  /* generated.vhdl:5278:39  */
  assign n718_o = muoi[7]; // extract
  /* generated.vhdl:5279:39  */
  assign n719_o = mmuo[7]; // extract
  /* generated.vhdl:5282:39  */
  assign n720_o = mmio[23:16]; // extract
  /* generated.vhdl:5283:39  */
  assign n721_o = mmuo[29]; // extract
  /* generated.vhdl:5286:38  */
  assign n722_o = mmoi[15:10]; // extract
  /* generated.vhdl:5287:39  */
  assign n723_o = muoi[30]; // extract
  /* generated.vhdl:5287:50  */
  assign n724_o = n723_o | enu;
  /* generated.vhdl:5290:13  */
  booleanoperationsengine boolean_mmm (
    .clk(clk),
    .rst(rst),
    .mmmu(n725_o),
    .mmmx(n727_o),
    .mmma(n728_o),
    .mmmb(n729_o),
    .mmsu(boolean_mmm_mmsu),
    .mmmq(boolean_mmm_mmmq));
  /* generated.vhdl:5294:33  */
  assign n725_o = mmuo[24]; // extract
  /* generated.vhdl:5296:33  */
  assign n727_o = mmio[63:56]; // extract
  /* generated.vhdl:5297:33  */
  assign n728_o = mmio[55:48]; // extract
  /* generated.vhdl:5298:33  */
  assign n729_o = mmio[47:40]; // extract
  /* generated.vhdl:5307:9  */
  addressresolutionif arif (
    .clk(clk),
    .rst(arif_rst),
    .en(arif_en),
    .din_a(rp_dout_a),
    .din_b(rp_dout_b),
    .ins_i_depth0(n734_o),
    .ins_i_depth1(n735_o),
    .ins_i_cmd(n736_o),
    .ins_i_param0(n737_o),
    .ins_i_param1(n738_o),
    .flag(arif_flag),
    .addr_a(arif_addr_a),
    .addr_b(arif_addr_b),
    .ins_o_depth0(arif_ins_o_depth0),
    .ins_o_depth1(arif_ins_o_depth1),
    .ins_o_cmd(arif_ins_o_cmd),
    .ins_o_param0(arif_ins_o_param0),
    .ins_o_param1(arif_ins_o_param1));
  assign n734_o = ins_o[1:0]; // extract
  assign n735_o = ins_o[3:2]; // extract
  assign n736_o = ins_o[7:4]; // extract
  assign n737_o = ins_o[15:8]; // extract
  assign n738_o = ins_o[23:16]; // extract
  assign n739_o = {arif_ins_o_param1, arif_ins_o_param0, arif_ins_o_cmd, arif_ins_o_depth1, arif_ins_o_depth0};
  /* generated.vhdl:5322:9  */
  serialinstructionif smif (
    .clk(clk),
    .rst(rst),
    .dmi(dmi),
    .pre(sif_pre),
    .sta(advf),
    .cpc(pc_out),
    .doe(smif_doe),
    .dmo(smif_dmo),
    .ins_depth0(smif_ins_depth0),
    .ins_depth1(smif_ins_depth1),
    .ins_cmd(smif_ins_cmd),
    .ins_param0(smif_ins_param0),
    .ins_param1(smif_ins_param1));
  assign n743_o = {smif_ins_param1, smif_ins_param0, smif_ins_cmd, smif_ins_depth1, smif_ins_depth0};
  /* generated.vhdl:5336:9  */
  programcounterif pcif (
    .clk(clk),
    .rst(rst),
    .cmd(pc_cmd),
    .ovr(pc_ovr),
    .pc(pcif_pc));
  /* generated.vhdl:5345:9  */
  executionunit exu (
    .clk(clk),
    .rst(rst),
    .en(exu_en),
    .reg_dout(rm_o),
    .ins_i_depth0(n751_o),
    .ins_i_depth1(n752_o),
    .ins_i_cmd(n753_o),
    .ins_i_param0(n754_o),
    .ins_i_param1(n755_o),
    .pc_cmd(exu_pc_cmd),
    .pc_ovr(exu_pc_ovr),
    .reg_cmd(exu_reg_cmd),
    .reg_addr(exu_reg_addr),
    .reg_din(exu_reg_din));
  assign n751_o = arif_ins_o[1:0]; // extract
  assign n752_o = arif_ins_o[3:2]; // extract
  assign n753_o = arif_ins_o[7:4]; // extract
  assign n754_o = arif_ins_o[15:8]; // extract
  assign n755_o = arif_ins_o[23:16]; // extract
  /* generated.vhdl:5363:25  */
  assign n757_o = adva | pa;
  /* generated.vhdl:5364:25  */
  assign n758_o = rst | enre;
  /* generated.vhdl:5368:21  */
  assign n759_o = |(pc_cmd);
  /* generated.vhdl:5368:32  */
  assign n760_o = n759_o | adve;
  assign n767_o = {n679_o, n681_o, n683_o, n685_o, n687_o, n689_o, 8'bZ, n717_o, 80'bZ, n707_o, 24'bZ, regb_mmso, 32'bZ, boolean_mmm_mmmq, 16'bZ, n722_o, o_dff_o, 8'bZ};
  assign n774_o = {1'bZ, n724_o, 2'bZ, boolean_mmm_mmsu, 4'bZ, regb_mmsu, 3'bZ, n708_o, 10'bZ, n718_o, 1'bZ, n690_o, n688_o, n686_o, n684_o, n682_o, n680_o};
  assign n780_o = {48'bZ, n715_o, 8'bZ, n691_o, n693_o, n695_o, n697_o, n699_o, n701_o, n709_o, n711_o, n703_o, n705_o, 40'bZ, n713_o, 40'bZ, n720_o, 16'bZ};
  assign n785_o = {2'bZ, n721_o, 5'bZ, n714_o, 5'bZ, n706_o, n704_o, n712_o, n710_o, n702_o, n700_o, n698_o, n696_o, n694_o, n692_o, n719_o, n716_o, 6'bZ};
endmodule

module uartifmuxif
  (input  sel,
   input  rx_av,
   input  [7:0] rx_o,
   input  tx_fin,
   input  tx_rdy,
   input  rx_0_ack,
   input  tx_0_en,
   input  [7:0] tx_0_i,
   input  rx_1_ack,
   input  tx_1_en,
   input  [7:0] tx_1_i,
   output rx_ack,
   output tx_en,
   output [7:0] tx_i,
   output rx_0_av,
   output [7:0] rx_0_o,
   output tx_0_fin,
   output tx_0_rdy,
   output rx_1_av,
   output [7:0] rx_1_o,
   output tx_1_fin,
   output tx_1_rdy);
  wire n549_o;
  wire n550_o;
  wire [7:0] n551_o;
  wire n553_o;
  wire [7:0] n555_o;
  wire n557_o;
  wire n559_o;
  wire n561_o;
  wire [7:0] n563_o;
  wire n565_o;
  wire n567_o;
  assign rx_ack = n549_o; //(module output)
  assign tx_en = n550_o; //(module output)
  assign tx_i = n551_o; //(module output)
  assign rx_0_av = n553_o; //(module output)
  assign rx_0_o = n555_o; //(module output)
  assign tx_0_fin = n557_o; //(module output)
  assign tx_0_rdy = n559_o; //(module output)
  assign rx_1_av = n561_o; //(module output)
  assign rx_1_o = n563_o; //(module output)
  assign tx_1_fin = n565_o; //(module output)
  assign tx_1_rdy = n567_o; //(module output)
  /* generated.vhdl:4510:9  */
  assign n549_o = sel ? rx_1_ack : rx_0_ack;
  /* generated.vhdl:4510:9  */
  assign n550_o = sel ? tx_1_en : tx_0_en;
  /* generated.vhdl:4510:9  */
  assign n551_o = sel ? tx_1_i : tx_0_i;
  /* generated.vhdl:4510:9  */
  assign n553_o = sel ? 1'b0 : rx_av;
  /* generated.vhdl:4510:9  */
  assign n555_o = sel ? 8'b00000000 : rx_o;
  /* generated.vhdl:4510:9  */
  assign n557_o = sel ? 1'b0 : tx_fin;
  /* generated.vhdl:4510:9  */
  assign n559_o = sel ? 1'b0 : tx_rdy;
  /* generated.vhdl:4510:9  */
  assign n561_o = sel ? rx_av : 1'b0;
  /* generated.vhdl:4510:9  */
  assign n563_o = sel ? rx_o : 8'b00000000;
  /* generated.vhdl:4510:9  */
  assign n565_o = sel ? tx_fin : 1'b0;
  /* generated.vhdl:4510:9  */
  assign n567_o = sel ? tx_rdy : 1'b0;
endmodule

module uartif
  (input  clk,
   input  rst,
   input  [23:0] ticks,
   input  rx,
   input  rx_ack,
   input  tx_en,
   input  [7:0] tx_i,
   output tx,
   output rx_av,
   output [7:0] rx_o,
   output tx_fin,
   output tx_rdy);
  wire txif_tx;
  wire txif_rdy;
  wire txif_fin;
  wire rxif_av;
  wire [7:0] rxif_o;
  assign tx = txif_tx; //(module output)
  assign rx_av = rxif_av; //(module output)
  assign rx_o = rxif_o; //(module output)
  assign tx_fin = txif_fin; //(module output)
  assign tx_rdy = txif_rdy; //(module output)
  /* generated.vhdl:1459:5  */
  uarttxif txif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .en(tx_en),
    .i(tx_i),
    .tx(txif_tx),
    .rdy(txif_rdy),
    .fin(txif_fin));
  /* generated.vhdl:1470:5  */
  uartrxif rxif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .rx(rx),
    .ack(rx_ack),
    .av(rxif_av),
    .o(rxif_o));
endmodule

module registeruartif
  (input  clk,
   input  rst,
   input  rx_av,
   input  [7:0] rx_o,
   input  tx_rdy,
   input  [7:0] exo,
   output rx_ack,
   output tx_en,
   output [7:0] tx_i,
   output [2:0] exc,
   output [7:0] exa,
   output [7:0] exi);
  wire [3:0] s;
  wire [3:0] sn;
  wire cmdv;
  wire cmd;
  wire cmdff;
  wire p;
  wire pff;
  wire [23:0] rxn;
  wire [23:0] rxff;
  wire [7:0] txn;
  wire [7:0] txff;
  wire n363_o;
  wire [3:0] n365_o;
  wire n368_o;
  wire [3:0] n370_o;
  wire n373_o;
  wire [3:0] n375_o;
  wire n378_o;
  wire [3:0] n380_o;
  wire n383_o;
  wire [3:0] n385_o;
  wire n388_o;
  wire n390_o;
  wire [3:0] n392_o;
  wire n395_o;
  wire n397_o;
  wire [3:0] n399_o;
  wire n402_o;
  wire n404_o;
  wire [10:0] n405_o;
  reg [3:0] n410_o;
  wire n414_o;
  wire n416_o;
  wire [4:0] n417_o;
  wire n419_o;
  wire [1:0] n420_o;
  wire n421_o;
  wire n422_o;
  wire n425_o;
  wire n426_o;
  wire n427_o;
  wire n429_o;
  wire n431_o;
  wire n433_o;
  wire n435_o;
  wire n437_o;
  wire n438_o;
  wire n439_o;
  wire [2:0] n440_o;
  wire [2:0] n442_o;
  wire [7:0] n443_o;
  wire [7:0] n445_o;
  wire [2:0] n446_o;
  wire [7:0] n447_o;
  wire [7:0] n448_o;
  wire [2:0] n449_o;
  wire [7:0] n450_o;
  wire [7:0] n452_o;
  wire n454_o;
  wire n455_o;
  wire n456_o;
  wire [2:0] n457_o;
  wire [2:0] n459_o;
  wire [7:0] n460_o;
  wire [7:0] n462_o;
  wire [7:0] n463_o;
  wire [2:0] n465_o;
  wire [7:0] n467_o;
  wire [7:0] n468_o;
  wire n470_o;
  wire n472_o;
  wire n474_o;
  wire [10:0] n475_o;
  reg n480_o;
  reg n484_o;
  reg [7:0] n487_o;
  reg [2:0] n490_o;
  reg [7:0] n493_o;
  reg [7:0] n496_o;
  reg n499_o;
  reg n502_o;
  reg n506_o;
  wire [7:0] n508_o;
  reg [7:0] n509_o;
  wire [7:0] n511_o;
  reg [7:0] n512_o;
  wire [7:0] n514_o;
  reg [7:0] n515_o;
  reg [7:0] n519_o;
  reg [3:0] n521_q;
  reg n522_q;
  reg n523_q;
  wire [23:0] n524_o;
  reg [23:0] n525_q;
  reg [7:0] n526_q;
  assign rx_ack = n480_o; //(module output)
  assign tx_en = n484_o; //(module output)
  assign tx_i = n487_o; //(module output)
  assign exc = n490_o; //(module output)
  assign exa = n493_o; //(module output)
  assign exi = n496_o; //(module output)
  /* generated.vhdl:4583:16  */
  assign s = n521_q; // (signal)
  /* generated.vhdl:4583:19  */
  assign sn = n410_o; // (signal)
  /* generated.vhdl:4586:16  */
  assign cmdv = n499_o; // (signal)
  /* generated.vhdl:4587:16  */
  assign cmd = n502_o; // (signal)
  /* generated.vhdl:4587:21  */
  assign cmdff = n522_q; // (signal)
  /* generated.vhdl:4588:16  */
  assign p = n506_o; // (signal)
  /* generated.vhdl:4588:19  */
  assign pff = n523_q; // (signal)
  /* generated.vhdl:4591:16  */
  assign rxn = n524_o; // (signal)
  /* generated.vhdl:4591:21  */
  assign rxff = n525_q; // (signal)
  /* generated.vhdl:4592:16  */
  assign txn = n519_o; // (signal)
  /* generated.vhdl:4592:21  */
  assign txff = n526_q; // (signal)
  /* generated.vhdl:4617:17  */
  assign n363_o = s == 4'b0000;
  /* generated.vhdl:4618:38  */
  assign n365_o = rx_av ? 4'b0010 : 4'b0001;
  /* generated.vhdl:4618:17  */
  assign n368_o = s == 4'b0001;
  /* generated.vhdl:4619:38  */
  assign n370_o = cmdv ? 4'b0011 : 4'b0000;
  /* generated.vhdl:4619:17  */
  assign n373_o = s == 4'b0010;
  /* generated.vhdl:4620:38  */
  assign n375_o = rx_av ? 4'b0100 : 4'b0011;
  /* generated.vhdl:4620:17  */
  assign n378_o = s == 4'b0011;
  /* generated.vhdl:4621:38  */
  assign n380_o = cmdff ? 4'b0101 : 4'b0111;
  /* generated.vhdl:4621:17  */
  assign n383_o = s == 4'b0100;
  /* generated.vhdl:4622:38  */
  assign n385_o = rx_av ? 4'b0110 : 4'b0101;
  /* generated.vhdl:4622:17  */
  assign n388_o = s == 4'b0101;
  /* generated.vhdl:4623:17  */
  assign n390_o = s == 4'b0110;
  /* generated.vhdl:4624:38  */
  assign n392_o = pff ? 4'b1000 : 4'b0111;
  /* generated.vhdl:4624:17  */
  assign n395_o = s == 4'b0111;
  /* generated.vhdl:4625:17  */
  assign n397_o = s == 4'b1000;
  /* generated.vhdl:4626:38  */
  assign n399_o = tx_rdy ? 4'b1010 : 4'b1001;
  /* generated.vhdl:4626:17  */
  assign n402_o = s == 4'b1001;
  /* generated.vhdl:4627:17  */
  assign n404_o = s == 4'b1010;
  assign n405_o = {n404_o, n402_o, n397_o, n395_o, n390_o, n388_o, n383_o, n378_o, n373_o, n368_o, n363_o};
  /* generated.vhdl:4616:13  */
  always @*
    case (n405_o)
      11'b10000000000: n410_o = 4'b0000;
      11'b01000000000: n410_o = n399_o;
      11'b00100000000: n410_o = 4'b1001;
      11'b00010000000: n410_o = n392_o;
      11'b00001000000: n410_o = 4'b0111;
      11'b00000100000: n410_o = n385_o;
      11'b00000010000: n410_o = n380_o;
      11'b00000001000: n410_o = n375_o;
      11'b00000000100: n410_o = n370_o;
      11'b00000000010: n410_o = n365_o;
      11'b00000000001: n410_o = 4'b0001;
      default: n410_o = s;
    endcase
  /* generated.vhdl:4651:17  */
  assign n414_o = s == 4'b0000;
  /* generated.vhdl:4656:17  */
  assign n416_o = s == 4'b0001;
  /* generated.vhdl:4661:42  */
  assign n417_o = rx_o[7:3]; // extract
  /* generated.vhdl:4661:59  */
  assign n419_o = n417_o == 5'b01011;
  /* generated.vhdl:4661:82  */
  assign n420_o = rx_o[1:0]; // extract
  /* generated.vhdl:4661:74  */
  assign n421_o = ^(n420_o);
  /* generated.vhdl:4661:69  */
  assign n422_o = n421_o & n419_o;
  /* generated.vhdl:4661:21  */
  assign n425_o = n422_o ? 1'b1 : 1'b0;
  /* generated.vhdl:4662:32  */
  assign n426_o = rx_o[0]; // extract
  /* generated.vhdl:4662:21  */
  assign n427_o = cmdv ? n426_o : cmdff;
  /* generated.vhdl:4657:17  */
  assign n429_o = s == 4'b0010;
  /* generated.vhdl:4663:17  */
  assign n431_o = s == 4'b0011;
  /* generated.vhdl:4664:17  */
  assign n433_o = s == 4'b0100;
  /* generated.vhdl:4668:17  */
  assign n435_o = s == 4'b0101;
  /* generated.vhdl:4669:17  */
  assign n437_o = s == 4'b0110;
  /* generated.vhdl:4675:31  */
  assign n438_o = rxff[16]; // extract
  /* generated.vhdl:4675:35  */
  assign n439_o = ~n438_o;
  /* generated.vhdl:4676:39  */
  assign n440_o = rxff[18:16]; // extract
  /* generated.vhdl:4676:25  */
  assign n442_o = pff ? n440_o : 3'b000;
  /* generated.vhdl:4677:45  */
  assign n443_o = rxff[15:8]; // extract
  /* generated.vhdl:4677:25  */
  assign n445_o = pff ? n443_o : 8'b00000000;
  /* generated.vhdl:4679:39  */
  assign n446_o = rxff[18:16]; // extract
  /* generated.vhdl:4680:45  */
  assign n447_o = rxff[15:8]; // extract
  /* generated.vhdl:4681:36  */
  assign n448_o = rxff[7:0]; // extract
  /* generated.vhdl:4675:21  */
  assign n449_o = n439_o ? n442_o : n446_o;
  /* generated.vhdl:4675:21  */
  assign n450_o = n439_o ? n445_o : n447_o;
  /* generated.vhdl:4675:21  */
  assign n452_o = n439_o ? 8'b00000000 : n448_o;
  /* generated.vhdl:4673:17  */
  assign n454_o = s == 4'b0111;
  /* generated.vhdl:4685:31  */
  assign n455_o = rxff[16]; // extract
  /* generated.vhdl:4685:35  */
  assign n456_o = ~n455_o;
  /* generated.vhdl:4686:39  */
  assign n457_o = rxff[18:16]; // extract
  /* generated.vhdl:4686:25  */
  assign n459_o = pff ? n457_o : 3'b000;
  /* generated.vhdl:4687:45  */
  assign n460_o = rxff[15:8]; // extract
  /* generated.vhdl:4687:25  */
  assign n462_o = pff ? n460_o : 8'b00000000;
  /* generated.vhdl:4690:36  */
  assign n463_o = rxff[7:0]; // extract
  /* generated.vhdl:4685:21  */
  assign n465_o = n456_o ? n459_o : 3'b000;
  /* generated.vhdl:4685:21  */
  assign n467_o = n456_o ? n462_o : 8'b00000000;
  /* generated.vhdl:4685:21  */
  assign n468_o = n456_o ? exo : n463_o;
  /* generated.vhdl:4683:17  */
  assign n470_o = s == 4'b1000;
  /* generated.vhdl:4692:17  */
  assign n472_o = s == 4'b1001;
  /* generated.vhdl:4693:17  */
  assign n474_o = s == 4'b1010;
  assign n475_o = {n474_o, n472_o, n470_o, n454_o, n437_o, n435_o, n433_o, n431_o, n429_o, n416_o, n414_o};
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n480_o = 1'b0;
      11'b01000000000: n480_o = 1'b0;
      11'b00100000000: n480_o = 1'b0;
      11'b00010000000: n480_o = 1'b0;
      11'b00001000000: n480_o = 1'b1;
      11'b00000100000: n480_o = 1'b0;
      11'b00000010000: n480_o = 1'b1;
      11'b00000001000: n480_o = 1'b0;
      11'b00000000100: n480_o = 1'b1;
      11'b00000000010: n480_o = 1'b0;
      11'b00000000001: n480_o = 1'b0;
      default: n480_o = 1'b0;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n484_o = 1'b1;
      11'b01000000000: n484_o = 1'b0;
      11'b00100000000: n484_o = 1'b0;
      11'b00010000000: n484_o = 1'b0;
      11'b00001000000: n484_o = 1'b0;
      11'b00000100000: n484_o = 1'b0;
      11'b00000010000: n484_o = 1'b0;
      11'b00000001000: n484_o = 1'b0;
      11'b00000000100: n484_o = 1'b0;
      11'b00000000010: n484_o = 1'b0;
      11'b00000000001: n484_o = 1'b0;
      default: n484_o = 1'b0;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n487_o = txff;
      11'b01000000000: n487_o = 8'b00000000;
      11'b00100000000: n487_o = 8'b00000000;
      11'b00010000000: n487_o = 8'b00000000;
      11'b00001000000: n487_o = 8'b00000000;
      11'b00000100000: n487_o = 8'b00000000;
      11'b00000010000: n487_o = 8'b00000000;
      11'b00000001000: n487_o = 8'b00000000;
      11'b00000000100: n487_o = 8'b00000000;
      11'b00000000010: n487_o = 8'b00000000;
      11'b00000000001: n487_o = 8'b00000000;
      default: n487_o = 8'b00000000;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n490_o = 3'b000;
      11'b01000000000: n490_o = 3'b000;
      11'b00100000000: n490_o = n465_o;
      11'b00010000000: n490_o = n449_o;
      11'b00001000000: n490_o = 3'b000;
      11'b00000100000: n490_o = 3'b000;
      11'b00000010000: n490_o = 3'b000;
      11'b00000001000: n490_o = 3'b000;
      11'b00000000100: n490_o = 3'b000;
      11'b00000000010: n490_o = 3'b000;
      11'b00000000001: n490_o = 3'b000;
      default: n490_o = 3'b000;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n493_o = 8'b00000000;
      11'b01000000000: n493_o = 8'b00000000;
      11'b00100000000: n493_o = n467_o;
      11'b00010000000: n493_o = n450_o;
      11'b00001000000: n493_o = 8'b00000000;
      11'b00000100000: n493_o = 8'b00000000;
      11'b00000010000: n493_o = 8'b00000000;
      11'b00000001000: n493_o = 8'b00000000;
      11'b00000000100: n493_o = 8'b00000000;
      11'b00000000010: n493_o = 8'b00000000;
      11'b00000000001: n493_o = 8'b00000000;
      default: n493_o = 8'b00000000;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n496_o = 8'b00000000;
      11'b01000000000: n496_o = 8'b00000000;
      11'b00100000000: n496_o = 8'b00000000;
      11'b00010000000: n496_o = n452_o;
      11'b00001000000: n496_o = 8'b00000000;
      11'b00000100000: n496_o = 8'b00000000;
      11'b00000010000: n496_o = 8'b00000000;
      11'b00000001000: n496_o = 8'b00000000;
      11'b00000000100: n496_o = 8'b00000000;
      11'b00000000010: n496_o = 8'b00000000;
      11'b00000000001: n496_o = 8'b00000000;
      default: n496_o = 8'b00000000;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n499_o = 1'b0;
      11'b01000000000: n499_o = 1'b0;
      11'b00100000000: n499_o = 1'b0;
      11'b00010000000: n499_o = 1'b0;
      11'b00001000000: n499_o = 1'b0;
      11'b00000100000: n499_o = 1'b0;
      11'b00000010000: n499_o = 1'b0;
      11'b00000001000: n499_o = 1'b0;
      11'b00000000100: n499_o = n425_o;
      11'b00000000010: n499_o = 1'b0;
      11'b00000000001: n499_o = 1'b0;
      default: n499_o = 1'b0;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n502_o = cmdff;
      11'b01000000000: n502_o = cmdff;
      11'b00100000000: n502_o = cmdff;
      11'b00010000000: n502_o = cmdff;
      11'b00001000000: n502_o = cmdff;
      11'b00000100000: n502_o = cmdff;
      11'b00000010000: n502_o = cmdff;
      11'b00000001000: n502_o = cmdff;
      11'b00000000100: n502_o = n427_o;
      11'b00000000010: n502_o = cmdff;
      11'b00000000001: n502_o = 1'b0;
      default: n502_o = cmdff;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n506_o = pff;
      11'b01000000000: n506_o = pff;
      11'b00100000000: n506_o = 1'b0;
      11'b00010000000: n506_o = 1'b1;
      11'b00001000000: n506_o = pff;
      11'b00000100000: n506_o = pff;
      11'b00000010000: n506_o = pff;
      11'b00000001000: n506_o = pff;
      11'b00000000100: n506_o = pff;
      11'b00000000010: n506_o = pff;
      11'b00000000001: n506_o = 1'b0;
      default: n506_o = pff;
    endcase
  assign n508_o = rxff[7:0]; // extract
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n509_o = n508_o;
      11'b01000000000: n509_o = n508_o;
      11'b00100000000: n509_o = n508_o;
      11'b00010000000: n509_o = n508_o;
      11'b00001000000: n509_o = rx_o;
      11'b00000100000: n509_o = n508_o;
      11'b00000010000: n509_o = n508_o;
      11'b00000001000: n509_o = n508_o;
      11'b00000000100: n509_o = n508_o;
      11'b00000000010: n509_o = n508_o;
      11'b00000000001: n509_o = 8'b00000000;
      default: n509_o = n508_o;
    endcase
  assign n511_o = rxff[15:8]; // extract
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n512_o = n511_o;
      11'b01000000000: n512_o = n511_o;
      11'b00100000000: n512_o = n511_o;
      11'b00010000000: n512_o = n511_o;
      11'b00001000000: n512_o = n511_o;
      11'b00000100000: n512_o = n511_o;
      11'b00000010000: n512_o = rx_o;
      11'b00000001000: n512_o = n511_o;
      11'b00000000100: n512_o = n511_o;
      11'b00000000010: n512_o = n511_o;
      11'b00000000001: n512_o = 8'b00000000;
      default: n512_o = n511_o;
    endcase
  assign n514_o = rxff[23:16]; // extract
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n515_o = n514_o;
      11'b01000000000: n515_o = n514_o;
      11'b00100000000: n515_o = n514_o;
      11'b00010000000: n515_o = n514_o;
      11'b00001000000: n515_o = n514_o;
      11'b00000100000: n515_o = n514_o;
      11'b00000010000: n515_o = n514_o;
      11'b00000001000: n515_o = n514_o;
      11'b00000000100: n515_o = rx_o;
      11'b00000000010: n515_o = n514_o;
      11'b00000000001: n515_o = 8'b00000000;
      default: n515_o = n514_o;
    endcase
  /* generated.vhdl:4650:13  */
  always @*
    case (n475_o)
      11'b10000000000: n519_o = txff;
      11'b01000000000: n519_o = txff;
      11'b00100000000: n519_o = n468_o;
      11'b00010000000: n519_o = txff;
      11'b00001000000: n519_o = txff;
      11'b00000100000: n519_o = txff;
      11'b00000010000: n519_o = txff;
      11'b00000001000: n519_o = txff;
      11'b00000000100: n519_o = txff;
      11'b00000000010: n519_o = txff;
      11'b00000000001: n519_o = 8'b00000000;
      default: n519_o = txff;
    endcase
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n521_q <= 4'b0000;
    else
      n521_q <= sn;
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n522_q <= 1'b0;
    else
      n522_q <= cmd;
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n523_q <= 1'b0;
    else
      n523_q <= p;
  /* generated.vhdl:4597:13  */
  assign n524_o = {n515_o, n512_o, n509_o};
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n525_q <= 24'b000000000000000000000000;
    else
      n525_q <= rxn;
  /* generated.vhdl:4604:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n526_q <= 8'b00000000;
    else
      n526_q <= txn;
endmodule

module sync2
  (input  clk,
   input  rst,
   input  i,
   output o);
  reg meta;
  reg sync;
  reg n335_q;
  reg n336_q;
  assign o = sync; //(module output)
  /* generated.vhdl:582:16  */
  always @*
    meta = n335_q; // (isignal)
  initial
    meta = 1'b0;
  /* generated.vhdl:583:16  */
  always @*
    sync = n336_q; // (isignal)
  initial
    sync = 1'b0;
  /* generated.vhdl:590:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n335_q <= 1'b0;
    else
      n335_q <= i;
  /* generated.vhdl:590:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n336_q <= 1'b0;
    else
      n336_q <= meta;
endmodule

module t3handshakeif
  (input  clk,
   input  rst,
   input  [7:0] ma,
   input  [7:0] mb,
   input  mp,
   input  [7:0] sq,
   input  sh,
   output [7:0] mq,
   output mu,
   output [7:0] sx,
   output [7:0] sa,
   output [7:0] sb,
   output mh);
  wire [1:0] m_s;
  wire [1:0] msn;
  wire [2:0] ss;
  wire [2:0] ssn;
  wire [7:0] ia;
  wire [7:0] iaff;
  wire [7:0] ib;
  wire [7:0] ibff;
  wire [7:0] iq;
  wire [7:0] iqff;
  wire mhs;
  wire mhm;
  wire n218_o;
  wire [1:0] n220_o;
  wire n223_o;
  wire [1:0] n225_o;
  wire n228_o;
  wire [2:0] n229_o;
  reg [1:0] n231_o;
  wire n235_o;
  wire n237_o;
  wire n239_o;
  wire [2:0] n240_o;
  reg [7:0] n242_o;
  reg [7:0] n245_o;
  reg [7:0] n248_o;
  reg [7:0] n250_o;
  reg n253_o;
  localparam [7:0] n256_o = 8'b00000000;
  wire n268_o;
  wire [2:0] n270_o;
  wire n273_o;
  wire n275_o;
  wire n277_o;
  wire [2:0] n278_o;
  wire n281_o;
  wire n283_o;
  wire [4:0] n284_o;
  reg [2:0] n288_o;
  wire n292_o;
  wire n294_o;
  wire n296_o;
  wire n298_o;
  wire n300_o;
  wire [4:0] n301_o;
  reg [7:0] n303_o;
  reg n307_o;
  reg [7:0] n310_o;
  reg n313_o;
  wire n316_o;
  reg [1:0] n317_q;
  reg [2:0] n318_q;
  reg [7:0] n319_q;
  reg [7:0] n320_q;
  reg [7:0] n321_q;
  assign mq = n303_o; //(module output)
  assign mu = n307_o; //(module output)
  assign sx = n256_o; //(module output)
  assign sa = n242_o; //(module output)
  assign sb = n245_o; //(module output)
  assign mh = n316_o; //(module output)
  /* generated.vhdl:3915:16  */
  assign m_s = n317_q; // (signal)
  /* generated.vhdl:3915:21  */
  assign msn = n231_o; // (signal)
  /* generated.vhdl:3917:16  */
  assign ss = n318_q; // (signal)
  /* generated.vhdl:3917:20  */
  assign ssn = n288_o; // (signal)
  /* generated.vhdl:3920:16  */
  assign ia = n248_o; // (signal)
  /* generated.vhdl:3920:20  */
  assign iaff = n319_q; // (signal)
  /* generated.vhdl:3921:16  */
  assign ib = n250_o; // (signal)
  /* generated.vhdl:3921:20  */
  assign ibff = n320_q; // (signal)
  /* generated.vhdl:3922:16  */
  assign iq = n310_o; // (signal)
  /* generated.vhdl:3922:20  */
  assign iqff = n321_q; // (signal)
  /* generated.vhdl:3925:16  */
  assign mhs = n313_o; // (signal)
  /* generated.vhdl:3925:21  */
  assign mhm = n253_o; // (signal)
  /* generated.vhdl:3946:17  */
  assign n218_o = m_s == 2'b00;
  /* generated.vhdl:3947:40  */
  assign n220_o = mp ? 2'b10 : 2'b01;
  /* generated.vhdl:3947:17  */
  assign n223_o = m_s == 2'b01;
  /* generated.vhdl:3948:39  */
  assign n225_o = sh ? 2'b00 : 2'b10;
  /* generated.vhdl:3948:17  */
  assign n228_o = m_s == 2'b10;
  /* generated.vhdl:5756:29  */
  assign n229_o = {n228_o, n223_o, n218_o};
  /* generated.vhdl:3945:13  */
  always @*
    case (n229_o)
      3'b100: n231_o = n225_o;
      3'b010: n231_o = n220_o;
      3'b001: n231_o = 2'b01;
      default: n231_o = m_s;
    endcase
  /* generated.vhdl:3964:17  */
  assign n235_o = m_s == 2'b00;
  /* generated.vhdl:3967:17  */
  assign n237_o = m_s == 2'b01;
  /* generated.vhdl:3970:17  */
  assign n239_o = m_s == 2'b10;
  /* generated.vhdl:5729:27  */
  assign n240_o = {n239_o, n237_o, n235_o};
  /* generated.vhdl:3963:13  */
  always @*
    case (n240_o)
      3'b100: n242_o = iaff;
      3'b010: n242_o = 8'b00000000;
      3'b001: n242_o = 8'b00000000;
      default: n242_o = 8'b00000000;
    endcase
  /* generated.vhdl:3963:13  */
  always @*
    case (n240_o)
      3'b100: n245_o = ibff;
      3'b010: n245_o = 8'b00000000;
      3'b001: n245_o = 8'b00000000;
      default: n245_o = 8'b00000000;
    endcase
  /* generated.vhdl:3963:13  */
  always @*
    case (n240_o)
      3'b100: n248_o = iaff;
      3'b010: n248_o = ma;
      3'b001: n248_o = 8'b00000000;
      default: n248_o = iaff;
    endcase
  /* generated.vhdl:3963:13  */
  always @*
    case (n240_o)
      3'b100: n250_o = ibff;
      3'b010: n250_o = mb;
      3'b001: n250_o = 8'b00000000;
      default: n250_o = ibff;
    endcase
  /* generated.vhdl:3963:13  */
  always @*
    case (n240_o)
      3'b100: n253_o = 1'b1;
      3'b010: n253_o = 1'b0;
      3'b001: n253_o = 1'b0;
      default: n253_o = 1'b0;
    endcase
  /* generated.vhdl:3995:17  */
  assign n268_o = ss == 3'b000;
  /* generated.vhdl:3996:39  */
  assign n270_o = sh ? 3'b010 : 3'b001;
  /* generated.vhdl:3996:17  */
  assign n273_o = ss == 3'b001;
  /* generated.vhdl:3997:17  */
  assign n275_o = ss == 3'b010;
  /* generated.vhdl:3998:48  */
  assign n277_o = ~sh;
  /* generated.vhdl:3998:40  */
  assign n278_o = n277_o ? 3'b100 : 3'b011;
  /* generated.vhdl:3998:17  */
  assign n281_o = ss == 3'b011;
  /* generated.vhdl:3999:17  */
  assign n283_o = ss == 3'b100;
  assign n284_o = {n283_o, n281_o, n275_o, n273_o, n268_o};
  /* generated.vhdl:3994:13  */
  always @*
    case (n284_o)
      5'b10000: n288_o = 3'b000;
      5'b01000: n288_o = n278_o;
      5'b00100: n288_o = 3'b011;
      5'b00010: n288_o = n270_o;
      5'b00001: n288_o = 3'b001;
      default: n288_o = ss;
    endcase
  /* generated.vhdl:4013:17  */
  assign n292_o = ss == 3'b000;
  /* generated.vhdl:4015:17  */
  assign n294_o = ss == 3'b001;
  /* generated.vhdl:4016:17  */
  assign n296_o = ss == 3'b010;
  /* generated.vhdl:4018:17  */
  assign n298_o = ss == 3'b011;
  /* generated.vhdl:4020:17  */
  assign n300_o = ss == 3'b100;
  assign n301_o = {n300_o, n298_o, n296_o, n294_o, n292_o};
  /* generated.vhdl:4012:13  */
  always @*
    case (n301_o)
      5'b10000: n303_o = iqff;
      5'b01000: n303_o = 8'b00000000;
      5'b00100: n303_o = 8'b00000000;
      5'b00010: n303_o = 8'b00000000;
      5'b00001: n303_o = 8'b00000000;
      default: n303_o = 8'b00000000;
    endcase
  /* generated.vhdl:4012:13  */
  always @*
    case (n301_o)
      5'b10000: n307_o = 1'b1;
      5'b01000: n307_o = 1'b0;
      5'b00100: n307_o = 1'b0;
      5'b00010: n307_o = 1'b0;
      5'b00001: n307_o = 1'b0;
      default: n307_o = 1'b0;
    endcase
  /* generated.vhdl:4012:13  */
  always @*
    case (n301_o)
      5'b10000: n310_o = iqff;
      5'b01000: n310_o = iqff;
      5'b00100: n310_o = sq;
      5'b00010: n310_o = iqff;
      5'b00001: n310_o = 8'b00000000;
      default: n310_o = iqff;
    endcase
  /* generated.vhdl:4012:13  */
  always @*
    case (n301_o)
      5'b10000: n313_o = 1'b0;
      5'b01000: n313_o = 1'b1;
      5'b00100: n313_o = 1'b0;
      5'b00010: n313_o = 1'b0;
      5'b00001: n313_o = 1'b0;
      default: n313_o = 1'b0;
    endcase
  /* generated.vhdl:4028:19  */
  assign n316_o = mhm | mhs;
  /* generated.vhdl:3935:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n317_q <= 2'b00;
    else
      n317_q <= msn;
  /* generated.vhdl:3985:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n318_q <= 3'b000;
    else
      n318_q <= ssn;
  /* generated.vhdl:3935:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n319_q <= 8'b00000000;
    else
      n319_q <= ia;
  /* generated.vhdl:3935:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n320_q <= 8'b00000000;
    else
      n320_q <= ib;
  /* generated.vhdl:3985:13  */
  always @(posedge clk or posedge rst)
    if (rst)
      n321_q <= 8'b00000000;
    else
      n321_q <= iq;
endmodule

module asic_harness
  (input  clk,
   input  rst,
   input  en,
   input  [7:0] dmi,
   input  [5:0] gpsmi_i,
   input  rx,
   input  [7:0] t3_mq,
   input  t3_mu,
   input  [7:0] ms0o0,
   input  [7:0] ms0o1,
   input  [7:0] ms1o0,
   input  [7:0] ms1o1,
   input  [7:0] ss0o0,
   input  [7:0] ss0o1,
   input  [7:0] ss1o0,
   input  [7:0] ss1o1,
   output [1:0] o,
   output [7:0] doe,
   output [7:0] dmo,
   output [5:0] gpsmi_o,
   output tx,
   output [7:0] t3_ma,
   output [7:0] t3_mb,
   output t3_mp,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1);
  wire ens;
  wire [2:0] exc;
  wire [7:0] exa;
  wire [7:0] exi;
  wire [7:0] exo;
  wire rx_av;
  wire [7:0] rx_o;
  wire rx_ack;
  wire tx_en;
  wire [7:0] tx_i;
  wire tx_fin;
  wire tx_rdy;
  wire rx_0_av;
  wire [7:0] rx_0_o;
  wire rx_0_ack;
  wire tx_0_en;
  wire [7:0] tx_0_i;
  wire tx_0_rdy;
  wire rx_1_av;
  wire [7:0] rx_1_o;
  wire rx_1_ack;
  wire tx_1_en;
  wire [7:0] tx_1_i;
  wire tx_1_fin;
  wire tx_1_rdy;
  wire [23:0] ticks;
  wire [1:0] uart_mmstp;
  wire uart_mustp;
  wire uart_mmmu;
  wire [7:0] uart_mmmo;
  wire uart_mmsu;
  wire [7:0] uart_mmmi;
  wire [23:0] uart_mmmc;
  wire uart_mmuc;
  wire [255:0] mmoi;
  wire [255:0] mmoo;
  wire [31:0] muoi;
  wire [31:0] muoo;
  wire ensync_o;
  wire i_registeruartif_rx_ack;
  wire i_registeruartif_tx_en;
  wire [7:0] i_registeruartif_tx_i;
  wire [2:0] i_registeruartif_exc;
  wire [7:0] i_registeruartif_exa;
  wire [7:0] i_registeruartif_exi;
  wire uartif_tx;
  wire uartif_rx_av;
  wire [7:0] uartif_rx_o;
  wire uartif_tx_fin;
  wire uartif_tx_rdy;
  wire i_uartmuxif_rx_ack;
  wire i_uartmuxif_tx_en;
  wire [7:0] i_uartmuxif_tx_i;
  wire i_uartmuxif_rx_0_av;
  wire [7:0] i_uartmuxif_rx_0_o;
  wire i_uartmuxif_tx_0_fin;
  wire i_uartmuxif_tx_0_rdy;
  wire i_uartmuxif_rx_1_av;
  wire [7:0] i_uartmuxif_rx_1_o;
  wire i_uartmuxif_tx_1_fin;
  wire i_uartmuxif_tx_1_rdy;
  wire [1:0] i_toplevel_o;
  wire [7:0] i_toplevel_doe;
  wire [7:0] i_toplevel_dmo;
  wire [7:0] i_toplevel_exo;
  wire [255:0] i_toplevel_mmoo;
  wire [31:0] i_toplevel_muoo;
  wire i_toplevel_ms0w0;
  wire [6:0] i_toplevel_ms0a0;
  wire [7:0] i_toplevel_ms0i0;
  wire i_toplevel_ms0w1;
  wire [6:0] i_toplevel_ms0a1;
  wire [7:0] i_toplevel_ms0i1;
  wire i_toplevel_ms1w0;
  wire [6:0] i_toplevel_ms1a0;
  wire [7:0] i_toplevel_ms1i0;
  wire i_toplevel_ms1w1;
  wire [6:0] i_toplevel_ms1a1;
  wire [7:0] i_toplevel_ms1i1;
  wire i_toplevel_ss0w0;
  wire [6:0] i_toplevel_ss0a0;
  wire [7:0] i_toplevel_ss0i0;
  wire i_toplevel_ss0w1;
  wire [6:0] i_toplevel_ss0a1;
  wire [7:0] i_toplevel_ss0i1;
  wire i_toplevel_ss1w0;
  wire [6:0] i_toplevel_ss1a0;
  wire [7:0] i_toplevel_ss1i0;
  wire i_toplevel_ss1w1;
  wire [6:0] i_toplevel_ss1a1;
  wire [7:0] i_toplevel_ss1i1;
  wire mm_uart_rx_ack;
  wire [23:0] mm_uart_ux_ticks;
  wire mm_uart_tx_en;
  wire [7:0] mm_uart_tx_i;
  wire [1:0] mm_uart_mmstp;
  wire mm_uart_mustp;
  wire mm_uart_mmsu;
  wire [7:0] mm_uart_mmmi;
  wire n167_o;
  wire [3:0] n169_o;
  wire [7:0] n171_o;
  wire [7:0] n172_o;
  wire n173_o;
  wire [7:0] n174_o;
  wire [7:0] n175_o;
  wire [7:0] n176_o;
  wire [9:0] n177_o;
  wire n178_o;
  wire [7:0] n179_o;
  wire [7:0] n180_o;
  wire n181_o;
  wire [47:0] gpsmiif_gpsmi_mm_o;
  wire [5:0] gpsmiif_gpsmi_mm_n;
  wire [5:0] gpsmiif_gpsmi_o;
  wire [47:0] n182_o;
  wire [5:0] n183_o;
  wire [23:0] n187_o;
  wire [255:0] n192_o;
  wire [31:0] n197_o;
  assign o = i_toplevel_o; //(module output)
  assign doe = i_toplevel_doe; //(module output)
  assign dmo = i_toplevel_dmo; //(module output)
  assign gpsmi_o = gpsmiif_gpsmi_o; //(module output)
  assign tx = uartif_tx; //(module output)
  assign t3_ma = n179_o; //(module output)
  assign t3_mb = n180_o; //(module output)
  assign t3_mp = n181_o; //(module output)
  assign ms0w0 = i_toplevel_ms0w0; //(module output)
  assign ms0a0 = i_toplevel_ms0a0; //(module output)
  assign ms0i0 = i_toplevel_ms0i0; //(module output)
  assign ms0w1 = i_toplevel_ms0w1; //(module output)
  assign ms0a1 = i_toplevel_ms0a1; //(module output)
  assign ms0i1 = i_toplevel_ms0i1; //(module output)
  assign ms1w0 = i_toplevel_ms1w0; //(module output)
  assign ms1a0 = i_toplevel_ms1a0; //(module output)
  assign ms1i0 = i_toplevel_ms1i0; //(module output)
  assign ms1w1 = i_toplevel_ms1w1; //(module output)
  assign ms1a1 = i_toplevel_ms1a1; //(module output)
  assign ms1i1 = i_toplevel_ms1i1; //(module output)
  assign ss0w0 = i_toplevel_ss0w0; //(module output)
  assign ss0a0 = i_toplevel_ss0a0; //(module output)
  assign ss0i0 = i_toplevel_ss0i0; //(module output)
  assign ss0w1 = i_toplevel_ss0w1; //(module output)
  assign ss0a1 = i_toplevel_ss0a1; //(module output)
  assign ss0i1 = i_toplevel_ss0i1; //(module output)
  assign ss1w0 = i_toplevel_ss1w0; //(module output)
  assign ss1a0 = i_toplevel_ss1a0; //(module output)
  assign ss1i0 = i_toplevel_ss1i0; //(module output)
  assign ss1w1 = i_toplevel_ss1w1; //(module output)
  assign ss1a1 = i_toplevel_ss1a1; //(module output)
  assign ss1i1 = i_toplevel_ss1i1; //(module output)
  /* generated.vhdl:5645:12  */
  assign ens = ensync_o; // (signal)
  /* generated.vhdl:5648:16  */
  assign exc = i_registeruartif_exc; // (signal)
  /* generated.vhdl:5649:16  */
  assign exa = i_registeruartif_exa; // (signal)
  /* generated.vhdl:5650:16  */
  assign exi = i_registeruartif_exi; // (signal)
  /* generated.vhdl:5651:16  */
  assign exo = i_toplevel_exo; // (signal)
  /* generated.vhdl:5654:16  */
  assign rx_av = uartif_rx_av; // (signal)
  /* generated.vhdl:5655:16  */
  assign rx_o = uartif_rx_o; // (signal)
  /* generated.vhdl:5656:16  */
  assign rx_ack = i_uartmuxif_rx_ack; // (signal)
  /* generated.vhdl:5657:16  */
  assign tx_en = i_uartmuxif_tx_en; // (signal)
  /* generated.vhdl:5658:16  */
  assign tx_i = i_uartmuxif_tx_i; // (signal)
  /* generated.vhdl:5659:16  */
  assign tx_fin = uartif_tx_fin; // (signal)
  /* generated.vhdl:5660:16  */
  assign tx_rdy = uartif_tx_rdy; // (signal)
  /* generated.vhdl:5662:16  */
  assign rx_0_av = i_uartmuxif_rx_0_av; // (signal)
  /* generated.vhdl:5663:16  */
  assign rx_0_o = i_uartmuxif_rx_0_o; // (signal)
  /* generated.vhdl:5664:16  */
  assign rx_0_ack = i_registeruartif_rx_ack; // (signal)
  /* generated.vhdl:5665:16  */
  assign tx_0_en = i_registeruartif_tx_en; // (signal)
  /* generated.vhdl:5666:16  */
  assign tx_0_i = i_registeruartif_tx_i; // (signal)
  /* generated.vhdl:5668:16  */
  assign tx_0_rdy = i_uartmuxif_tx_0_rdy; // (signal)
  /* generated.vhdl:5670:16  */
  assign rx_1_av = i_uartmuxif_rx_1_av; // (signal)
  /* generated.vhdl:5671:16  */
  assign rx_1_o = i_uartmuxif_rx_1_o; // (signal)
  /* generated.vhdl:5672:16  */
  assign rx_1_ack = mm_uart_rx_ack; // (signal)
  /* generated.vhdl:5673:16  */
  assign tx_1_en = mm_uart_tx_en; // (signal)
  /* generated.vhdl:5674:16  */
  assign tx_1_i = mm_uart_tx_i; // (signal)
  /* generated.vhdl:5675:16  */
  assign tx_1_fin = i_uartmuxif_tx_1_fin; // (signal)
  /* generated.vhdl:5676:16  */
  assign tx_1_rdy = i_uartmuxif_tx_1_rdy; // (signal)
  /* generated.vhdl:5679:16  */
  assign ticks = mm_uart_ux_ticks; // (signal)
  /* generated.vhdl:5680:16  */
  assign uart_mmstp = mm_uart_mmstp; // (signal)
  /* generated.vhdl:5681:16  */
  assign uart_mustp = mm_uart_mustp; // (signal)
  /* generated.vhdl:5682:16  */
  assign uart_mmmu = n173_o; // (signal)
  /* generated.vhdl:5683:16  */
  assign uart_mmmo = n172_o; // (signal)
  /* generated.vhdl:5684:16  */
  assign uart_mmsu = mm_uart_mmsu; // (signal)
  /* generated.vhdl:5685:16  */
  assign uart_mmmi = mm_uart_mmmi; // (signal)
  /* generated.vhdl:5686:16  */
  assign uart_mmmc = n187_o; // (signal)
  /* generated.vhdl:5687:16  */
  assign uart_mmuc = n178_o; // (signal)
  /* generated.vhdl:5690:16  */
  assign mmoi = n192_o; // (signal)
  /* generated.vhdl:5691:16  */
  assign mmoo = i_toplevel_mmoo; // (signal)
  /* generated.vhdl:5692:16  */
  assign muoi = n197_o; // (signal)
  /* generated.vhdl:5693:16  */
  assign muoo = i_toplevel_muoo; // (signal)
  /* generated.vhdl:5697:9  */
  sync2 ensync (
    .clk(clk),
    .rst(rst),
    .i(en),
    .o(ensync_o));
  /* generated.vhdl:5706:9  */
  registeruartif i_registeruartif (
    .clk(clk),
    .rst(rst),
    .rx_av(rx_0_av),
    .rx_o(rx_0_o),
    .tx_rdy(tx_0_rdy),
    .exo(exo),
    .rx_ack(i_registeruartif_rx_ack),
    .tx_en(i_registeruartif_tx_en),
    .tx_i(i_registeruartif_tx_i),
    .exc(i_registeruartif_exc),
    .exa(i_registeruartif_exa),
    .exi(i_registeruartif_exi));
  /* generated.vhdl:5723:9  */
  uartif uartif (
    .clk(clk),
    .rst(rst),
    .ticks(ticks),
    .rx(rx),
    .rx_ack(rx_ack),
    .tx_en(tx_en),
    .tx_i(tx_i),
    .tx(uartif_tx),
    .rx_av(uartif_rx_av),
    .rx_o(uartif_rx_o),
    .tx_fin(uartif_tx_fin),
    .tx_rdy(uartif_tx_rdy));
  /* generated.vhdl:5739:9  */
  uartifmuxif i_uartmuxif (
    .sel(ens),
    .rx_av(rx_av),
    .rx_o(rx_o),
    .tx_fin(tx_fin),
    .tx_rdy(tx_rdy),
    .rx_0_ack(rx_0_ack),
    .tx_0_en(tx_0_en),
    .tx_0_i(tx_0_i),
    .rx_1_ack(rx_1_ack),
    .tx_1_en(tx_1_en),
    .tx_1_i(tx_1_i),
    .rx_ack(i_uartmuxif_rx_ack),
    .tx_en(i_uartmuxif_tx_en),
    .tx_i(i_uartmuxif_tx_i),
    .rx_0_av(i_uartmuxif_rx_0_av),
    .rx_0_o(i_uartmuxif_rx_0_o),
    .tx_0_fin(),
    .tx_0_rdy(i_uartmuxif_tx_0_rdy),
    .rx_1_av(i_uartmuxif_rx_1_av),
    .rx_1_o(i_uartmuxif_rx_1_o),
    .tx_1_fin(i_uartmuxif_tx_1_fin),
    .tx_1_rdy(i_uartmuxif_tx_1_rdy));
  /* generated.vhdl:5766:9  */
  toplevel i_toplevel (
    .clk(clk),
    .rst(rst),
    .en(ens),
    .dmi(dmi),
    .exc(exc),
    .exa(exa),
    .exi(exi),
    .mmoi(mmoi),
    .muoi(muoi),
    .ms0o0(ms0o0),
    .ms0o1(ms0o1),
    .ms1o0(ms1o0),
    .ms1o1(ms1o1),
    .ss0o0(ss0o0),
    .ss0o1(ss0o1),
    .ss1o0(ss1o0),
    .ss1o1(ss1o1),
    .o(i_toplevel_o),
    .doe(i_toplevel_doe),
    .dmo(i_toplevel_dmo),
    .exo(i_toplevel_exo),
    .mmoo(i_toplevel_mmoo),
    .muoo(i_toplevel_muoo),
    .ms0w0(i_toplevel_ms0w0),
    .ms0a0(i_toplevel_ms0a0),
    .ms0i0(i_toplevel_ms0i0),
    .ms0w1(i_toplevel_ms0w1),
    .ms0a1(i_toplevel_ms0a1),
    .ms0i1(i_toplevel_ms0i1),
    .ms1w0(i_toplevel_ms1w0),
    .ms1a0(i_toplevel_ms1a0),
    .ms1i0(i_toplevel_ms1i0),
    .ms1w1(i_toplevel_ms1w1),
    .ms1a1(i_toplevel_ms1a1),
    .ms1i1(i_toplevel_ms1i1),
    .ss0w0(i_toplevel_ss0w0),
    .ss0a0(i_toplevel_ss0a0),
    .ss0i0(i_toplevel_ss0i0),
    .ss0w1(i_toplevel_ss0w1),
    .ss0a1(i_toplevel_ss0a1),
    .ss0i1(i_toplevel_ss0i1),
    .ss1w0(i_toplevel_ss1w0),
    .ss1a0(i_toplevel_ss1a0),
    .ss1i0(i_toplevel_ss1i0),
    .ss1w1(i_toplevel_ss1w1),
    .ss1a1(i_toplevel_ss1a1),
    .ss1i1(i_toplevel_ss1i1));
  /* generated.vhdl:5819:13  */
  mmuartif mm_uart (
    .clk(clk),
    .rst(rst),
    .rx_av(rx_1_av),
    .rx_o(rx_1_o),
    .tx_rdy(tx_1_rdy),
    .tx_fin(tx_1_fin),
    .mmmu(uart_mmmu),
    .mmmo(uart_mmmo),
    .msui(n167_o),
    .mmmc(uart_mmmc),
    .mmuc(uart_mmuc),
    .rx_ack(mm_uart_rx_ack),
    .ux_ticks(mm_uart_ux_ticks),
    .tx_en(mm_uart_tx_en),
    .tx_i(mm_uart_tx_i),
    .mmstp(mm_uart_mmstp),
    .mustp(mm_uart_mustp),
    .mmsu(mm_uart_mmsu),
    .mmmi(mm_uart_mmmi));
  /* generated.vhdl:5839:37  */
  assign n167_o = muoo[7]; // extract
  /* generated.vhdl:5842:42  */
  assign n169_o = {uart_mmstp, 2'b00};
  /* generated.vhdl:5842:49  */
  assign n171_o = {n169_o, 4'b0000};
  /* generated.vhdl:5848:30  */
  assign n172_o = mmoo[207:200]; // extract
  /* generated.vhdl:5849:30  */
  assign n173_o = muoo[6]; // extract
  /* generated.vhdl:5852:37  */
  assign n174_o = mmoo[143:136]; // extract
  /* generated.vhdl:5852:37  */
  assign n175_o = mmoo[135:128]; // extract
  /* generated.vhdl:5852:37  */
  assign n176_o = mmoo[71:64]; // extract
  /* generated.vhdl:5855:33  */
  assign n177_o = muoo[23:14]; // extract
  /* generated.vhdl:5855:26  */
  assign n178_o = |(n177_o);
  /* generated.vhdl:5858:26  */
  assign n179_o = mmoo[127:120]; // extract
  /* generated.vhdl:5859:26  */
  assign n180_o = mmoo[119:112]; // extract
  /* generated.vhdl:5860:26  */
  assign n181_o = muoo[16]; // extract
  /* generated.vhdl:5867:13  */
  gpsmiif gpsmiif (
    .clk(clk),
    .rst(rst),
    .gpsmi_mm_i(n182_o),
    .gpsmi_mm_u(n183_o),
    .gpsmi_i(gpsmi_i),
    .gpsmi_mm_o(gpsmiif_gpsmi_mm_o),
    .gpsmi_mm_n(gpsmiif_gpsmi_mm_n),
    .gpsmi_o(gpsmiif_gpsmi_o));
  /* generated.vhdl:5871:39  */
  assign n182_o = mmoo[191:144]; // extract
  /* generated.vhdl:5872:39  */
  assign n183_o = muoo[13:8]; // extract
  assign n187_o = {n174_o, n175_o, n176_o};
  assign n192_o = {gpsmiif_gpsmi_mm_o, 8'bZ, uart_mmmi, 80'bZ, t3_mq, 88'bZ, n171_o, 8'bZ};
  assign n197_o = {1'bZ, uart_mustp, 11'bZ, t3_mu, 10'bZ, uart_mmsu, 1'bZ, gpsmiif_gpsmi_mm_n};
endmodule

module t3_harness
  (input  clk,
   input  rst_n,
   input  [7:0] ui_in,
   input  [7:0] uio_in,
   input  [7:0] t3_q,
   input  t3ps,
   input  [7:0] ms0o0,
   input  [7:0] ms0o1,
   input  [7:0] ms1o0,
   input  [7:0] ms1o1,
   input  [7:0] ss0o0,
   input  [7:0] ss0o1,
   input  [7:0] ss1o0,
   input  [7:0] ss1o1,
   output [7:0] uo_out,
   output [7:0] uio_out,
   output [7:0] uio_oe,
   output [7:0] t3_a,
   output [7:0] t3_b,
   output t3pm,
   output ms0w0,
   output [6:0] ms0a0,
   output [7:0] ms0i0,
   output ms0w1,
   output [6:0] ms0a1,
   output [7:0] ms0i1,
   output ms1w0,
   output [6:0] ms1a0,
   output [7:0] ms1i0,
   output ms1w1,
   output [6:0] ms1a1,
   output [7:0] ms1i1,
   output ss0w0,
   output [6:0] ss0a0,
   output [7:0] ss0i0,
   output ss0w1,
   output [6:0] ss0a1,
   output [7:0] ss0i1,
   output ss1w0,
   output [6:0] ss1a0,
   output [7:0] ss1i0,
   output ss1w1,
   output [6:0] ss1a1,
   output [7:0] ss1i1);
  wire rst;
  wire [1:0] o;
  wire en;
  wire tx;
  wire rx;
  wire [5:0] pin_o;
  wire [5:0] pin_i;
  wire [7:0] doe;
  wire [7:0] dmo;
  wire [7:0] dmi;
  wire [7:0] t3_ma;
  wire [7:0] t3_mb;
  wire t3_mp;
  wire [7:0] t3_mq;
  wire t3_mu;
  wire [1:0] asic_o;
  wire [7:0] asic_doe;
  wire [7:0] asic_dmo;
  wire [5:0] asic_gpsmi_o;
  wire asic_tx;
  wire [7:0] asic_t3_ma;
  wire [7:0] asic_t3_mb;
  wire asic_t3_mp;
  wire asic_ms0w0;
  wire [6:0] asic_ms0a0;
  wire [7:0] asic_ms0i0;
  wire asic_ms0w1;
  wire [6:0] asic_ms0a1;
  wire [7:0] asic_ms0i1;
  wire asic_ms1w0;
  wire [6:0] asic_ms1a0;
  wire [7:0] asic_ms1i0;
  wire asic_ms1w1;
  wire [6:0] asic_ms1a1;
  wire [7:0] asic_ms1i1;
  wire asic_ss0w0;
  wire [6:0] asic_ss0a0;
  wire [7:0] asic_ss0i0;
  wire asic_ss0w1;
  wire [6:0] asic_ss0a1;
  wire [7:0] asic_ss0i1;
  wire asic_ss1w0;
  wire [6:0] asic_ss1a0;
  wire [7:0] asic_ss1i0;
  wire asic_ss1w1;
  wire [6:0] asic_ss1a1;
  wire [7:0] asic_ss1i1;
  wire [7:0] t3if_mq;
  wire t3if_mu;
  wire [7:0] t3if_sx;
  wire [7:0] t3if_sa;
  wire [7:0] t3if_sb;
  wire t3if_mh;
  wire n67_o;
  wire [6:0] n68_o;
  wire n69_o;
  wire [7:0] n70_o;
  wire n71_o;
  wire [5:0] n72_o;
  wire n73_o;
  assign uo_out = n70_o; //(module output)
  assign uio_out = dmo; //(module output)
  assign uio_oe = doe; //(module output)
  assign t3_a = t3if_sa; //(module output)
  assign t3_b = t3if_sb; //(module output)
  assign t3pm = t3if_mh; //(module output)
  assign ms0w0 = asic_ms0w0; //(module output)
  assign ms0a0 = asic_ms0a0; //(module output)
  assign ms0i0 = asic_ms0i0; //(module output)
  assign ms0w1 = asic_ms0w1; //(module output)
  assign ms0a1 = asic_ms0a1; //(module output)
  assign ms0i1 = asic_ms0i1; //(module output)
  assign ms1w0 = asic_ms1w0; //(module output)
  assign ms1a0 = asic_ms1a0; //(module output)
  assign ms1i0 = asic_ms1i0; //(module output)
  assign ms1w1 = asic_ms1w1; //(module output)
  assign ms1a1 = asic_ms1a1; //(module output)
  assign ms1i1 = asic_ms1i1; //(module output)
  assign ss0w0 = asic_ss0w0; //(module output)
  assign ss0a0 = asic_ss0a0; //(module output)
  assign ss0i0 = asic_ss0i0; //(module output)
  assign ss0w1 = asic_ss0w1; //(module output)
  assign ss0a1 = asic_ss0a1; //(module output)
  assign ss0i1 = asic_ss0i1; //(module output)
  assign ss1w0 = asic_ss1w0; //(module output)
  assign ss1a0 = asic_ss1a0; //(module output)
  assign ss1i0 = asic_ss1i0; //(module output)
  assign ss1w1 = asic_ss1w1; //(module output)
  assign ss1a1 = asic_ss1a1; //(module output)
  assign ss1i1 = asic_ss1i1; //(module output)
  /* generated.vhdl:5449:12  */
  assign rst = n67_o; // (signal)
  /* generated.vhdl:5450:12  */
  assign o = asic_o; // (signal)
  /* generated.vhdl:5451:12  */
  assign en = n73_o; // (signal)
  /* generated.vhdl:5453:12  */
  assign tx = asic_tx; // (signal)
  /* generated.vhdl:5454:12  */
  assign rx = n71_o; // (signal)
  /* generated.vhdl:5456:12  */
  assign pin_o = asic_gpsmi_o; // (signal)
  /* generated.vhdl:5457:12  */
  assign pin_i = n72_o; // (signal)
  /* generated.vhdl:5459:12  */
  assign doe = asic_doe; // (signal)
  /* generated.vhdl:5460:12  */
  assign dmo = asic_dmo; // (signal)
  /* generated.vhdl:5461:12  */
  assign dmi = uio_in; // (signal)
  /* generated.vhdl:5463:12  */
  assign t3_ma = asic_t3_ma; // (signal)
  /* generated.vhdl:5464:12  */
  assign t3_mb = asic_t3_mb; // (signal)
  /* generated.vhdl:5465:12  */
  assign t3_mp = asic_t3_mp; // (signal)
  /* generated.vhdl:5466:12  */
  assign t3_mq = t3if_mq; // (signal)
  /* generated.vhdl:5467:12  */
  assign t3_mu = t3if_mu; // (signal)
  /* generated.vhdl:5471:5  */
  asic_harness asic (
    .clk(clk),
    .rst(rst),
    .en(en),
    .dmi(dmi),
    .gpsmi_i(pin_i),
    .rx(rx),
    .t3_mq(t3_mq),
    .t3_mu(t3_mu),
    .ms0o0(ms0o0),
    .ms0o1(ms0o1),
    .ms1o0(ms1o0),
    .ms1o1(ms1o1),
    .ss0o0(ss0o0),
    .ss0o1(ss0o1),
    .ss1o0(ss1o0),
    .ss1o1(ss1o1),
    .o(asic_o),
    .doe(asic_doe),
    .dmo(asic_dmo),
    .gpsmi_o(asic_gpsmi_o),
    .tx(asic_tx),
    .t3_ma(asic_t3_ma),
    .t3_mb(asic_t3_mb),
    .t3_mp(asic_t3_mp),
    .ms0w0(asic_ms0w0),
    .ms0a0(asic_ms0a0),
    .ms0i0(asic_ms0i0),
    .ms0w1(asic_ms0w1),
    .ms0a1(asic_ms0a1),
    .ms0i1(asic_ms0i1),
    .ms1w0(asic_ms1w0),
    .ms1a0(asic_ms1a0),
    .ms1i0(asic_ms1i0),
    .ms1w1(asic_ms1w1),
    .ms1a1(asic_ms1a1),
    .ms1i1(asic_ms1i1),
    .ss0w0(asic_ss0w0),
    .ss0a0(asic_ss0a0),
    .ss0i0(asic_ss0i0),
    .ss0w1(asic_ss0w1),
    .ss0a1(asic_ss0a1),
    .ss0i1(asic_ss0i1),
    .ss1w0(asic_ss1w0),
    .ss1a0(asic_ss1a0),
    .ss1i0(asic_ss1i0),
    .ss1w1(asic_ss1w1),
    .ss1a1(asic_ss1a1),
    .ss1i1(asic_ss1i1));
  /* generated.vhdl:5523:5  */
  t3handshakeif t3if (
    .clk(clk),
    .rst(rst),
    .ma(t3_ma),
    .mb(t3_mb),
    .mp(t3_mp),
    .sq(t3_q),
    .sh(t3ps),
    .mq(t3if_mq),
    .mu(t3if_mu),
    .sx(),
    .sa(t3if_sa),
    .sb(t3if_sb),
    .mh(t3if_mh));
  /* generated.vhdl:5539:12  */
  assign n67_o = ~rst_n;
  /* generated.vhdl:5541:18  */
  assign n68_o = {tx, pin_o};
  /* generated.vhdl:5541:41  */
  assign n69_o = |(o);
  /* generated.vhdl:5541:38  */
  assign n70_o = {n68_o, n69_o};
  /* generated.vhdl:5542:16  */
  assign n71_o = ui_in[7]; // extract
  /* generated.vhdl:5544:19  */
  assign n72_o = ui_in[6:1]; // extract
  /* generated.vhdl:5546:16  */
  assign n73_o = ui_in[0]; // extract
endmodule

