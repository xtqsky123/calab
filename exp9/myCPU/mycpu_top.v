module mycpu_top(
    input  wire        clk,
    input  wire        resetn,
    // inst sram interface
    output wire        inst_sram_en,
    output wire [3:0]  inst_sram_we,
    output wire [31:0] inst_sram_addr,
    output wire [31:0] inst_sram_wdata,
    input  wire [31:0] inst_sram_rdata,
    // data sram interface
    output wire        data_sram_en,
    output wire [3:0]  data_sram_we,
    output wire [31:0] data_sram_addr,
    output wire [31:0] data_sram_wdata,
    input  wire [31:0] data_sram_rdata,
    // trace debug interface
    output wire [31:0] debug_wb_pc,
    output wire [ 3:0] debug_wb_rf_we,
    output wire [ 4:0] debug_wb_rf_wnum,
    output wire [31:0] debug_wb_rf_wdata
);

//==========================================================
// reset logic
//==========================================================
reg reset;
always @(posedge clk) reset <= ~resetn;

reg valid;
always @(posedge clk) begin
    if (reset) valid <= 1'b0;
    else       valid <= 1'b1;
end

//==========================================================
// IF stage
//==========================================================
reg  [31:0] pc;
wire [31:0] seq_pc;
wire [31:0] nextpc;
wire [31:0] inst;

assign seq_pc = pc + 32'h4;
assign nextpc = br_taken ? br_target : seq_pc;

always @(posedge clk) begin
    if (reset) pc <= 32'h1bfffffc;
    else if (stall) pc <= pc;        // freeze PC while stalling
    else       pc <= nextpc;
end

assign inst_sram_en    = (stall) ? 1'b0: 1'b1;
assign inst_sram_we    = 4'b0000;
assign inst_sram_addr  = nextpc;
assign inst_sram_wdata = 32'b0;

assign inst            = inst_sram_rdata;

//==========================================================
// IF/ID pipeline register
//==========================================================
reg [31:0] IF_ID_pc;
reg [31:0] IF_ID_inst;
always @(posedge clk) begin
    if (reset) begin
        IF_ID_pc   <= 32'b0;
        IF_ID_inst <= 32'b0;
    end else if (stall) begin
        IF_ID_pc   <= IF_ID_pc;   // freeze
        IF_ID_inst <= IF_ID_inst;
    end else if (flush) begin
        IF_ID_pc   <= 32'b0;
        IF_ID_inst <= 32'b0;
    end else begin
        IF_ID_pc   <= pc;
        IF_ID_inst <= (pc==32'h1bfffffc)?0:inst;
    end
end

//==========================================================
// ID stage (decode)
//==========================================================
wire [31:0] id_pc   = IF_ID_pc;
wire [31:0] id_inst = IF_ID_inst;

// instruction fields
wire [ 5:0] op_31_26 = id_inst[31:26];
wire [ 3:0] op_25_22 = id_inst[25:22];
wire [ 1:0] op_21_20 = id_inst[21:20];
wire [ 4:0] op_19_15 = id_inst[19:15];
wire [ 4:0] rd       = id_inst[ 4: 0];
wire [ 4:0] rj       = id_inst[ 9: 5];
wire [ 4:0] rk       = id_inst[14:10];
wire [11:0] i12      = id_inst[21:10];
wire [19:0] i20      = id_inst[24: 5];
wire [15:0] i16      = id_inst[25:10];
wire [25:0] i26      = {id_inst[ 9: 0], id_inst[25:10]};

// decoder
wire [63:0] op_31_26_d;
wire [15:0] op_25_22_d;
wire [ 3:0] op_21_20_d;
wire [31:0] op_19_15_d;

decoder_6_64 u_dec0(.in(op_31_26), .out(op_31_26_d));
decoder_4_16 u_dec1(.in(op_25_22), .out(op_25_22_d));
decoder_2_4  u_dec2(.in(op_21_20), .out(op_21_20_d));
decoder_5_32 u_dec3(.in(op_19_15), .out(op_19_15_d));

// instruction decode
wire inst_add_w, inst_sub_w, inst_slt, inst_sltu, inst_nor, inst_and, inst_or, inst_xor;
wire inst_slli_w, inst_srli_w, inst_srai_w, inst_addi_w, inst_ld_w, inst_st_w;
wire inst_jirl, inst_b, inst_bl, inst_beq, inst_bne, inst_lu12i_w;

assign inst_add_w  = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h00];
assign inst_sub_w  = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h02];
assign inst_slt    = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h04];
assign inst_sltu   = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h05];
assign inst_nor    = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h08];
assign inst_and    = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h09];
assign inst_or     = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h0a];
assign inst_xor    = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h0b];
assign inst_slli_w = op_31_26_d[6'h00] & op_25_22_d[4'h1] & op_21_20_d[2'h0] & op_19_15_d[5'h01];
assign inst_srli_w = op_31_26_d[6'h00] & op_25_22_d[4'h1] & op_21_20_d[2'h0] & op_19_15_d[5'h09];
assign inst_srai_w = op_31_26_d[6'h00] & op_25_22_d[4'h1] & op_21_20_d[2'h0] & op_19_15_d[5'h11];
assign inst_addi_w = op_31_26_d[6'h00] & op_25_22_d[4'ha];
assign inst_ld_w   = op_31_26_d[6'h0a] & op_25_22_d[4'h2];
assign inst_st_w   = op_31_26_d[6'h0a] & op_25_22_d[4'h6];
assign inst_jirl   = op_31_26_d[6'h13];
assign inst_b      = op_31_26_d[6'h14];
assign inst_bl     = op_31_26_d[6'h15];
assign inst_beq    = op_31_26_d[6'h16];
assign inst_bne    = op_31_26_d[6'h17];
assign inst_lu12i_w= op_31_26_d[6'h05] & ~id_inst[25];

// ALU op
wire [11:0] alu_op;
assign alu_op[ 0] = inst_add_w | inst_addi_w | inst_ld_w | inst_st_w | inst_jirl | inst_bl;
assign alu_op[ 1] = inst_sub_w;
assign alu_op[ 2] = inst_slt;
assign alu_op[ 3] = inst_sltu;
assign alu_op[ 4] = inst_and;
assign alu_op[ 5] = inst_nor;
assign alu_op[ 6] = inst_or;
assign alu_op[ 7] = inst_xor;
assign alu_op[ 8] = inst_slli_w;
assign alu_op[ 9] = inst_srli_w;
assign alu_op[10] = inst_srai_w;
assign alu_op[11] = inst_lu12i_w;

// immediate
wire need_si12 = inst_addi_w | inst_ld_w | inst_st_w;
wire need_si20 = inst_lu12i_w;
wire src1_is_pc = inst_jirl | inst_bl | inst_b | inst_beq | inst_bne;
wire src2_is_4 = inst_jirl | inst_bl;
wire src2_is_imm   = inst_slli_w |
                       inst_srli_w |
                       inst_srai_w |
                       inst_addi_w |
                       inst_ld_w   |
                       inst_st_w   |
                       inst_lu12i_w|
                       inst_jirl   |
                       inst_bl     ;
wire [31:0] imm = src2_is_4 ? 32'h4 :
                  need_si20 ? {i20[19:0], 12'b0} :
                              {{20{i12[11]}}, i12[11:0]} ;

// regfile
wire [4:0] rf_raddr1 = rj;
wire [4:0] rf_raddr2 = (inst_beq | inst_bne | inst_st_w) ? rd : rk;
wire [31:0] rf_rdata1;
wire [31:0] rf_rdata2;

wire rf_we    = MEM_WB_gr_we && valid;
wire [4:0] rf_waddr = MEM_WB_dest;
wire [31:0] rf_wdata = MEM_WB_final_result;

regfile u_regfile(
    .clk(clk),
    .raddr1(rf_raddr1), .rdata1(rf_rdata1),
    .raddr2(rf_raddr2), .rdata2(rf_rdata2),
    .we(rf_we), .waddr(rf_waddr), .wdata(rf_wdata)
);

//==========================================================
// Hazard detection & stall logic
//==========================================================
wire id_uses_rj  = 1'b1; // rj is generally used
wire id_uses_rkd = inst_add_w  |
                   inst_sub_w  |
                   inst_slt    |
                   inst_sltu   |
                   inst_nor    |
                   inst_and    |
                   inst_or     |
                   inst_xor    |
                   inst_beq    |
                   inst_bne    |
                   inst_st_w;


wire mem_hazard_rj  = (EX_MEM_gr_we && (EX_MEM_dest != 5'd0) && (EX_MEM_dest == rf_raddr1)); 
wire mem_hazard_rkd = (EX_MEM_gr_we && (EX_MEM_dest != 5'd0) && (EX_MEM_dest == rf_raddr2));

wire wb_hazard_rj  = (MEM_WB_gr_we && (MEM_WB_dest != 5'd0) && (MEM_WB_dest == rf_raddr1));
wire wb_hazard_rkd = (MEM_WB_gr_we && (MEM_WB_dest != 5'd0) && (MEM_WB_dest == rf_raddr2));

wire ex_hazard_rj  = (ID_EX_gr_we && (ID_EX_dest != 5'd0) && (ID_EX_dest == rf_raddr1));
wire ex_hazard_rkd = (ID_EX_gr_we && (ID_EX_dest != 5'd0) && (ID_EX_dest == rf_raddr2));

wire stall = ( (id_uses_rj  && ex_hazard_rj  && ID_EX_res_from_mem) ||
               (id_uses_rkd && ex_hazard_rkd && ID_EX_res_from_mem) );

wire forward_rj = id_uses_rj  && (ex_hazard_rj  || wb_hazard_rj  || mem_hazard_rj);
wire forward_rkd= id_uses_rkd && (ex_hazard_rkd || wb_hazard_rkd || mem_hazard_rkd);
wire [31:0] forward_rj_value = (!ID_EX_res_from_mem && ex_hazard_rj)  ? alu_result :
                          mem_hazard_rj ? EX_MEM_res_from_mem ? mem_result : EX_MEM_alu_result:
                          wb_hazard_rj  ? MEM_WB_final_result :
                         32'b0;
wire [31:0] forward_rkd_value= (!ID_EX_res_from_mem && ex_hazard_rkd) ? alu_result :
                          mem_hazard_rkd? EX_MEM_res_from_mem ? mem_result : EX_MEM_alu_result: 
                          wb_hazard_rkd ? MEM_WB_final_result : 
                          32'b0;   


wire [31:0] rj_value  = (forward_rj)? forward_rj_value: rf_rdata1;
wire [31:0] rkd_value = (forward_rkd)? forward_rkd_value: rf_rdata2;

// control
wire res_from_mem = inst_ld_w;
wire gr_we        = inst_add_w | inst_sub_w | inst_slt | inst_sltu | inst_nor | inst_and | inst_or | inst_xor |
                    inst_slli_w | inst_srli_w | inst_srai_w | inst_addi_w | inst_ld_w | inst_jirl | inst_bl | inst_lu12i_w;
wire mem_we       = inst_st_w;
wire [4:0] dest   = inst_bl ? 5'd1 : rd;

// branch decision
wire rj_eq_rd = (rj_value == rkd_value);
wire br_taken = (inst_beq && rj_eq_rd) |
                (inst_bne && !rj_eq_rd) |
                (inst_jirl | inst_bl | inst_b);

wire [31:0] br_target = (inst_beq ) ? (id_pc + {{14{i16[15]}}, i16[15:0], 2'b0}) :
                        (inst_bne) ? (id_pc+{{14{i16[15]}}, i16[15:0], 2'b0}):
                        (inst_bl | inst_b) ? (id_pc + {{ 4{i26[25]}}, i26[25:0], 2'b0}) :
                        (rj_value + {{  0}, i16[15:0], 2'b0});

wire flush = br_taken;  // flush when branch is taken



//==========================================================
// ID/EX pipeline register
//==========================================================
reg [31:0] ID_EX_pc, ID_EX_rj_value, ID_EX_rkd_value, ID_EX_alu_src2;
reg [11:0] ID_EX_alu_op;
reg [4:0]  ID_EX_dest;
reg        ID_EX_gr_we, ID_EX_mem_we, ID_EX_res_from_mem;

always @(posedge clk) begin
    if (reset) begin
        ID_EX_pc <= 0; ID_EX_rj_value <= 0; ID_EX_rkd_value <= 0; ID_EX_alu_src2 <= 0;
        ID_EX_alu_op <= 0; ID_EX_dest <= 0;
        ID_EX_gr_we <= 0; ID_EX_mem_we <= 0; ID_EX_res_from_mem <= 0;
    end else if (stall) begin
        // inject bubble
        ID_EX_pc <= 0; ID_EX_rj_value <= 0; ID_EX_rkd_value <= 0; ID_EX_alu_src2 <= 0;
        ID_EX_alu_op <= 0; ID_EX_dest <= 0;
        ID_EX_gr_we <= 0; ID_EX_mem_we <= 0; ID_EX_res_from_mem <= 0;
    end else begin
        ID_EX_pc <= id_pc;
        ID_EX_rj_value <= (src1_is_pc)? id_pc:rj_value;
        ID_EX_rkd_value <= rkd_value;
        ID_EX_alu_src2 <= (src2_is_imm)?imm :rkd_value;
        ID_EX_alu_op <= alu_op;
        ID_EX_dest <= dest;
        ID_EX_gr_we <= gr_we;
        ID_EX_mem_we <= mem_we;
        ID_EX_res_from_mem <= res_from_mem;
    end
end


//==========================================================
// EX stage
//==========================================================
wire [31:0] alu_src1 = ID_EX_rj_value;
wire [31:0] alu_src2 = ID_EX_alu_src2;
wire [31:0] alu_result;

alu u_alu(
    .alu_op(ID_EX_alu_op),
    .alu_src1(alu_src1),
    .alu_src2(alu_src2),
    .alu_result(alu_result)
);

//==========================================================
// EX/MEM pipeline register
//==========================================================
reg [31:0] EX_MEM_pc, EX_MEM_alu_result, EX_MEM_rkd_value;
reg [4:0]  EX_MEM_dest;
reg        EX_MEM_gr_we, EX_MEM_mem_we, EX_MEM_res_from_mem;

always @(posedge clk) begin
    if (reset) begin
        EX_MEM_pc <= 0; EX_MEM_alu_result <= 0; EX_MEM_rkd_value <= 0;
        EX_MEM_dest <= 0; EX_MEM_gr_we <= 0; EX_MEM_mem_we <= 0; EX_MEM_res_from_mem <= 0;
    end else begin
        EX_MEM_pc <= ID_EX_pc;
        EX_MEM_alu_result <= alu_result;
        EX_MEM_rkd_value <= ID_EX_rkd_value;
        EX_MEM_dest <= ID_EX_dest;
        EX_MEM_gr_we <= ID_EX_gr_we;
        EX_MEM_mem_we <= ID_EX_mem_we;
        EX_MEM_res_from_mem <= ID_EX_res_from_mem;
    end
end

//==========================================================
// MEM stage
//==========================================================
assign data_sram_en    = 1'b1;
assign data_sram_we    = (ID_EX_mem_we && valid) ? 4'b1111 : 4'b0000;
assign data_sram_addr  = alu_result;
assign data_sram_wdata = ID_EX_rkd_value;

wire [31:0] mem_result = data_sram_rdata;

//==========================================================
// MEM/WB pipeline register
//==========================================================
reg [31:0] MEM_WB_pc, MEM_WB_final_result;
reg [4:0]  MEM_WB_dest;
reg        MEM_WB_gr_we;

always @(posedge clk) begin
    if (reset) begin
        MEM_WB_pc <= 0; MEM_WB_final_result <= 0; MEM_WB_dest <= 0; MEM_WB_gr_we <= 0;
    end else begin
        MEM_WB_pc <= EX_MEM_pc;
        MEM_WB_final_result <= EX_MEM_res_from_mem ? mem_result : EX_MEM_alu_result;
        MEM_WB_dest <= EX_MEM_dest;
        MEM_WB_gr_we <= EX_MEM_gr_we;
    end
end

//==========================================================
// Debug interface
//==========================================================
assign debug_wb_pc       = MEM_WB_pc;
assign debug_wb_rf_we    = {4{MEM_WB_gr_we}};
assign debug_wb_rf_wnum  = MEM_WB_dest;
assign debug_wb_rf_wdata = MEM_WB_final_result;

endmodule
