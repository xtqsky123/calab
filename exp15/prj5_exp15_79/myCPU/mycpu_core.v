module mycpu_core(
    (*mark_debug = "true"*)input  wire        clk,
    (*mark_debug = "true"*)input  wire        resetn,
    // inst sram interface
    (*mark_debug = "true"*)output wire        inst_sram_req,
    (*mark_debug = "true"*)output wire        inst_sram_wr,
    (*mark_debug = "true"*)output wire [ 1:0] inst_sram_size,
    (*mark_debug = "true"*)output wire [ 3:0] inst_sram_wstrb,
    (*mark_debug = "true"*)output wire [31:0] inst_sram_addr,
    (*mark_debug = "true"*)output wire [31:0] inst_sram_wdata,
    (*mark_debug = "true"*)input  wire        inst_sram_addr_ok,
    (*mark_debug = "true"*)input  wire        inst_sram_data_ok,
    (*mark_debug = "true"*)input  wire [31:0] inst_sram_rdata,
    (*mark_debug = "true"*)input  wire [ 3:0] axi_arid,
    // data sram interface
    (*mark_debug = "true"*)output wire        data_sram_req,
    (*mark_debug = "true"*)output wire        data_sram_wr,
    (*mark_debug = "true"*)output wire [ 1:0] data_sram_size,
    (*mark_debug = "true"*)output wire [ 3:0] data_sram_wstrb,
    (*mark_debug = "true"*)output wire [31:0] data_sram_addr,
    (*mark_debug = "true"*)output wire [31:0] data_sram_wdata,
    (*mark_debug = "true"*)input  wire        data_sram_addr_ok,
    (*mark_debug = "true"*)input  wire        data_sram_data_ok,
    (*mark_debug = "true"*)input  wire [31:0] data_sram_rdata,
    // trace debug interface
    output wire [31:0] debug_wb_pc,
    output wire [ 3:0] debug_wb_rf_we,
    output wire [ 4:0] debug_wb_rf_wnum,
    output wire [31:0] debug_wb_rf_wdata
);
reg         reset;
always @(posedge clk) reset <= ~resetn;

wire [31:0] seq_pc;
wire [31:0] nextpc;
reg         flush;

(*mark_debug = "true"*)reg  [31:0] pc = 32'h1bfffffc;
(*mark_debug = "true"*)reg  [31:0] pc_IF;
(*mark_debug = "true"*)reg  [31:0] pc_ID;
(*mark_debug = "true"*)reg  [31:0] pc_EX;
(*mark_debug = "true"*)reg  [31:0] pc_MEM;
(*mark_debug = "true"*)reg  [31:0] pc_WB;

(*mark_debug = "true"*)reg  [31:0] inst_IF;
(*mark_debug = "true"*)reg  [31:0] inst_ID;
(*mark_debug = "true"*)reg  [31:0] inst_EX;

reg [3:0]   inst_arid_IF;
reg [3:0]   inst_arid_ID;

wire        inst_valid_ID;
wire        inst_valid_EX;

wire [ 5:0] op_31_26_ID;
wire [ 3:0] op_25_22_ID;
wire [ 1:0] op_21_20_ID;
wire [ 4:0] op_19_15_ID;

wire [63:0] op_31_26_d_ID;
wire [15:0] op_25_22_d_ID;
wire [ 3:0] op_21_20_d_ID;
wire [31:0] op_19_15_d_ID;

wire        inst_beq_ID;
wire        inst_bne_ID;
wire        inst_blt_ID;
wire        inst_bge_ID;
wire        inst_bltu_ID;
wire        inst_bgeu_ID;
wire        inst_st_b_ID;
wire        inst_st_h_ID;
wire        inst_st_w_ID;
wire        inst_b_ID;
wire        inst_bl_ID;
wire        inst_lu12i_w_ID;

wire        inst_csr_rd_ID;
wire        inst_csr_wr_ID;
wire        inst_csr_xchg_ID;
wire        inst_ertn_ID;
wire        inst_syscall_ID;
wire        inst_break_ID;
wire        inst_rdcntid_ID;
wire        inst_rdcntvl_w_ID;
wire        inst_rdcntvh_w_ID;

wire [ 4:0] rd;
wire [ 4:0] rj;
wire [ 4:0] rk;
wire        src_reg_is_rd;

wire [ 4:0] rf_raddr1;
wire [31:0] rf_rdata1;
wire [ 4:0] rf_raddr2;
wire [31:0] rf_rdata2;
wire        rf_we   ;
wire [ 4:0] rf_waddr;
wire [31:0] rf_wdata;

wire [ 5:0] op_31_26;
wire [ 3:0] op_25_22;
wire [ 1:0] op_21_20;
wire [ 4:0] op_19_15;

wire [63:0] op_31_26_d;
wire [15:0] op_25_22_d;
wire [ 3:0] op_21_20_d;
wire [31:0] op_19_15_d;

wire        inst_add_w;
wire        inst_sub_w;
wire        inst_slt;
wire        inst_sltu;
wire        inst_nor;
wire        inst_and;
wire        inst_or;
wire        inst_xor;
wire        inst_sll_w;
wire        inst_srl_w;
wire        inst_sra_w;
wire        inst_mul_w;
wire        inst_mulh_w;
wire        inst_mulh_wu;
wire        inst_div_w;
wire        inst_mod_w;
wire        inst_div_wu;
wire        inst_mod_wu;

wire        inst_slli_w;
wire        inst_srli_w;
wire        inst_srai_w;
wire        inst_slti;
wire        inst_sltui;
wire        inst_addi_w;
wire        inst_andi;
wire        inst_ori;
wire        inst_xori;

wire        inst_ld_b;
wire        inst_ld_h;
wire        inst_ld_w;
wire        inst_st_b;
wire        inst_st_h;
wire        inst_st_w;
wire        inst_ld_bu;  //0-expand
wire        inst_ld_hu;  //0-expand

wire        inst_jirl;
wire        inst_b;
wire        inst_bl;
wire        inst_beq;
wire        inst_bne;
wire        inst_blt;
wire        inst_bge;
wire        inst_bltu;
wire        inst_bgeu;

wire        inst_lu12i_w;
wire        inst_pcaddu12i;

wire        inst_csr_rd;
wire        inst_csr_wr;
wire        inst_csr_xchg;
wire        inst_ertn;
wire        inst_syscall;
wire        inst_break;
wire        inst_rdcntvl_w;
wire        inst_rdcntvh_w;
wire        inst_rdcntid;

wire [11:0] i12;
wire [15:0] i16;
wire [19:0] i20;
wire [25:0] i26;
wire [31:0] imm;
wire        need_ui5;
wire        need_si12;
wire        need_si16;
wire        need_si20;
wire        need_si26;

wire        read_r1;
wire        read_r2;
wire        read_reg;
wire        write_reg_EX;
wire [ 1:0] write_first;
wire        inst_ld_all;
wire        inst_st_all;
reg         forward_load_data1;
reg         forward_load_data2;
wire [ 1:0] csr_first;
wire        inst_csr_all;
reg         forward_csr_data1;
reg         forward_csr_data2;
wire        inst_timer;
wire [31:0] exe_result;

wire [31:0] alu_src1   ;
wire [31:0] alu_src2   ;
wire [31:0] alu_result ;
wire [24:0] alu_op;

wire        src2_is_4;
wire        load_op;
wire        src1_is_pc;
wire        src2_is_imm;
wire        dst_is_r1;
wire        rj_eq_rd;
wire        div_start;
wire        div_ready;

wire        br_taken;
wire [31:0] br_target;
wire [31:0] br_offs;
wire [31:0] jirl_offs;

reg  [31:0] rj_value_EX;
reg  [31:0] rkd_value_EX;
wire [4: 0] dest_EX;
wire        exception_in_EX;

wire [31:0] data_sram_choose_b;
wire [31:0] data_sram_choose_h;
wire [3:0]  data_sram_wstrb_b;
wire [3:0]  data_sram_wstrb_h;
wire [31:0] st_data;

reg         inst_ld_b_MEM;
reg         inst_ld_h_MEM;
reg         inst_ld_w_MEM;
reg         inst_ld_bu_MEM;
reg         inst_ld_hu_MEM;
reg         inst_rdcntid_MEM;

reg         inst_st_b_MEM;
reg         inst_st_h_MEM;
reg         inst_st_w_MEM;

reg         write_reg_MEM;
reg  [4: 0] dest_MEM;
reg  [31:0] exe_result_MEM;
wire [31:0] mem_result;
wire [31:0] csr_result;
wire        res_from_mem;
wire        write_into_mem;
wire        res_from_csr;
wire [31:0] final_result_MEM;

reg         inst_ertn_MEM;
reg         inst_csr_rd_MEM;
reg         inst_csr_wr_MEM;
reg         inst_csr_xchg_MEM;
reg  [31:0] rkd_value_MEM;
reg  [31:0] data_sram_addr_MEM;
reg  [31:0] csr_wmask;
wire        exception_flush;

wire        csr_re;
wire        csr_we;
reg  [13:0] csr_num;
wire [31:0] csr_rvalue;
wire [31:0] csr_wvalue;

wire        exception_valid;
wire [5:0]  ecode;
wire [8:0]  esubcode;
wire [31:0] pc_at_exception;
wire [31:0] badv_wr_data;
wire [31:0] eentry_addr_for_pc;
wire [31:0] era_addr_for_pc;

wire        excp_ADEF;  //取指地址 ?(preIF)
reg         excp_ADEF_IF;
reg         excp_ADEF_ID;
reg         excp_ADEF_EX;
reg         excp_ADEF_MEM;
wire        excp_ALE;   //地址非对 ?(EX)
reg         excp_ALE_MEM;
wire        excp_BRK;   //断点(EX)
reg         excp_BRK_MEM;
wire        excp_INE;   //指令不存 ?(EX)
reg         excp_INE_MEM;
wire        excp_SYS;   //系统调用(EX)
reg         excp_SYS_MEM;
wire        has_int;    //中断标志(ID)
reg         has_int_EX;
reg         has_int_MEM;

reg  [63:0] stable_cnt;

wire        IF_ready;
wire        IF_valid;
reg  [ 1:0] IF_working;
wire        ID_ready;
wire        ID_valid;
reg         ID_working;
wire        EX_ready;
wire        EX_valid;
reg         EX_working;
wire        MEM_ready;
wire        MEM_valid;
reg         MEM_working;
wire        WB_ready;
wire        WB_valid;
reg         WB_working;
reg         hold;

reg ID_ready_reg;
always @(posedge clk) begin
    if (reset) begin
        ID_ready_reg <= 1'b0;
    end
    else begin
        ID_ready_reg <= ID_ready;
    end
end

assign IF_ready = reset || (!(|IF_working)) && ID_ready_reg;//|| (IF_valid && ID_ready);
assign ID_ready = reset || (!ID_working)|| (ID_valid && EX_ready);
assign EX_ready = reset || (!EX_working)|| (EX_valid && MEM_ready);
assign MEM_ready = reset || (!MEM_working)|| (MEM_valid && WB_ready);
assign WB_ready = reset || (!WB_working)|| WB_valid;

reg inst_sram_data_ok_reg;
always @(posedge clk) begin
    if (reset) begin
        inst_sram_data_ok_reg <= 1'b0;
    end
    else if (inst_sram_data_ok && !(IF_valid && ID_ready)) begin
        inst_sram_data_ok_reg <= 1'b1;
    end
    else if (IF_valid && ID_ready) begin
        inst_sram_data_ok_reg <= 1'b0;
    end 
end

reg inst_sram_addr_ok_reg;
always @(posedge clk) begin
    if (reset) begin
        inst_sram_addr_ok_reg <= 1'b0;
    end
    else if (inst_sram_addr_ok && !(IF_valid && ID_ready)) begin
        inst_sram_addr_ok_reg <= 1'b1;
    end
    else if (IF_valid && ID_ready) begin
        inst_sram_addr_ok_reg <= 1'b0;
    end 
end

reg data_sram_data_ok_reg;
always @(posedge clk) begin
    if (reset) begin
        data_sram_data_ok_reg <= 1'b0;
    end
    else if (data_sram_data_ok && !(MEM_valid && WB_ready)) begin
        data_sram_data_ok_reg <= 1'b1;
    end
    else if (MEM_valid && WB_ready) begin
        data_sram_data_ok_reg <= 1'b0;
    end 
end


assign IF_valid = (|IF_working) && (inst_sram_req && inst_sram_addr_ok);
assign ID_valid = ID_working && (inst_sram_data_ok || inst_sram_data_ok_reg);
assign EX_valid = EX_working && (div_ready || ~div_start) && (~data_sram_req || data_sram_addr_ok);
assign MEM_valid = MEM_working && ((~res_from_mem)&&(~write_into_mem) || data_sram_data_ok || data_sram_data_ok_reg);
assign WB_valid = WB_working;

// always @(posedge clk) begin
//     if (reset) begin
//         IF_valid <= 1'b0;
//     end else if(|IF_working) begin
//         IF_valid <= inst_sram_addr_ok && inst_sram_data_ok;
//     end
// end

// always @(posedge clk) begin
//     if(reset) begin
//         ID_valid <= 1'b0;
//     end
//     else if (ID_ready) begin
//         ID_valid <= IF_valid;
//     end
// end

// always @(posedge clk) begin
//     if(reset) begin
//         EX_valid <= 1'b0;
//     end
//     else if (EX_ready) begin
//         EX_valid <= ID_valid;
//     end
// end

// always @(posedge clk) begin
//     if(reset) begin
//         MEM_valid <= 1'b0;
//     end
//     else if (MEM_ready) begin
//         MEM_valid <= EX_valid;
//     end
// end

// always @(posedge clk) begin
//     if(reset) begin
//         WB_valid <= 1'b0;
//     end
//     else if (WB_ready) begin
//         WB_valid <= MEM_valid;
//     end
// end

always @(posedge clk) begin
    if (reset) begin
        stable_cnt <= 64'b0;
    end
    else begin
        stable_cnt <= stable_cnt + 1;
    end
end

//IF
always @(posedge clk) begin
    if (reset) begin
        IF_working <= 2'b00;
    end
    else begin
        if (IF_ready) begin
            IF_working[0] <= 1'b1;  //send address
        end
        else if (inst_sram_addr_ok && ~br_taken && ~(exception_flush || exception_flush_reg)) begin
            IF_working[0] <= 1'b0;
        end
        else if(br_taken || exception_valid || (exception_flush || exception_flush_reg))begin
            IF_working[0] <= 1'b1;
        end
        if (IF_working[0] && inst_sram_addr_ok ) begin
            IF_working[1] <= 1'b1;  //get instruction
        end
        else if (inst_sram_data_ok) begin
            IF_working[1] <= 1'b0;
        end
    end
end

assign seq_pc = pc + 32'h4;
assign nextpc = (inst_sram_data_ok && exception_flush )?
                (exception_valid ? eentry_addr_for_pc :
                inst_ertn_MEM ? era_addr_for_pc : 32'b0) :
                (inst_sram_data_ok && exception_flush_reg) ?
                exception_br_reg  :
                br_taken ? br_target :
                seq_pc;

always @(posedge clk) begin
    if (reset) begin
        pc <= 32'h1bfffffc;     //trick: to make nextpc be 0x1c000000 during reset
    end
    else if ((IF_ready || br_taken || inst_sram_data_ok&&(exception_flush || exception_flush_reg)) && !reset) begin
        pc <= nextpc;
    end
end

assign excp_ADEF = (pc[1:0] != 2'b0);

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin  
        pc_IF <= 32'b0;
    end
    else if (IF_valid && ID_ready) begin
        pc_IF <= pc;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        excp_ADEF_IF <= 1'b0;
    end
    else if (IF_valid && EX_ready) begin
        excp_ADEF_IF <= excp_ADEF;
    end
end

//当流水线中因各种原因出现阻塞时保存最新取回的指令
always @(posedge clk) begin
    if (reset || br_taken || flush) begin
        inst_IF <= 32'b0;
        inst_arid_IF <= 4'b0;
    end
    else if (IF_valid) begin
        inst_IF <= inst_sram_rdata;        
        inst_arid_IF <= axi_arid;
    end
end

//判断跳转的后 ?拍拉高以冲掉已经取回来的错误指令
always @(posedge clk) begin
    if (reset) begin
        flush <= 1'b0;
    end
    else if (br_taken || (exception_flush || exception_flush_reg)) begin
        flush <= 1'b1;
    end
    else begin
        flush <= 1'b0;
    end
end

//从除法运算开始的第二拍至运算完成拉高
always @(posedge clk) begin
    if (reset) begin
        hold <= 1'b0;
    end
    else if (div_start && !div_ready) begin
        hold <= 1'b1;
    end
    else begin
        hold <= 1'b0;
    end
end


reg inst_req_get_ok;
always @(posedge clk) begin
    if (reset) begin
        inst_req_get_ok <= 1'b0;
    end
    else if((exception_flush || exception_flush_reg)&& inst_sram_data_ok || br_taken)
        inst_req_get_ok <= 1'b0;
    else 
    if (IF_ready) begin
        inst_req_get_ok <= 1'b0;
    end
    else
    if (inst_sram_req) begin
        if (inst_sram_addr_ok) begin
            inst_req_get_ok <= 1'b1;
        end
    end
end 
assign inst_sram_req    = IF_working[0] && ~inst_req_get_ok;
assign inst_sram_addr  = pc;
assign inst_sram_wr    = 1'b0;
assign inst_sram_size  = 2'b10;
assign inst_sram_wstrb = 4'b0;
assign inst_sram_wdata = 32'b0;


//ID
always @(posedge clk) begin
    if (reset) begin
        ID_working <= 1'b0;
    end
    else if (IF_valid && ID_ready  && ~exception_valid && ~(exception_flush || exception_flush_reg)) begin
        ID_working <= 1'b1;
    end
    else if(exception_valid || (exception_flush || exception_flush_reg)) begin
        ID_working <= 1'b0;
    end
    else if (ID_valid && EX_ready) begin
        ID_working <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        pc_ID <= 32'b0;
    end
    else if (IF_valid && ID_ready) begin
        pc_ID <= pc_IF;
    end
    else if (ID_valid && EX_ready) begin
        pc_ID <= 32'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        excp_ADEF_ID <= 1'b0;
    end
    else if (IF_valid && ID_ready) begin
        excp_ADEF_ID <= excp_ADEF_IF;
    end
    else if (ID_valid && EX_ready) begin
        excp_ADEF_ID <= 1'b0;
    end
end


always @(posedge clk) begin
    if (reset || br_taken || flush || (exception_flush || exception_flush_reg)) begin
        inst_ID <= 32'b0;       
        inst_arid_ID <= 4'b0;
    end
    else if (IF_valid && ID_ready) begin
        if (|pc_IF) begin
            inst_ID <= inst_sram_rdata;            
            inst_arid_ID <= axi_arid; 
        end
    end
    else if (ID_valid && EX_ready) begin
        inst_ID <= 32'b0;     
        inst_arid_ID <= 4'b0;
    end
end

assign inst_valid_ID = |inst_ID;

assign rd = inst_ID[ 4: 0];
assign rj = inst_ID[ 9: 5];
assign rk = inst_ID[14:10];

assign op_31_26_ID = inst_ID[31:26];
assign op_25_22_ID = inst_ID[25:22];
assign op_21_20_ID = inst_ID[21:20];
assign op_19_15_ID = inst_ID[19:15];

decoder_6_64 u_dec0(.in(op_31_26_ID ), .out(op_31_26_d_ID ));
decoder_4_16 u_dec1(.in(op_25_22_ID ), .out(op_25_22_d_ID ));
decoder_2_4  u_dec2(.in(op_21_20_ID ), .out(op_21_20_d_ID ));
decoder_5_32 u_dec3(.in(op_19_15_ID ), .out(op_19_15_d_ID ));

assign inst_beq_ID    = op_31_26_d_ID[6'h16];
assign inst_bne_ID    = op_31_26_d_ID[6'h17];
assign inst_blt_ID    = op_31_26_d_ID[6'h18];
assign inst_bge_ID    = op_31_26_d_ID[6'h19];
assign inst_bltu_ID   = op_31_26_d_ID[6'h1a];
assign inst_bgeu_ID   = op_31_26_d_ID[6'h1b];

assign inst_st_b_ID = op_31_26_d_ID[6'h0a] & op_25_22_d_ID[4'h4];
assign inst_st_h_ID = op_31_26_d_ID[6'h0a] & op_25_22_d_ID[4'h5];
assign inst_st_w_ID = op_31_26_d_ID[6'h0a] & op_25_22_d_ID[4'h6];

assign inst_b_ID       = op_31_26_d_ID[6'h14];
assign inst_bl_ID      = op_31_26_d_ID[6'h15];
assign inst_lu12i_w_ID = op_31_26_d_ID[6'h05] & ~inst_ID[25];

assign inst_csr_rd_ID   = op_31_26_d_ID[6'h01] & ~inst_ID[25] & ~inst_ID[24]
                        & (inst_ID[9:5] == 5'h00);
assign inst_csr_wr_ID   = op_31_26_d_ID[6'h01] & ~inst_ID[25] & ~inst_ID[24]
                        & (inst_ID[9:5] == 5'h01);
assign inst_csr_xchg_ID = op_31_26_d_ID[6'h01] & ~inst_ID[25] & ~inst_ID[24]
                        & (inst_ID[9:5] != 5'h01 && inst_ID[9:5] != 5'h00);
assign inst_ertn_ID     = op_31_26_d_ID[6'h01] & op_25_22_d_ID[4'h09]
                        & op_21_20_d_ID[2'h00] & op_19_15_d_ID[5'h10]
                        & (inst_ID[14:10] == 5'h0e);
assign inst_syscall_ID  = op_31_26_d_ID[6'h00] & op_25_22_d_ID[4'h00]
                        & op_21_20_d_ID[2'h02] & op_19_15_d_ID[5'h16];
assign inst_break_ID    = op_31_26_d_ID[6'h00] & op_25_22_d_ID[4'h00]
                        & op_21_20_d_ID[2'h02] & op_19_15_d_ID[5'h14];

assign inst_rdcntid_ID   = op_31_26_d_ID[6'h00] & op_25_22_d_ID[4'h00]
                         & op_21_20_d_ID[2'h00] & op_19_15_d_ID[5'h00]
                         & (inst_ID[14:10] == 5'h18) & (inst_ID[4:0] == 5'h00);
assign inst_rdcntvl_w_ID = op_31_26_d_ID[6'h00] & op_25_22_d_ID[4'h00]
                         & op_21_20_d_ID[2'h00] & op_19_15_d_ID[5'h00]
                         & (inst_ID[14:10] == 5'h18) & (inst_ID[9:5] == 5'h00);
assign inst_rdcntvh_w_ID = op_31_26_d_ID[6'h00] & op_25_22_d_ID[4'h00]
                         & op_21_20_d_ID[2'h00] & op_19_15_d_ID[5'h00]
                         & (inst_ID[14:10] == 5'h19) & (inst_ID[9:5] == 5'h00);

assign src_reg_is_rd = inst_beq_ID  || inst_bne_ID
                    || inst_blt_ID  || inst_bge_ID
                    || inst_bltu_ID || inst_bgeu_ID
                    || inst_st_b_ID || inst_st_h_ID || inst_st_w_ID
                    || inst_csr_xchg_ID || inst_csr_wr_ID;

assign rf_raddr1 = rj;
assign rf_raddr2 = src_reg_is_rd ? rd : rk;
regfile u_regfile(
    .clk    (clk      ),
    .raddr1 (rf_raddr1),
    .rdata1 (rf_rdata1),
    .raddr2 (rf_raddr2),
    .rdata2 (rf_rdata2),
    .we     (rf_we    ),
    .waddr  (rf_waddr ),
    .wdata  (rf_wdata )
    );

//write_first[0]表示ID级指令要读EX级指令写的reg, write_first[1]表示ID级指令要读MEM级指令写的reg
//前 ? 的数据来自通用寄存器堆或内 ?
assign read_reg = !(inst_b_ID || inst_bl_ID || inst_lu12i_w_ID
                    || inst_csr_rd_ID || inst_ertn_ID || inst_syscall_ID || inst_break_ID
                    || inst_rdcntid_ID || inst_rdcntvl_w_ID || inst_rdcntvh_w_ID)
                && inst_valid_ID;
assign write_first[0] = read_reg && write_reg_EX
                     && ((rf_raddr1 == dest_EX) || (rf_raddr2 == dest_EX));
assign write_first[1] = read_reg && write_reg_MEM
                     && ((rf_raddr1 == dest_MEM) || (rf_raddr2 == dest_MEM));

//csr_first[0]表示ID级指令要读EX级csr指令写的rd, csr_first[1]表示ID级指令要读MEM级csr指令写的rd
//前 ? 的数据来自CSR寄存器堆(包括rdcntid指令在MEM级才能读到tid的 ??)
assign csr_first[0] = read_reg && (inst_csr_all || inst_timer)
                    && ((rf_raddr1 == dest_EX) || (rf_raddr2 == dest_EX));
assign csr_first[1] = read_reg && res_from_csr
                    && ((rf_raddr1 == dest_MEM) || (rf_raddr2 == dest_MEM));

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        forward_load_data1 <= 1'b0;
    end
    else if (write_first[0] && (rf_raddr1 == dest_EX) && inst_ld_all&&EX_ready) begin
        forward_load_data1 <= 1'b1;
    end
    else if (EX_valid && MEM_ready)begin
        forward_load_data1 <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        forward_load_data2 <= 1'b0;
    end
    else if (write_first[0] && (rf_raddr2 == dest_EX) && inst_ld_all&&EX_ready) begin
        forward_load_data2 <= 1'b1;
    end
    else if (EX_valid && MEM_ready)begin
        forward_load_data2 <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        forward_csr_data1 <= 1'b0;
    end
    else if (csr_first[0] && (rf_raddr1 == dest_EX)) begin
        forward_csr_data1 <= 1'b1;
    end
    else begin
        forward_csr_data1 <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        forward_csr_data2 <= 1'b0;
    end
    else if (csr_first[0] && (rf_raddr2 == dest_EX)) begin
        forward_csr_data2 <= 1'b1;
    end
    else begin
        forward_csr_data2 <= 1'b0;
    end
end


//EX
always @(posedge clk) begin
    if (reset) begin
        EX_working <= 1'b0;
    end
    else if (ID_valid && EX_ready) begin
        EX_working <= 1'b1;
    end
    else if (EX_valid && MEM_ready && (div_ready || ~div_start)&&(~data_sram_req || (data_sram_addr_ok)) ) begin
        EX_working <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        pc_EX <= 32'b0;
    end
    else if (ID_valid && EX_ready) begin
        pc_EX <= pc_ID;
    end
    else if (EX_valid && MEM_ready) begin
        pc_EX <= 32'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        excp_ADEF_EX <= 1'b0;
    end
    else if (ID_valid && EX_ready) begin
        excp_ADEF_EX <= excp_ADEF_ID;
    end
    else if (EX_valid && MEM_ready) begin
        excp_ADEF_EX <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        has_int_EX <= 1'b0;
    end
    else if (ID_valid && EX_ready) begin
        has_int_EX <= has_int;
    end
    else if (EX_valid && MEM_ready) begin
        has_int_EX <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        inst_EX <= 32'b0;
    end
    else if (ID_valid && EX_ready) begin
        inst_EX <= inst_ID;
    end
    else if (EX_valid && MEM_ready) begin
        inst_EX <= 32'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        rj_value_EX <= 32'b0;
    end
    else if (ID_valid && EX_ready) begin
        if (write_first[0] && (rf_raddr1 == dest_EX) && !inst_ld_all) begin
            rj_value_EX <= exe_result;
        end
        else if (write_first[1] && (rf_raddr1 == dest_MEM) && !res_from_mem) begin
            rj_value_EX <= exe_result_MEM;
        end
        else if (write_first[1] && (rf_raddr1 == dest_MEM) && res_from_mem) begin
            rj_value_EX <= mem_result;
        end
        else if (csr_first[1] && (rf_raddr1 == dest_MEM)) begin
            rj_value_EX <= csr_result;
        end
        else begin
            rj_value_EX <= rf_rdata1;
        end
    end
    else if (EX_valid && MEM_ready) begin
        rj_value_EX <= 32'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        rkd_value_EX <= 32'b0;
    end
    else if (ID_valid && EX_ready) begin
        if (write_first[0] && (rf_raddr2 == dest_EX) && !inst_ld_all) begin
            rkd_value_EX <= exe_result;
        end
        else if (write_first[1] && (rf_raddr2 == dest_MEM) && !res_from_mem) begin
            rkd_value_EX <= exe_result_MEM;
        end
        else if (write_first[1] && (rf_raddr2 == dest_MEM) && res_from_mem) begin
            rkd_value_EX <= mem_result;
        end
        else if (csr_first[1] && (rf_raddr2 == dest_MEM)) begin
            rkd_value_EX <= csr_result;
        end
        else begin
            rkd_value_EX <= rf_rdata2;
        end
    end
    else if (EX_valid && MEM_ready) begin
        rkd_value_EX <= 32'b0;
    end
end

assign inst_valid_EX = |inst_EX;

assign op_31_26  = inst_EX[31:26];
assign op_25_22  = inst_EX[25:22];
assign op_21_20  = inst_EX[21:20];
assign op_19_15  = inst_EX[19:15];

assign i12  = inst_EX[21:10];
assign i20  = inst_EX[24: 5];
assign i16  = inst_EX[25:10];
assign i26  = {inst_EX[ 9: 0], inst_EX[25:10]};

decoder_6_64 u_dec4(.in(op_31_26 ), .out(op_31_26_d ));
decoder_4_16 u_dec5(.in(op_25_22 ), .out(op_25_22_d ));
decoder_2_4  u_dec6(.in(op_21_20 ), .out(op_21_20_d ));
decoder_5_32 u_dec7(.in(op_19_15 ), .out(op_19_15_d ));

assign inst_add_w   = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h00];
assign inst_sub_w   = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h02];
assign inst_slt     = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h04];
assign inst_sltu    = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h05];
assign inst_nor     = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h08];
assign inst_and     = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h09];
assign inst_or      = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h0a];
assign inst_xor     = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h0b];
assign inst_sll_w   = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h0e];
assign inst_srl_w   = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h0f];
assign inst_sra_w   = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h10];
assign inst_mul_w   = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h18];
assign inst_mulh_w  = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h19];
assign inst_mulh_wu = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h1] & op_19_15_d[5'h1a];

assign inst_div_w   = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h2] & op_19_15_d[5'h00];
assign inst_mod_w   = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h2] & op_19_15_d[5'h01];
assign inst_div_wu  = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h2] & op_19_15_d[5'h02];
assign inst_mod_wu  = op_31_26_d[6'h00] & op_25_22_d[4'h0] & op_21_20_d[2'h2] & op_19_15_d[5'h03];

assign inst_slli_w  = op_31_26_d[6'h00] & op_25_22_d[4'h1] & op_21_20_d[2'h0] & op_19_15_d[5'h01];
assign inst_srli_w  = op_31_26_d[6'h00] & op_25_22_d[4'h1] & op_21_20_d[2'h0] & op_19_15_d[5'h09];
assign inst_srai_w  = op_31_26_d[6'h00] & op_25_22_d[4'h1] & op_21_20_d[2'h0] & op_19_15_d[5'h11];

assign inst_slti    = op_31_26_d[6'h00] & op_25_22_d[4'h8];
assign inst_sltui   = op_31_26_d[6'h00] & op_25_22_d[4'h9];
assign inst_addi_w  = op_31_26_d[6'h00] & op_25_22_d[4'ha];
assign inst_andi    = op_31_26_d[6'h00] & op_25_22_d[4'hd];
assign inst_ori     = op_31_26_d[6'h00] & op_25_22_d[4'he];
assign inst_xori    = op_31_26_d[6'h00] & op_25_22_d[4'hf];

assign inst_ld_b    = op_31_26_d[6'h0a] & op_25_22_d[4'h0];
assign inst_ld_h    = op_31_26_d[6'h0a] & op_25_22_d[4'h1];
assign inst_ld_w    = op_31_26_d[6'h0a] & op_25_22_d[4'h2];
assign inst_st_b    = op_31_26_d[6'h0a] & op_25_22_d[4'h4];
assign inst_st_h    = op_31_26_d[6'h0a] & op_25_22_d[4'h5];
assign inst_st_w    = op_31_26_d[6'h0a] & op_25_22_d[4'h6];
assign inst_ld_bu   = op_31_26_d[6'h0a] & op_25_22_d[4'h8];
assign inst_ld_hu   = op_31_26_d[6'h0a] & op_25_22_d[4'h9];

assign inst_ld_all  = inst_ld_w | inst_ld_h | inst_ld_b | inst_ld_bu | inst_ld_hu;
assign inst_st_all  = inst_st_w | inst_st_h | inst_st_b;

assign inst_jirl    = op_31_26_d[6'h13];
assign inst_b       = op_31_26_d[6'h14];
assign inst_bl      = op_31_26_d[6'h15];
assign inst_beq     = op_31_26_d[6'h16];
assign inst_bne     = op_31_26_d[6'h17];
assign inst_blt     = op_31_26_d[6'h18];
assign inst_bge     = op_31_26_d[6'h19];
assign inst_bltu    = op_31_26_d[6'h1a];
assign inst_bgeu    = op_31_26_d[6'h1b];

assign inst_lu12i_w   = op_31_26_d[6'h05] & ~inst_EX[25];
assign inst_pcaddu12i = op_31_26_d[6'h07] & ~inst_EX[25];

assign inst_csr_rd   = op_31_26_d[6'h01] & ~inst_EX[25] & ~inst_EX[24]
                     & (inst_EX[9:5] == 5'h00);
assign inst_csr_wr   = op_31_26_d[6'h01] & ~inst_EX[25] & ~inst_EX[24]
                     & (inst_EX[9:5] == 5'h01);
assign inst_csr_xchg = op_31_26_d[6'h01] & ~inst_EX[25] & ~inst_EX[24]
                     & (inst_EX[9:5] != 5'h01) & (inst_EX[9:5] != 5'h00);
assign inst_ertn     = op_31_26_d[6'h01] & op_25_22_d[4'h09]
                     & op_21_20_d[2'h00] & op_19_15_d[5'h10]
                     & (inst_EX[14:10] == 5'h0e);
assign inst_syscall  = op_31_26_d[6'h00] & op_25_22_d[4'h00]
                     & op_21_20_d[2'h02] & op_19_15_d[5'h16];
assign inst_break    = op_31_26_d[6'h00] & op_25_22_d[4'h00]
                     & op_21_20_d[2'h02] & op_19_15_d[5'h14];

assign inst_rdcntid   = op_31_26_d[6'h00] & op_25_22_d[4'h00]
                      & op_21_20_d[2'h00] & op_19_15_d[5'h00]
                      & (inst_EX[14:10] == 5'h18) & (inst_EX[4:0] == 5'h00);
assign inst_rdcntvl_w = op_31_26_d[6'h00] & op_25_22_d[4'h00]
                      & op_21_20_d[2'h00] & op_19_15_d[5'h00]
                      & (inst_EX[14:10] == 5'h18) & (inst_EX[9:5] == 5'h00);
assign inst_rdcntvh_w = op_31_26_d[6'h00] & op_25_22_d[4'h00]
                      & op_21_20_d[2'h00] & op_19_15_d[5'h00]
                      & (inst_EX[14:10] == 5'h19) & (inst_EX[9:5] == 5'h00);

assign alu_op[ 0] = inst_add_w || inst_addi_w || inst_ld_all || inst_st_all
                    || inst_jirl || inst_bl || inst_rdcntvl_w || inst_rdcntvh_w;
assign alu_op[ 1] = inst_sub_w;
assign alu_op[ 2] = inst_slt || inst_blt || inst_bge;
assign alu_op[ 3] = inst_sltu || inst_bltu || inst_bgeu;
assign alu_op[ 4] = inst_and;
assign alu_op[ 5] = inst_nor;
assign alu_op[ 6] = inst_or;
assign alu_op[ 7] = inst_xor;
assign alu_op[ 8] = inst_slli_w || inst_sll_w;
assign alu_op[ 9] = inst_srli_w || inst_srl_w;
assign alu_op[10] = inst_srai_w || inst_sra_w;
assign alu_op[11] = inst_lu12i_w;
assign alu_op[12] = inst_slti;
assign alu_op[13] = inst_sltui;
assign alu_op[14] = inst_andi;
assign alu_op[15] = inst_ori;
assign alu_op[16] = inst_xori;
assign alu_op[17] = inst_pcaddu12i;
assign alu_op[18] = inst_mul_w;
assign alu_op[19] = inst_mulh_w;
assign alu_op[20] = inst_mulh_wu;
assign alu_op[21] = inst_div_w;
assign alu_op[22] = inst_mod_w;
assign alu_op[23] = inst_div_wu;
assign alu_op[24] = inst_mod_wu;

assign div_start  = (inst_div_w || inst_div_wu || inst_mod_w || inst_mod_wu)&&(~(forward_load_data1 ||forward_load_data2)|| MEM_valid);

assign need_ui5   =  inst_slli_w || inst_srli_w || inst_srai_w;
assign need_si12  =  inst_addi_w || inst_ld_all || inst_st_all || inst_slti;
assign need_ui12  =  inst_andi  || inst_ori || inst_xori;
assign need_si16  =  inst_jirl
                  || inst_beq || inst_bne
                  || inst_blt || inst_bge
                  || inst_bltu || inst_bgeu;
assign need_si20  =  inst_lu12i_w || inst_pcaddu12i;
assign need_si26  =  inst_b || inst_bl;

assign src2_is_4 = inst_jirl || inst_bl;
assign dst_is_r1 = inst_bl;
//针对alu源操作数的数据 ? 择
assign read_r1 = !(  inst_b
                  || inst_bl
                  || inst_lu12i_w
                  || inst_csr_rd
                  || inst_csr_wr
                  || inst_csr_xchg)
                 && inst_valid_EX;
assign read_r2 = !(  inst_slli_w
                  || inst_srli_w
                  || inst_srai_w
                  || inst_addi_w
                  || inst_lu12i_w
                  || inst_b
                  || inst_bl
                  || inst_jirl
                  || inst_ld_all
                  || inst_slti
                  || inst_sltui
                  || inst_andi
                  || inst_ori
                  || inst_xori
                  || inst_csr_rd
                  || inst_csr_xchg
                  || inst_csr_wr)
                 && inst_valid_EX;

assign dest_EX = dst_is_r1 ? 5'd1 :
                 inst_rdcntid ? inst_EX[9:5] :
                 inst_EX[4:0];

assign imm = src2_is_4 ? 32'h4              :
             need_si20 ? {i20[19:0], 12'b0} :
             need_ui12 ? {20'b0, i12[11:0]} :
             {{20{i12[11]}}, i12[11:0]} ;   /*need_ui5 || need_si12*/

assign br_offs = need_si26 ? {{ 4{i26[25]}}, i26[25:0], 2'b0} :
                {{14{i16[15]}}, i16[15:0], 2'b0};

assign jirl_offs = {{14{i16[15]}}, i16[15:0], 2'b0};

assign src1_is_pc    = inst_jirl || inst_bl || inst_pcaddu12i;

assign src2_is_imm   = inst_slli_w    ||
                       inst_srli_w    ||
                       inst_srai_w    ||
                       inst_addi_w    ||
                       inst_ld_all    ||
                       inst_st_all    ||
                       inst_lu12i_w   ||
                       inst_jirl      ||
                       inst_bl        ||
                       inst_pcaddu12i ||
                       inst_slti      ||
                       inst_sltui     ||
                       inst_andi      ||
                       inst_ori       ||
                       inst_xori      ;

assign rj_eq_rd = (( forward_load_data1 && !forward_load_data2) & (mem_result  == rkd_value_EX))
                | ((!forward_load_data1 &&  forward_load_data2) & (rj_value_EX == mem_result))
                | ((!forward_load_data1 && !forward_load_data2) & (rj_value_EX == rkd_value_EX))
                | (  forward_load_data1 &&  forward_load_data2)
                | (( forward_csr_data1 && !forward_csr_data2) & (csr_result  == rkd_value_EX))
                | ((!forward_csr_data1 &&  forward_csr_data2) & (rj_value_EX == csr_result))
                | ((!forward_csr_data1 && !forward_csr_data2) & (rj_value_EX == rkd_value_EX))
                | (  forward_csr_data1 &&  forward_csr_data2)
                ;
assign br_taken = (   (inst_beq  &&  rj_eq_rd)
                   || (inst_bne  && !rj_eq_rd)
                   || (inst_blt  &&  alu_result[0])
                   || (inst_bge  && !alu_result[0])
                   || (inst_bltu &&  alu_result[0])
                   || (inst_bgeu && !alu_result[0])
                   || inst_jirl
                   || inst_bl
                   || inst_b
                  ) && inst_valid_EX;
assign br_target = (   inst_beq  || inst_bne
                    || inst_blt  || inst_bge
                    || inst_bltu || inst_bgeu
                    || inst_bl   || inst_b   ) ? (pc_EX + br_offs) :
                   (rj_value_EX + jirl_offs);    /*inst_jirl*/

assign alu_src1 = src1_is_pc ? pc_EX[31:0] :
                  read_r1 ? (forward_load_data1 ? mem_result :
                             forward_csr_data1 ? csr_result :
                             rj_value_EX) :
                  32'b0;
assign alu_src2 = src2_is_imm ? imm :
                  read_r2 ? (forward_load_data2 ? mem_result :
                             forward_csr_data2 ? csr_result :
                             rkd_value_EX) :
                  32'b0;

alu u_alu(
    .clk        (clk),
    .rst        (reset),
    .div_start  (div_start),
    .div_ready  (div_ready),
    .alu_op     (alu_op    ),
    .alu_src1   (alu_src1  ),
    .alu_src2   (alu_src2  ),
    .alu_result (alu_result)
    );

assign exe_result = inst_rdcntvl_w ? stable_cnt[31:0] :
                    inst_rdcntvh_w ? stable_cnt[63:32] :
                    alu_result;

assign write_reg_EX = !(inst_beq || inst_bne || inst_blt || inst_bge || inst_bltu || inst_bgeu
                        || inst_b || inst_st_all || inst_csr_all || inst_rdcntid
                        || inst_syscall || inst_break)
                      && inst_valid_EX;

assign inst_csr_all = inst_csr_rd || inst_csr_wr || inst_csr_xchg;
assign inst_timer = inst_rdcntid || inst_rdcntvl_w || inst_rdcntvh_w;

assign excp_INE = !(  (|alu_op) || need_si16 || need_si26
                   || inst_csr_all || inst_ertn || inst_syscall
                   || inst_timer || inst_break)
                  && |pc_EX;
assign excp_BRK = inst_break;
assign excp_SYS = inst_syscall;
assign excp_ALE =  ((inst_ld_h || inst_ld_hu || inst_st_h) && data_sram_addr[0])
                || ((inst_ld_w || inst_st_w) && (data_sram_addr[1:0] != 2'b0));

assign exception_in_EX = excp_ALE || excp_INE || excp_BRK || excp_SYS || excp_ADEF_EX || has_int_EX;



//MEM
always @(posedge clk) begin
    if (reset) begin
        MEM_working <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        MEM_working <= 1'b1;
    end
    else if (MEM_valid && WB_ready && ((~res_from_mem)&&(~write_into_mem) || data_sram_data_ok|| data_sram_data_ok_reg)) begin
        MEM_working <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        pc_MEM <= 32'b0;
    end
    else if (EX_valid && MEM_ready) begin
        pc_MEM <= pc_EX;
    end
    else if (MEM_valid && WB_ready) begin
        pc_MEM <= 32'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        exe_result_MEM <= 32'b0;
    end
    else if (EX_valid && MEM_ready) begin
        exe_result_MEM <= exe_result;
    end
    else if (MEM_valid && WB_ready) begin
        exe_result_MEM <= 32'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        dest_MEM <= 5'b0;
    end
    else if (EX_valid && MEM_ready) begin
        dest_MEM <= dest_EX;
    end
    else if (MEM_valid && WB_ready) begin
        dest_MEM <= 5'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        write_reg_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        write_reg_MEM <= write_reg_EX;
    end
    else if (MEM_valid && WB_ready) begin
        write_reg_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ld_w_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ld_w_MEM <= inst_ld_w;
    end
    // else if (MEM_valid && WB_ready) begin
    //     inst_ld_w_MEM <= 1'b0;
    // end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ld_h_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ld_h_MEM <= inst_ld_h;
    end
    // else if (MEM_valid && WB_ready) begin
    //     inst_ld_h_MEM <= 1'b0;
    // end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ld_b_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ld_b_MEM <= inst_ld_b;
    end
    // else if (MEM_valid && WB_ready) begin
    //     inst_ld_b_MEM <= 1'b0;
    // end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ld_hu_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ld_hu_MEM <= inst_ld_hu;
    end
    // else if (MEM_valid && WB_ready) begin
    //     inst_ld_hu_MEM <= 1'b0;
    // end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ld_bu_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ld_bu_MEM <= inst_ld_bu;
    end
    // else if (MEM_valid && WB_ready) begin
    //     inst_ld_bu_MEM <= 1'b0;
    // end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_rdcntid_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_rdcntid_MEM <= inst_rdcntid;
    end
    else if (MEM_valid && WB_ready) begin
        inst_rdcntid_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_st_b_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_st_b_MEM <= inst_st_b;
    end
    else if (MEM_valid && WB_ready) begin
        inst_st_b_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_st_h_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_st_h_MEM <= inst_st_h;
    end
    else if (MEM_valid && WB_ready) begin
        inst_st_h_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_st_w_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_st_w_MEM <= inst_st_w;
    end
    else if (MEM_valid && WB_ready) begin
        inst_st_w_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        excp_ADEF_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_ADEF_MEM <= excp_ADEF_EX;
    end
    else if (MEM_valid && WB_ready) begin
        excp_ADEF_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        excp_ALE_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_ALE_MEM <= excp_ALE;
    end
    else if (MEM_valid && WB_ready) begin
        excp_ALE_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg) || pc == 32'h1c000000)  begin
        excp_INE_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_INE_MEM <= excp_INE;
    end
    else if (MEM_valid && WB_ready) begin
        excp_INE_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        excp_BRK_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_BRK_MEM <= excp_BRK;
    end
    else if (MEM_valid && WB_ready) begin
        excp_BRK_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        excp_SYS_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_SYS_MEM <= excp_SYS;
    end
    else if (MEM_valid && WB_ready) begin
        excp_SYS_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        has_int_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        has_int_MEM <= has_int_EX;
    end
    else if (MEM_valid && WB_ready) begin
        has_int_MEM <= 1'b0;
    end
end

//在EX阶段发请求取 ?

reg data_req_get_ok;
always @(posedge clk) begin
    if (reset) begin
        data_req_get_ok <= 1'b0;
    end
    else 
    if (ID_valid && EX_ready) begin
        data_req_get_ok <= 1'b0;
    end
    else
    if (data_sram_req) begin
        if (data_sram_addr_ok) begin
            data_req_get_ok <= 1'b1;
        end
    end
end 

assign data_sram_req    = ((inst_ld_all || inst_st_all) && ~(exception_flush || exception_flush_reg))&& (~data_req_get_ok);
assign data_sram_wr     = |data_sram_wstrb;
assign data_sram_size  = (inst_ld_w || inst_st_w) ? 2'b10 :
                         ((inst_ld_h || inst_ld_hu || inst_st_h) ? 2'b01 : 2'b00);
assign data_sram_wstrb_b  = ({4{~alu_result[1] & ~alu_result[0]}} & 4'b0001 )
                       | ({4{~alu_result[1] &  alu_result[0]}} & 4'b0010 )
                       | ({4{ alu_result[1] & ~alu_result[0]}} & 4'b0100 )
                       | ({4{ alu_result[1] &  alu_result[0]}} & 4'b1000 )
                       ;
assign data_sram_wstrb_h  = (({4{~alu_result[1] & ~alu_result[0]}} & 4'b0011 )
                       | ({4{ alu_result[1] & ~alu_result[0]}} & 4'b1100 ))
                       ;
assign data_sram_wstrb    = {4{inst_valid_EX && ~((exception_flush || exception_flush_reg) || exception_in_EX)}}
                       & ( ({4{inst_st_w}} & 4'b1111)
                          | ({4{inst_st_b}} & data_sram_wstrb_b)
                          | ({4{inst_st_h}} & data_sram_wstrb_h));
assign data_sram_addr  = alu_result;

assign st_data = forward_load_data2 ? mem_result : rkd_value_EX;
assign data_sram_wdata = (~data_req_get_ok)?(inst_st_b ? {4{st_data[ 7:0]}} :
                         inst_st_h ? {2{st_data[15:0]}} :
                         st_data[31:0]) : 32'b0;

//MEM阶段选择从内存中读到数据的相应部 ?
assign data_sram_choose_b = ( {32{inst_ld_b_MEM}}
                              & (   ( {32{~exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {{24{data_sram_rdata[7]}}, data_sram_rdata[7:0]} )
                                  | ( {32{~exe_result_MEM[1] &  exe_result_MEM[0]}}
                                    & {{24{data_sram_rdata[15]}}, data_sram_rdata[15:8]} )
                                  | ( {32{ exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {{24{data_sram_rdata[23]}}, data_sram_rdata[23:16]} )
                                  | ( {32{ exe_result_MEM[1] &  exe_result_MEM[0]}}
                                    & {{24{data_sram_rdata[31]}}, data_sram_rdata[31:24]} )
                                )
                            )
                          | ( {32{inst_ld_bu_MEM}}
                              & (   ( {32{~exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {24'b0, data_sram_rdata[7:0]} )
                                  | ( {32{~exe_result_MEM[1] &  exe_result_MEM[0]}}
                                    & {24'b0, data_sram_rdata[15:8]} )
                                  | ( {32{ exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {24'b0, data_sram_rdata[23:16]} )
                                  | ( {32{ exe_result_MEM[1] &  exe_result_MEM[0]}}
                                    & {24'b0, data_sram_rdata[31:24]} )
                                )
                            );
assign data_sram_choose_h = ( {32{inst_ld_h_MEM}}
                              & (   ( {32{~exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {{16{data_sram_rdata[15]}}, data_sram_rdata[15:0]} )
                                  | ({32{ exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {{16{data_sram_rdata[31]}}, data_sram_rdata[31:16]} )
                                )
                            )
                          | ( {32{inst_ld_hu_MEM}}
                              & (   ( {32{~exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {16'b0,data_sram_rdata[15:0]} )
                                  | ( {32{ exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {16'b0,data_sram_rdata[31:16]} )
                                )
                            );

assign mem_result   = ({32{inst_ld_w_MEM}} & data_sram_rdata)
                    | ({32{inst_ld_b_MEM | inst_ld_bu_MEM}} & data_sram_choose_b)
                    | ({32{inst_ld_h_MEM | inst_ld_hu_MEM}} & data_sram_choose_h)
                    ;
assign csr_result = csr_rvalue & {32{|dest_MEM}};   //r0不能 ?

assign write_into_mem = inst_st_b_MEM || inst_st_h_MEM || inst_st_w_MEM;

assign res_from_mem = inst_ld_b_MEM || inst_ld_bu_MEM
                    || inst_ld_h_MEM || inst_ld_hu_MEM
                    || inst_ld_w_MEM;
assign res_from_csr = inst_csr_rd_MEM || inst_csr_wr_MEM || inst_csr_xchg_MEM
                    || inst_rdcntid_MEM;


assign final_result_MEM = res_from_mem ? mem_result :
                          res_from_csr ? csr_result :
                          exe_result_MEM;



//WB
always @(posedge clk) begin
    if (reset) begin
        WB_working <= 1'b0;
    end
    else if (MEM_valid && WB_ready) begin
        WB_working <= 1'b1;
    end
    else if (WB_valid) begin
        WB_working <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        pc_WB <= 32'b0;
    end
    else if (MEM_valid && WB_ready) begin
        pc_WB <= pc_MEM;
    end
end

//MEM阶段置入要写入寄存器的数 ?, WB阶段完成写回
assign rf_we    = (write_reg_MEM || res_from_csr) && ~(exception_flush || exception_flush_reg) && |dest_MEM;
assign rf_waddr = dest_MEM;
assign rf_wdata = final_result_MEM;


assign debug_wb_pc       = (MEM_valid) ?pc_MEM : 32'b0;
assign debug_wb_rf_we    = (MEM_valid) ?{4{rf_we}} : 4'b0;
assign debug_wb_rf_wnum  = (MEM_valid) ?rf_waddr : 5'b0;
assign debug_wb_rf_wdata = (MEM_valid) ?rf_wdata : 32'b0;

//CSR
// ?有CSR读写指令访问CSR的操作都放在MEM级处 ?
//这样避免了CSR指令之间的CSR写后读冲突 ? CSR指令读rj与其他指令写GR的写后读冲突
//对于CSR指令写rd和其他指令读GR的写后读冲突, 类似read after load前 ??
always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        csr_num <= 14'b0;
    end
    else if (EX_valid && MEM_ready) begin
        if (inst_rdcntid) begin
            csr_num <= 14'h40;
        end
        else begin
            csr_num <= inst_EX[23:10];
        end
    end
    else if (MEM_valid && WB_ready) begin
        csr_num <= 14'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ertn_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ertn_MEM <= inst_ertn;
    end
    else if (MEM_valid && WB_ready) begin
        inst_ertn_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_csr_rd_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_csr_rd_MEM <= inst_csr_rd;
    end
    else if (MEM_valid && WB_ready) begin
        inst_csr_rd_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_csr_wr_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_csr_wr_MEM <= inst_csr_wr;
    end
    else if (MEM_valid && WB_ready) begin
        inst_csr_wr_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_csr_xchg_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_csr_xchg_MEM <= inst_csr_xchg;
    end
    else if (MEM_valid && WB_ready) begin
        inst_csr_xchg_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        rkd_value_MEM <= 32'b0;
    end
    else if (EX_valid && MEM_ready) begin
        rkd_value_MEM <= rkd_value_EX;
    end
    else if (MEM_valid && WB_ready) begin
        rkd_value_MEM <= 32'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        data_sram_addr_MEM <= 32'b0;
    end
    else if (EX_valid && MEM_ready) begin
        data_sram_addr_MEM <= data_sram_addr;
    end
    else if (MEM_valid && WB_ready) begin
        data_sram_addr_MEM <= 32'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        csr_wmask <= 32'b0;
    end
    else if (EX_valid && MEM_ready) begin
        if (inst_csr_xchg) begin
            csr_wmask <= rj_value_EX;
        end
        else begin
            csr_wmask <= 32'b0;
        end
    end
    else if (MEM_valid && WB_ready) begin
        csr_wmask <= 32'b0;
    end
end

assign csr_re = inst_csr_rd_MEM || inst_csr_wr_MEM || inst_csr_xchg_MEM;
assign csr_we = inst_csr_wr_MEM || inst_csr_xchg_MEM;
assign csr_wvalue = inst_csr_wr_MEM ? rkd_value_MEM :
                    (rkd_value_MEM & csr_wmask) | (csr_result & ~csr_wmask);

csr_regfile u_csr_regfile (
    .clk(clk),
    .rst(reset),

    .csr_re(csr_re),
    .csr_we(csr_we),
    .csr_num(csr_num),
    .csr_rvalue(csr_rvalue),
    .csr_wvalue(csr_wvalue),

    .exception_valid(exception_valid),
    .exception_ecode(ecode),
    .exception_esubcode(esubcode),
    .exception_pc(pc_at_exception),
    .badv_wr_data(badv_wr_data),

    .is_ertn(inst_ertn_MEM),

    .eentry_out(eentry_addr_for_pc),
    .era_out(era_addr_for_pc),
    .has_int_out(has_int)
);

//exceptions and interrupts
//ID级标记中 ?, MEM级报出异常和中断
assign exception_valid = excp_ADEF_MEM || excp_ALE_MEM || excp_BRK_MEM || excp_INE_MEM
                       || excp_SYS_MEM || has_int_MEM;
assign ecode = has_int_MEM ? 6'h0 :
               excp_ADEF_MEM ? 6'h8 :
               excp_SYS_MEM ? 6'hB :
               excp_BRK_MEM ? 6'hC :
               excp_INE_MEM ? 6'hD :
               excp_ALE_MEM ? 6'h9 :
               6'h1A;
assign esubcode = 9'h000;   //     ޸ 
assign pc_at_exception = |pc_MEM ? pc_MEM :
                         |pc_EX ? pc_EX :
                         |pc_ID ? pc_ID :
                         |pc_IF ? pc_IF :
                         pc;
assign badv_wr_data = data_sram_addr_MEM;

reg exception_flush_reg;
reg [31:0] exception_br_reg;
always @(posedge clk) begin
    if (reset) begin
        exception_flush_reg <= 1'b0;
        exception_br_reg <= 1'b0;
    end
    else if (exception_flush&&~inst_sram_data_ok)begin
        exception_flush_reg <= 1'b1;
        exception_br_reg <= exception_valid ? eentry_addr_for_pc :
                inst_ertn_MEM ? era_addr_for_pc : 32'b0;
    end
    else if(inst_sram_data_ok) begin
        exception_flush_reg <= 1'b0;
        exception_br_reg <= 1'b0;
    end 
end
assign exception_flush = exception_valid || inst_ertn_MEM;


endmodule
