module alu (
  input  wire         clk,
  input  wire         rst,

  input  wire [27:0]  alu_op,     // 扩展的 ALU 控制信号
  input  wire [31:0]  alu_src1,
  input  wire [31:0]  alu_src2,

  // 除法握手控制（用于流水线控制）
  output wire          div_ready,   // 除法结果有效
  input  wire          div_start,   // 外部发起除法指令执行

  output wire [31:0]  alu_result
);

  //--------------------------------------
  // 操作码定义
  //--------------------------------------
  wire op_add, op_sub, op_slt, op_sltu, op_and, op_nor, op_or, op_xor;
  wire op_sll, op_srl, op_sra, op_lui;
  wire op_slti, op_sltui, op_andi, op_ori, op_xori, op_pcaddu12i;
  wire op_mul_w, op_mulh_w, op_mulh_wu;
  wire op_div_w, op_mod_w, op_div_wu, op_mod_wu;

  assign op_add       = alu_op[ 0];
  assign op_sub       = alu_op[ 1];
  assign op_slt       = alu_op[ 2];
  assign op_sltu      = alu_op[ 3];
  assign op_and       = alu_op[ 4];
  assign op_nor       = alu_op[ 5];
  assign op_or        = alu_op[ 6];
  assign op_xor       = alu_op[ 7];
  assign op_sll       = alu_op[ 8];
  assign op_srl       = alu_op[ 9];
  assign op_sra       = alu_op[10];
  assign op_lui       = alu_op[11];
  assign op_slti      = alu_op[12];
  assign op_sltui     = alu_op[13];
  assign op_andi      = alu_op[14];
  assign op_ori       = alu_op[15];
  assign op_xori      = alu_op[16];
  assign op_pcaddu12i = alu_op[17];
  assign op_mul_w     = alu_op[18];
  assign op_mulh_w    = alu_op[19];
  assign op_mulh_wu   = alu_op[20];
  assign op_div_w     = alu_op[21];
  assign op_mod_w     = alu_op[22];
  assign op_div_wu    = alu_op[23];
  assign op_mod_wu    = alu_op[24];

  //--------------------------------------
  // 通用 ALU 部分
  //--------------------------------------
  wire [31:0] adder_result, slt_result, sltu_result;
  wire [31:0] and_result, nor_result, or_result, xor_result, lui_result;
  wire [31:0] sll_result, sr_result, pcaddu12i_result;

  // 加减法
  wire [31:0] adder_a = alu_src1;
  wire [31:0] adder_b = (op_sub | op_slt | op_sltu | op_slti | op_sltui) ? ~alu_src2 : alu_src2;
  wire        adder_cin = (op_sub | op_slt | op_sltu | op_slti | op_sltui);
  wire [32:0] adder_tmp = {1'b0, adder_a} + {1'b0, adder_b} + adder_cin;
  assign adder_result = adder_tmp[31:0];
  wire adder_cout = adder_tmp[32];

  // 比较
  assign slt_result[31:1] = 31'b0;
  assign slt_result[0] = (alu_src1[31] & ~alu_src2[31]) |
                         ((alu_src1[31] ~^ alu_src2[31]) & adder_result[31]);
  assign sltu_result[31:1] = 31'b0;
  assign sltu_result[0] = ~adder_cout;

  // 逻辑运算
  assign and_result = alu_src1 & alu_src2;
  assign or_result  = alu_src1 | alu_src2;
  assign nor_result = ~or_result;
  assign xor_result = alu_src1 ^ alu_src2;
  assign lui_result = alu_src2;

  // 移位
  assign sll_result = alu_src1 << alu_src2[4:0];
  wire [63:0] sr64_result = {{32{op_sra & alu_src1[31]}}, alu_src1} >> alu_src2[4:0];
  assign sr_result = sr64_result[31:0];

  // PCADDU12I
  assign pcaddu12i_result = alu_src1 + alu_src2;

  //--------------------------------------
  // 统一 33 位乘法器
  //--------------------------------------
  wire mul_signed = op_mul_w | op_mulh_w;
  wire signed [32:0] mul_a = {mul_signed ? alu_src1[31] : 1'b0, alu_src1};
  wire signed [32:0] mul_b = {mul_signed ? alu_src2[31] : 1'b0, alu_src2};
  wire signed [65:0] mul_full = mul_a * mul_b;

  wire [31:0] mul_w_result   = mul_full[31:0];
  wire [31:0] mulh_w_result  = mul_full[63:32];
  wire [31:0] mulh_wu_result = mul_full[63:32];

  //--------------------------------------
  // 除法器（Vivado Divider Generator IP）
  //--------------------------------------
  // 控制信号
  wire is_div_signed = op_div_w | op_mod_w;
  reg last_div_start;
  always @(posedge clk) begin
    if (rst) begin
        last_div_start <= 1'b0;
    end
    else begin
        last_div_start <= div_start;
    end
  end
  wire div_signed_divident_tready;
  wire div_signed_divisor_tready;
  wire div_unsigned_divident_tready;  
  wire div_unsigned_divisor_tready;
  wire div_valid =  (is_div_signed ? (div_signed_divident_tready & div_signed_divisor_tready)
                                        : (div_unsigned_divident_tready & div_unsigned_divisor_tready));
  reg div_new;
  always @(posedge clk) begin
    if (rst) begin
        div_new <= 1'b0;
    end
    else if (div_start & div_valid) begin
        div_new <= 1'b1;
    end
    else if (div_start) begin
        div_new <= div_new;
    end
    else div_new<=1'b0;
  end
  wire div_en = op_div_w | op_mod_w | op_div_wu | op_mod_wu;
  
  // IP输出
  wire [63:0] dout_signed, dout_unsigned;
  wire dout_valid_signed, dout_valid_unsigned;

  // 实例化两个除法 IP
  div_signed_ip u_div_signed (
      .aclk(clk),
      .s_axis_dividend_tvalid(!div_new &div_start & is_div_signed),
      .s_axis_dividend_tready(div_signed_divident_tready),
      .s_axis_dividend_tdata(alu_src1),
      .s_axis_divisor_tvalid(!div_new &div_start & is_div_signed),
      .s_axis_divisor_tready(div_signed_divisor_tready),
      .s_axis_divisor_tdata(alu_src2),
      .m_axis_dout_tvalid(dout_valid_signed),
      .m_axis_dout_tdata(dout_signed)
  );

  div_unsigned_ip u_div_unsigned (
      .aclk(clk),
      .s_axis_dividend_tvalid(!div_new &div_start & ~is_div_signed),
      .s_axis_dividend_tready(div_unsigned_divident_tready),
      .s_axis_dividend_tdata(alu_src1),
      .s_axis_divisor_tvalid(!div_new &div_start & ~is_div_signed),
      .s_axis_divisor_tready(div_unsigned_divisor_tready),
      .s_axis_divisor_tdata(alu_src2),
      .m_axis_dout_tvalid(dout_valid_unsigned),
      .m_axis_dout_tdata(dout_unsigned)
  );

  // 输出结果
  wire [31:0] div_quotient_signed   = dout_signed[63:32];
  wire [31:0] div_remainder_signed  = dout_signed[31:0];
  wire [31:0] div_quotient_unsigned = dout_unsigned[63:32];
  wire [31:0] div_remainder_unsigned= dout_unsigned[31:0];

  // 选择最终结果
  wire [31:0] div_result = is_div_signed ? div_quotient_signed : div_quotient_unsigned;
  wire [31:0] mod_result = is_div_signed ? div_remainder_signed : div_remainder_unsigned;

  // 除法完成信号
  assign div_ready = is_div_signed ? dout_valid_signed : dout_valid_unsigned;

  //--------------------------------------
  // 结果选择
  //--------------------------------------
  assign alu_result =
      ({32{op_add|op_sub}}     & adder_result)
    | ({32{op_slt|op_slti}}    & slt_result)
    | ({32{op_sltu|op_sltui}}  & sltu_result)
    | ({32{op_and|op_andi}}    & and_result)
    | ({32{op_or|op_ori}}      & or_result)
    | ({32{op_xor|op_xori}}    & xor_result)
    | ({32{op_nor}}            & nor_result)
    | ({32{op_lui}}            & lui_result)
    | ({32{op_sll}}            & sll_result)
    | ({32{op_srl|op_sra}}     & sr_result)
    | ({32{op_pcaddu12i}}      & pcaddu12i_result)
    | ({32{op_mul_w}}          & mul_w_result)
    | ({32{op_mulh_w}}         & mulh_w_result)
    | ({32{op_mulh_wu}}        & mulh_wu_result)
    | ({32{op_div_w|op_div_wu}}& div_result)
    | ({32{op_mod_w|op_mod_wu}}& mod_result);

endmodule
