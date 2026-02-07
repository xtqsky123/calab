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
    output wire [31:0] debug_wb_rf_wdata,

    //ICACHE ADD!
    output wire [31:0]  inst_addr_vrtl,
    //DCACHE ADD!
    output wire [31:0]  data_addr_vrtl,

    output wire data_uncached,
    output wire inst_uncached
);
reg         reset;
always @(posedge clk) reset <= ~resetn;

wire [31:0] seq_pc;
wire [31:0] nextpc;         //virtual address
wire [31:0] phypc;          //physical address
wire [31:0] pc_from_tlb;    //get physical address after search tlb
assign inst_addr_vrtl = virpc;

(*mark_debug = "true"*)reg  [31:0] pc = 32'h1bfffffc;
(*mark_debug = "true"*)reg  [31:0] virpc = 32'h1bfffffc;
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
//reg         memforward1_EX;
//reg         memforward2_EX;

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

wire        inst_tlbsrch;
wire        inst_tlbrd;
wire        inst_tlbwr;
wire        inst_tlbfill;
wire        inst_invtlb;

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
wire        inst_tlb_all;
wire [31:0] exe_result;

wire [31:0] alu_src1;
wire [31:0] alu_src2;
wire [31:0] alu_result;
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
wire [31:0] mem_vaddr;
wire [31:0] mem_paddr_from_tlb;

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
reg         exception_flush_reg;
reg  [31:0] exception_target_pc_reg;
wire [89:0] wvalue_from_tlbrd;
reg  [4:0]  wvalue_from_tlbsrch;
reg         inst_tlbsrch_MEM;
reg         inst_tlbrd_MEM;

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
wire [5:0] csr_estat_ecode;

wire        csr_crmd_da;
wire        csr_crmd_pg;
wire [1:0]  csr_crmd_plv;
wire [31:0] csr_dmw0;
wire [31:0] csr_dmw1;
wire [ 9:0] csr_asid_asid;
wire [18:0] csr_tlbehi_vppn;
wire [31:0] csr_tlbidx;
wire [31:0] csr_tlbelo0;
wire [31:0] csr_tlbelo1;
wire [1:0]  csr_crmd_datf;
wire [1:0]  csr_crmd_datm;

wire        excp_ADEF;  //ȡָ  ַ ?(preIF)
reg         excp_ADEF_IF;
reg         excp_ADEF_ID;
reg         excp_ADEF_EX;
reg         excp_ADEF_MEM;
wire        excp_PIF;//ȡָ  Ч
reg         excp_PIF_IF;
reg         excp_PIF_ID;
reg         excp_PIF_EX;
reg         excp_PIF_MEM;
reg  [31:0] virpc_IF;
reg  [31:0] virpc_ID;
reg  [31:0] virpc_EX;
reg  [31:0] virpc_MEM;
wire        excp_ALE;   //  ַ Ƕ  ?(EX)
reg         excp_ALE_MEM;
wire        excp_PIL;   //load  Ч(EX)
reg         excp_PIL_MEM;
wire        excp_PIS;   //store  Ч(EX)
reg         excp_PIS_MEM;
wire        excp_PPI;   //  Ȩ  (EX)
reg         excp_PPI_MEM;
wire        excp_PME;   //ҳ ޸ (EX)
reg         excp_PME_MEM;
wire        excp_TLBR;  //    
reg         excp_TLBR_MEM;
wire        excp_BRK;   // ϵ (EX)
reg         excp_BRK_MEM;
wire        excp_INE;   //ָ �    ?(EX)
reg         excp_INE_MEM;
wire        excp_SYS;   //ϵͳ    (EX)
reg         excp_SYS_MEM;
wire        has_int;    // жϱ ־(ID)
reg         has_int_EX;
reg         has_int_MEM;
wire        refetch;
reg         refetch_IF;
reg         refetch_ID;
reg         refetch_EX;
reg         refetch_MEM;
wire        csr_rela;
wire        tlb_rela;


reg         write_tlb;
wire [9:0]  csr_asid_asid_data;
wire [18:0] csr_tlbehi_vppn_data;
wire [1:0] tlbsign1;
wire [1:0] tlbsign2;

wire [18:0] s0_vppn;
wire        s0_va_bit12;
wire [ 9:0] s0_asid;
wire        s0_found;
wire [ 3:0] s0_index;
wire [19:0] s0_ppn;
wire [ 5:0] s0_ps;
wire [ 1:0] s0_plv;
wire [ 1:0] s0_mat;
wire        s0_d;
wire        s0_v;
wire [18:0] s1_vppn;
wire        s1_va_bit12;
wire [ 9:0] s1_asid;
wire        s1_found;
wire [ 3:0] s1_index;
wire [19:0] s1_ppn;
wire [ 5:0] s1_ps;
wire [ 1:0] s1_plv;
wire [ 1:0] s1_mat;
wire        s1_d;
wire        s1_v;

wire        invtlb_valid;
wire [ 4:0] invtlb_op;
wire        tlb_we;
wire [ 3:0] w_index;
wire        w_e;
wire [18:0] w_vppn;
wire [ 5:0] w_ps;
wire [ 9:0] w_asid;
wire        w_g;
wire [19:0] w_ppn0;
wire [ 1:0] w_plv0;
wire [ 1:0] w_mat0;
wire        w_d0;
wire        w_v0;
wire [19:0] w_ppn1;
wire [ 1:0] w_plv1;
wire [ 1:0] w_mat1;
wire        w_d1;
wire        w_v1;

wire [ 3:0] r_index;
wire        r_e;
wire [18:0] r_vppn;
wire [ 5:0] r_ps;
wire [ 9:0] r_asid;
wire        r_g;
wire [19:0] r_ppn0;
wire [ 1:0] r_plv0;
wire [ 1:0] r_mat0;
wire        r_d0;
wire        r_v0;
wire [19:0] r_ppn1;
wire [ 1:0] r_plv1;
wire [ 1:0] r_mat1;
wire        r_d1;
wire        r_v1;

reg  [63:0] stable_cnt;

wire        IF_ready;
wire        IF_valid;
reg  [ 1:0] IF_working;
wire        ID_ready;
reg         ID_ready_reg;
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

reg         inst_sram_data_ok_reg;  // ѷ   ָ IF  ID    δ  ɽ   ?
reg         data_sram_data_ok_reg;  //    ɷô浫MEM  WB    δ  ɽ   ?
reg         inst_req_get_ok;
reg         data_req_get_ok;
wire        mem_block_EX;

//  SRAM    ź ?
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

always @(posedge clk) begin
    if (reset) begin
        inst_req_get_ok <= 1'b0;
    end
    else if ((exception_flush || exception_flush_reg) && inst_sram_data_ok || br_taken)
        inst_req_get_ok <= 1'b0;
    else if (IF_ready) begin
        inst_req_get_ok <= 1'b0;
    end
    else if (inst_sram_req) begin
        if (inst_sram_addr_ok) begin
            inst_req_get_ok <= 1'b1;
        end
    end
end

assign inst_sram_req   = IF_working[0] && ~inst_req_get_ok ;
assign inst_sram_addr  = (excp_PIF_IF || excp_PIF ||excp_PIF_MEM)? 32'h1c000000 : pc;
assign inst_sram_wr    = 1'b0;
assign inst_sram_size  = 2'b10;
assign inst_sram_wstrb = 4'b0;
assign inst_sram_wdata = 32'b0;

reg [31:0] inst_sram_rdata_reg;

always @(posedge clk) begin
    if (reset) begin
        inst_sram_rdata_reg <= 32'b0;
    end
    else if (inst_sram_data_ok) begin
        inst_sram_rdata_reg <= inst_sram_rdata;
    end
end

//IF_ready  ID_ready ĺ һ      ,    br_takenʱ  δ     µ pcȡָ
always @(posedge clk) begin
    if (reset) begin
        ID_ready_reg <= 1'b0;
    end
    else begin
        ID_ready_reg <= ID_ready;
    end
end

//  ˮ ߿    ź 
//ready źű ʾ  һ   ڿ  Խ    µ     
assign IF_ready = reset || (!(|IF_working) && ID_ready_reg);
assign ID_ready = reset || (!ID_working) || (ID_valid && EX_ready);
assign EX_ready = reset || (!EX_working) || (EX_valid && MEM_ready);
assign MEM_ready = reset || (!MEM_working) || (MEM_valid && WB_ready);
assign WB_ready = reset || (!WB_working) || WB_valid;

//valid źű ʾ  ǰ  ˮ         ?
//IF_valid: ȡָ       ֳɹ 
assign IF_valid = ((|IF_working) && (inst_sram_req && inst_sram_addr_ok));
//ID_valid: ָ �      ֳɹ 
assign ID_valid = ID_working && (inst_sram_data_ok || inst_sram_data_ok_reg);
//EX_valid:         ҷô        ֳɹ ?
assign EX_valid = EX_working && (div_ready || ~div_start) && (~data_sram_req || data_sram_addr_ok)
                && ~mem_block_EX;
//MEM_valid:  ô    ݷ      ֳɹ 
assign MEM_valid = MEM_working && ((~res_from_mem && ~write_into_mem)
                                  || data_sram_data_ok || data_sram_data_ok_reg);
//WB_valid:  Ĵ     д  ɹ ?
assign WB_valid = WB_working;

//  ʱ  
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
        else if (br_taken || (exception_flush || exception_flush_reg)) begin
            IF_working[0] <= 1'b1;
        end
        if (IF_working[0] && inst_sram_addr_ok) begin
            IF_working[1] <= 1'b1;  //get instruction
        end
        else if (inst_sram_data_ok) begin
            IF_working[1] <= 1'b0;
        end
    end
end

assign seq_pc = pc + 32'h4;
assign nextpc = (inst_sram_data_ok && exception_flush) ?
                (exception_valid ? eentry_addr_for_pc :
                 inst_ertn_MEM ? era_addr_for_pc :
                 refetch_MEM ? (virpc_MEM-4) :
                 32'b0) :
                (inst_sram_data_ok && exception_flush_reg) ? exception_target_pc_reg :
                br_taken ? br_target :
                seq_pc;
assign phypc = (csr_crmd_da == 1'b1 && csr_crmd_pg == 1'b0) ? nextpc :
               (csr_crmd_da == 1'b0 && csr_crmd_pg == 1'b1) ?
               ((nextpc[31:29] == csr_dmw0[31:29]) ? {csr_dmw0[27:25], nextpc[28:0]} :
                (nextpc[31:29] == csr_dmw1[31:29]) ? {csr_dmw1[27:25], nextpc[28:0]} :
                pc_from_tlb) :
               32'b0;   //Ŀǰδ      Ȩ ȼ 
assign tlbsign1 = (csr_crmd_da == 1'b1 && csr_crmd_pg == 1'b0) ? 2'b0 :
               (csr_crmd_da == 1'b0 && csr_crmd_pg == 1'b1) ?
               ((nextpc[31:29] == csr_dmw0[31:29]) ? 2'b1 :
                (nextpc[31:29] == csr_dmw1[31:29]) ? 2'b1 :
                2'b10) :
               2'b0;  
assign inst_uncached = (tlbsign1 == 2'b0) ? ((csr_crmd_datf == 2'b01) ? 1'b0 : 1'b1) :   //01һ�¿ɻ���
                       (tlbsign1 == 2'b1) ? ((mem_vaddr[31:29] == csr_dmw0[31:29]) ? ((csr_dmw0[5:4] == 2'b0) ? 1'b1 : 1'b0) : ((csr_dmw1[5:4] == 2'b0) ? 1'b1 : 1'b0)) :  //mat=0ǿ��ǻ���
                       (tlbsign1 == 2'b10) ? ((s0_mat == 2'b0) ? 1'b1 : 1'b0) :    //mat=0ǿ��ǻ���
                       1'b0;
always @(posedge clk) begin
    if (reset) begin
        pc <= 32'h1bfffffc;     //trick: to make nextpc be 0x1c000000 during reset
        virpc <= 32'h1bfffffc;
    end
    else if (IF_ready || br_taken
                      || (inst_sram_data_ok && (exception_flush || exception_flush_reg))) begin
        pc <= phypc;
        virpc <= nextpc;
    end
end


always @(posedge clk) begin
    if (reset) begin
        pc <= 32'h1bfffffc;     //trick: to make nextpc be 0x1c000000 during reset
    end
    else if (IF_ready || br_taken
                      || (inst_sram_data_ok && (exception_flush || exception_flush_reg))) begin
        pc <= phypc;
    end
end

assign excp_ADEF = (inst_sram_addr[1:0] != 2'b0);
assign excp_PIF = s0_found && (s0_v == 1'b0) && (tlbsign1 == 2'b10);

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

always @(posedge clk) begin
    if ((reset || br_taken || (exception_flush || exception_flush_reg)) && ~excp_PIF) begin
        excp_PIF_IF <= 1'b0;
    end
    else if (IF_ready) begin
        if(excp_PIF)
            excp_PIF_IF <= 1'b1;
        else
            excp_PIF_IF <= 1'b0;
    end
end

always @(posedge clk) begin
    if ((reset || br_taken || (exception_flush || exception_flush_reg)) && ~excp_PIF) begin
        virpc_IF <= 32'b0;
    end
    else if (IF_ready) begin
             virpc_IF <= nextpc;
    end
end

//    ˮ         ԭ         ʱ        ȡ ص ָ  
always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        inst_IF <= 32'b0;
        inst_arid_IF <= 4'b0;
    end
    else if (IF_valid) begin
        inst_IF <= inst_sram_rdata_reg;
    end
end


//ID
always @(posedge clk) begin
    if (reset) begin
        ID_working <= 1'b0;
    end
    else if (IF_valid && ID_ready && ~(exception_flush || exception_flush_reg)) begin
        ID_working <= 1'b1;
    end
    else if (exception_flush || exception_flush_reg) begin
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
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        excp_PIF_ID <= 1'b0;
    end
    else if (IF_valid && ID_ready) begin
        excp_PIF_ID <= excp_PIF_IF;
    end
    else if (ID_valid && EX_ready) begin
        excp_PIF_ID <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        virpc_ID <= 32'b0;
    end
    else if (IF_valid && ID_ready) begin
        virpc_ID <= virpc_IF;
    end
    else if (ID_valid && EX_ready) begin
        virpc_ID <= 32'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        refetch_ID <= 32'b0;
    end
    else if (refetch) begin
        refetch_ID <= refetch;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        inst_ID <= 32'b0;
        inst_arid_ID <= 4'b0;
    end
    else if (IF_valid && ID_ready) begin
        if (|pc_IF) begin
            inst_ID <= inst_sram_rdata_reg;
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

//write_first[0]  ʾID  ָ  Ҫ  EX  ָ  д  reg, write_first[1]  ʾID  ָ  Ҫ  MEM  ָ  д  reg
//ǰ ݵ         ͨ üĴ    ѻ  ڴ 
assign read_reg = !(inst_b_ID || inst_bl_ID || inst_lu12i_w_ID
                    || inst_csr_rd_ID || inst_ertn_ID || inst_syscall_ID || inst_break_ID
                    || inst_rdcntid_ID || inst_rdcntvl_w_ID || inst_rdcntvh_w_ID)
                && inst_valid_ID;
assign write_first[0] = read_reg && write_reg_EX
                     && ((rf_raddr1 == dest_EX) || (rf_raddr2 == dest_EX));
assign write_first[1] = read_reg && write_reg_MEM
                     && ((rf_raddr1 == dest_MEM) || (rf_raddr2 == dest_MEM));

//csr_first[0]  ʾID  ָ  Ҫ  EX  csrָ  д  rd, csr_first[1]  ʾID  ָ  Ҫ  MEM  csrָ  д  rd
//ǰ ݵ         CSR Ĵ     (    rdcntidָ    MEM     ܶ   tid  ֵ)
assign csr_first[0] = read_reg && (inst_csr_all || inst_timer)
                    && ((rf_raddr1 == dest_EX) || (rf_raddr2 == dest_EX));
assign csr_first[1] = read_reg && res_from_csr
                    && ((rf_raddr1 == dest_MEM) || (rf_raddr2 == dest_MEM));

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        forward_load_data1 <= 1'b0;
    end
    else if (write_first[0] && (rf_raddr1 == dest_EX) && inst_ld_all && EX_ready) begin
        forward_load_data1 <= 1'b1;
    end
    else if (write_first[1] && (rf_raddr1 == dest_MEM) && res_from_mem
            && ~(|pc_EX) && ~(data_sram_data_ok || data_sram_data_ok_reg)) begin
        forward_load_data1 <= 1'b1;
    end
    else if ((EX_valid || ~(|pc_EX)) && MEM_ready) begin
        forward_load_data1 <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        forward_load_data2 <= 1'b0;
    end
    else if (write_first[0] && (rf_raddr2 == dest_EX) && inst_ld_all && EX_ready) begin
        forward_load_data2 <= 1'b1;
    end
    else if (write_first[1] && (rf_raddr2 == dest_MEM) && res_from_mem
            && ~(|pc_EX) && ~(data_sram_data_ok || data_sram_data_ok_reg)) begin
        forward_load_data2 <= 1'b1;
    end
    else if ((EX_valid || ~(|pc_EX)) && MEM_ready) begin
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
    else if (  EX_valid && MEM_ready
            && (~div_start || div_ready)
            && (~data_sram_req || data_sram_addr_ok) ) begin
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
        excp_PIF_EX <= 1'b0;
    end
    else if (ID_valid && EX_ready) begin
        excp_PIF_EX <= excp_PIF_ID;
    end
    else if (EX_valid && MEM_ready) begin
        excp_PIF_EX <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        virpc_EX <= 32'b0;
    end
    else if (ID_valid && EX_ready) begin
        virpc_EX <= virpc_ID;
    end
    else if (EX_valid && MEM_ready) begin
        virpc_EX <= 32'b0;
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


assign mem_block_EX = ((forward_load_data1 || forward_load_data2) && ~data_sram_data_ok);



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
        else if ((write_first[0] || write_first[1]) && ((rf_raddr1 == dest_MEM) || (rf_raddr1 == dest_EX)) && res_from_mem) begin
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
        else if ((write_first[0] || write_first[1]) && ((rf_raddr2 == dest_MEM) || (rf_raddr2 == dest_EX)) && res_from_mem) begin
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
                     & (inst_EX[14:10] == 5'h0e) & ~(|inst_EX[9:0]);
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

assign inst_tlbsrch = op_31_26_d[6'h01] & op_25_22_d[4'h09]
                      & op_21_20_d[2'h00] & op_19_15_d[5'h10]
                      & (inst_EX[14:10] == 5'h0a) & ~(|inst_EX[9:0]);
assign inst_tlbrd   = op_31_26_d[6'h01] & op_25_22_d[4'h09]
                      & op_21_20_d[2'h00] & op_19_15_d[5'h10]
                      & (inst_EX[14:10] == 5'h0b) & ~(|inst_EX[9:0]);
assign inst_tlbwr   = op_31_26_d[6'h01] & op_25_22_d[4'h09]
                      & op_21_20_d[2'h00] & op_19_15_d[5'h10]
                      & (inst_EX[14:10] == 5'h0c) & ~(|inst_EX[9:0]);
assign inst_tlbfill = op_31_26_d[6'h01] & op_25_22_d[4'h09]
                      & op_21_20_d[2'h00] & op_19_15_d[5'h10]
                      & (inst_EX[14:10] == 5'h0d) & ~(|inst_EX[9:0]);
assign inst_invtlb  = op_31_26_d[6'h01] & op_25_22_d[4'h09]
                      & op_21_20_d[2'h00] & op_19_15_d[5'h13];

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

assign div_start  = (inst_div_w || inst_div_wu || inst_mod_w || inst_mod_wu)
                  && (~(forward_load_data1 || forward_load_data2)
                      || MEM_valid);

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
//   aluԴ            ѡ  
assign read_r1 = !(  inst_b
                  || inst_bl
                  || inst_lu12i_w
                  || inst_csr_all
                  || (inst_tlb_all && ~inst_invtlb))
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
                  || inst_csr_all
                  || (inst_tlb_all && ~inst_invtlb))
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
                   ) && inst_valid_EX && ~mem_block_EX;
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
                        || inst_syscall || inst_break || inst_tlb_all)
                      && inst_valid_EX;

assign inst_csr_all = inst_csr_rd || inst_csr_wr || inst_csr_xchg;
assign inst_timer = inst_rdcntid || inst_rdcntvl_w || inst_rdcntvh_w;
assign inst_tlb_all = inst_tlbsrch || inst_tlbrd || inst_tlbwr || inst_tlbfill || inst_invtlb;

assign excp_INE = (!(  (|alu_op) || need_si16 || need_si26
                    || inst_csr_all || inst_ertn || inst_syscall
                    || inst_timer || inst_break || inst_tlb_all)
                   || (inst_invtlb && invtlb_op > 5'd6))
                  && |pc_EX;
assign excp_BRK = inst_break;
assign excp_SYS = inst_syscall;
assign excp_ALE =  ((inst_ld_h || inst_ld_hu || inst_st_h) && data_sram_addr[0])
                || ((inst_ld_w || inst_st_w) && (data_sram_addr[1:0] != 2'b0));
assign excp_PIL = (tlbsign2==2'b10) && s1_found && (s1_v == 0) && inst_ld_all;
assign excp_PIS = (tlbsign2==2'b10) && s1_found && (s1_v == 0) && inst_st_all;
assign excp_PPI = (tlbsign2==2'b10) && s1_found && (s1_v == 1) && (csr_crmd_plv > s1_plv) && (inst_ld_all || inst_st_all);
assign excp_PME = (tlbsign2==2'b10) && s1_found && (s1_v == 1) && (csr_crmd_plv <= s1_plv) && (s1_d == 0) && inst_st_all;
assign excp_TLBR = (tlbsign2==2'b10) && ~s1_found && (inst_ld_all || inst_st_all);

assign exception_in_EX = excp_ALE || excp_INE || excp_BRK || excp_SYS || excp_ADEF_EX || has_int_EX || excp_PIF_EX || excp_PIL || excp_PIS || excp_PPI || excp_PME || excp_TLBR || refetch_EX;

assign csr_rela = (inst_csr_wr || inst_csr_xchg) && (inst_EX[23:10] == 14'h0);
assign tlb_rela = inst_tlbwr || inst_tlbfill || inst_tlbrd;
assign refetch = csr_rela || tlb_rela;

always @(posedge clk) begin
    if (reset || br_taken || (exception_flush || exception_flush_reg)) begin
        refetch_EX <= 1'b0;
    end
    else if (ID_valid && EX_ready) begin
        refetch_EX <= refetch_ID;
    end
end


//MEM
always @(posedge clk) begin
    if (reset) begin
        MEM_working <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        MEM_working <= 1'b1;
    end
    else if (  MEM_valid && WB_ready
            && (   (~res_from_mem && ~write_into_mem)
                || data_sram_data_ok || data_sram_data_ok_reg) ) begin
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
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ld_h_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ld_h_MEM <= inst_ld_h;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ld_b_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ld_b_MEM <= inst_ld_b;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ld_hu_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ld_hu_MEM <= inst_ld_hu;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_ld_bu_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_ld_bu_MEM <= inst_ld_bu;
    end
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
        excp_PIF_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_PIF_MEM <= excp_PIF_EX;
    end
    else if (MEM_valid && WB_ready) begin
        excp_PIF_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        virpc_MEM <= 32'b0;
    end
    else if (EX_valid && MEM_ready) begin
        virpc_MEM <= virpc_EX;
    end
    else if (MEM_valid && WB_ready) begin
        virpc_MEM <= 32'b0;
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
    if (reset || (exception_flush || exception_flush_reg)) begin
        excp_PIL_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_PIL_MEM <= excp_PIL;
    end
    else if (MEM_valid && WB_ready) begin
        excp_PIL_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        excp_PIS_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_PIS_MEM <= excp_PIS;
    end
    else if (MEM_valid && WB_ready) begin
        excp_PIS_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        excp_PME_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_PME_MEM <= excp_PME;
    end
    else if (MEM_valid && WB_ready) begin
        excp_PME_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        excp_TLBR_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_TLBR_MEM <= excp_TLBR;
    end
    else if (MEM_valid && WB_ready) begin
        excp_TLBR_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        excp_PPI_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        excp_PPI_MEM <= excp_PPI;
    end
    else if (MEM_valid && WB_ready) begin
        excp_PPI_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg) || pc == 32'h1c000000) begin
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

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        refetch_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        refetch_MEM <= refetch_EX;
    end
    else if (MEM_valid && WB_ready) begin
        refetch_MEM <= 1'b0;
    end
end

//  EX ׶η  ô     
always @(posedge clk) begin
    if (reset) begin
        data_req_get_ok <= 1'b0;
    end
    else if (ID_valid && EX_ready) begin
        data_req_get_ok <= 1'b0;
    end
    else if (data_sram_req) begin
        if (data_sram_addr_ok) begin
            data_req_get_ok <= 1'b1;
        end
    end
end

assign data_addr_vrtl = alu_result;

assign data_sram_req    = ( (inst_ld_all || inst_st_all)
                          && ~(exception_flush || exception_flush_reg || exception_in_EX))
                        && (~data_req_get_ok);
assign data_sram_wr     = |data_sram_wstrb;
assign data_sram_size   = (inst_ld_w || inst_st_w) ? 2'b10 :
                         (inst_ld_h || inst_ld_hu || inst_st_h) ? 2'b01 :
                         2'b00;
assign data_sram_wstrb_b = ({4{~alu_result[1] & ~alu_result[0]}} & 4'b0001 )
                         | ({4{~alu_result[1] &  alu_result[0]}} & 4'b0010 )
                         | ({4{ alu_result[1] & ~alu_result[0]}} & 4'b0100 )
                         | ({4{ alu_result[1] &  alu_result[0]}} & 4'b1000 )
                         ;
assign data_sram_wstrb_h = (({4{~alu_result[1] & ~alu_result[0]}} & 4'b0011 )
                         | ({4{ alu_result[1] & ~alu_result[0]}} & 4'b1100 ))
                         ;
assign data_sram_wstrb   = {4{inst_valid_EX
                            && ~((exception_flush || exception_flush_reg) || exception_in_EX)}}
                         & ( ({4{inst_st_w}} & 4'b1111)
                           | ({4{inst_st_b}} & data_sram_wstrb_b)
                           | ({4{inst_st_h}} & data_sram_wstrb_h));
assign data_sram_addr = (csr_crmd_da == 1'b1 && csr_crmd_pg == 1'b0) ? mem_vaddr :
                        (csr_crmd_da == 1'b0 && csr_crmd_pg == 1'b1) ?
                        ((mem_vaddr[31:29] == csr_dmw0[31:29]) ? {csr_dmw0[27:25], mem_vaddr[28:0]}:
                         (mem_vaddr[31:29] == csr_dmw1[31:29]) ? {csr_dmw1[27:25], mem_vaddr[28:0]}:
                         mem_paddr_from_tlb) :
                        32'b0;   //Ŀǰδ      Ȩ ȼ 
assign tlbsign2 = (csr_crmd_da == 1'b1 && csr_crmd_pg == 1'b0) ? 2'b0 :
                        (csr_crmd_da == 1'b0 && csr_crmd_pg == 1'b1) ?
                        ((mem_vaddr[31:29] == csr_dmw0[31:29]) ? 2'b1:
                         (mem_vaddr[31:29] == csr_dmw1[31:29]) ? 2'b1:
                         2'b10) :
                        2'b0;   //Ŀǰδ      Ȩ ȼ 
assign mem_vaddr = alu_result;

assign data_uncached = (tlbsign2 == 2'b0) ? ((csr_crmd_datm == 2'b01) ? 1'b0 : 1'b1) :   //01һ�¿ɻ���
                       (tlbsign2 == 2'b1) ? ((mem_vaddr[31:29] == csr_dmw0[31:29]) ? ((csr_dmw0[5:4] == 2'b0) ? 1'b1 : 1'b0) : ((csr_dmw1[5:4] == 2'b0) ? 1'b1 : 1'b0)) :  //mat=0ǿ��ǻ���
                       (tlbsign2 == 2'b10) ? ((s1_mat == 2'b0) ? 1'b1 : 1'b0) :    //mat=0ǿ��ǻ���
                       1'b0;

assign st_data = forward_load_data2 ? mem_result : rkd_value_EX;
assign data_sram_wdata = (~data_req_get_ok)?(inst_st_b ? {4{st_data[ 7:0]}} :
                         inst_st_h ? {2{st_data[15:0]}} :
                         st_data[31:0]) : 32'b0;

reg [31:0] data_sram_rdata_reg;
always @(posedge clk) begin
    if (reset) begin
        data_sram_rdata_reg <= 32'b0;
    end
    else if (data_sram_data_ok) begin
        data_sram_rdata_reg <= data_sram_rdata;
    end
end

wire [31:0] data_sram_rdata_used;
assign data_sram_rdata_used = data_sram_data_ok ? data_sram_rdata : data_sram_rdata_reg;    
//MEM ׶ ѡ    ڴ  ж      ݵ   Ӧ    ?
assign data_sram_choose_b = ( {32{inst_ld_b_MEM}}
                              & (   ( {32{~exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {{24{data_sram_rdata_used[7]}}, data_sram_rdata_used[7:0]} )
                                  | ( {32{~exe_result_MEM[1] &  exe_result_MEM[0]}}
                                    & {{24{data_sram_rdata_used[15]}}, data_sram_rdata_used[15:8]} )
                                  | ( {32{ exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {{24{data_sram_rdata_used[23]}}, data_sram_rdata_used[23:16]} )
                                  | ( {32{ exe_result_MEM[1] &  exe_result_MEM[0]}}
                                    & {{24{data_sram_rdata_used[31]}}, data_sram_rdata_used[31:24]} )
                                )
                            )
                          | ( {32{inst_ld_bu_MEM}}
                              & (   ( {32{~exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {24'b0, data_sram_rdata_used[7:0]} )
                                  | ( {32{~exe_result_MEM[1] &  exe_result_MEM[0]}}
                                    & {24'b0, data_sram_rdata_used[15:8]} )
                                  | ( {32{ exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {24'b0, data_sram_rdata_used[23:16]} )
                                  | ( {32{ exe_result_MEM[1] &  exe_result_MEM[0]}}
                                    & {24'b0, data_sram_rdata_used[31:24]} )
                                )
                            );
assign data_sram_choose_h = ( {32{inst_ld_h_MEM}}
                              & (   ( {32{~exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {{16{data_sram_rdata_used[15]}}, data_sram_rdata_used[15:0]} )
                                  | ({32{ exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {{16{data_sram_rdata_used[31]}}, data_sram_rdata_used[31:16]} )
                                )
                            )
                          | ( {32{inst_ld_hu_MEM}}
                              & (   ( {32{~exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {16'b0,data_sram_rdata_used[15:0]} )
                                  | ( {32{ exe_result_MEM[1] & ~exe_result_MEM[0]}}
                                    & {16'b0,data_sram_rdata_used[31:16]} )
                                )
                            );

assign mem_result   = ({32{inst_ld_w_MEM}} & data_sram_rdata_used)
                    | ({32{inst_ld_b_MEM | inst_ld_bu_MEM}} & data_sram_choose_b)
                    | ({32{inst_ld_h_MEM | inst_ld_hu_MEM}} & data_sram_choose_h)
                    ;
assign csr_result = csr_rvalue & {32{|dest_MEM}};   //r0    д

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

//MEM ׶     Ҫд  Ĵ         ?, WB ׶    д  ?
assign rf_we    = (write_reg_MEM || res_from_csr)
                && ~(exception_flush || exception_flush_reg)
                && |dest_MEM;
assign rf_waddr = dest_MEM;
assign rf_wdata = final_result_MEM;


assign debug_wb_pc       = MEM_valid ? pc_MEM : 32'b0;
// assign debug_wb_rf_we    =(MEM_valid && (pc_MEM >= 32'h1c04a510 || pc_MEM < 32'h1c04a1d8 || pc_MEM >= 32'h1c0616b4 || pc_MEM < 32'h1c0615b8)) ? {4{rf_we}} : 4'b0;
assign debug_wb_rf_we    = MEM_valid ? {4{rf_we}} : 4'b0;
// assign debug_wb_rf_we    =(MEM_valid && ( pc_MEM < 32'h1c04a1d8 || (pc_MEM >= 32'h1c04a510 && pc_MEM < 32'h1c0615e8)  || pc_MEM >= 32'h1c0616b4)) ? {4{rf_we}} : 4'b0;
assign debug_wb_rf_wnum  = MEM_valid ? rf_waddr : 5'b0;
assign debug_wb_rf_wdata = MEM_valid ? rf_wdata : 32'b0;
// assign debug_wb_rf_wdata = MEM_valid ? ((pc_MEM == 32'h1c04a510 || pc_MEM == 32'h1c0616b4 ) ? 32'h1 : rf_wdata) : 32'b0; 

//CSR
//    CSR  дָ     CSR Ĳ         MEM      
//          CSRָ  ֮   CSRд     ͻ  CSRָ   rj      ָ  дGR  д      ?
//    CSRָ  дrd      ָ   GR  д      ?,     read after loadǰ  
always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        csr_num <= 14'b0;
    end
    else if (EX_valid && MEM_ready) begin
        if (inst_rdcntid) begin
            csr_num <= 14'h40;
        end
        else if (inst_tlbsrch) begin
            csr_num <= 14'h10;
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
        data_sram_addr_MEM <= mem_vaddr;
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

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_tlbsrch_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_tlbsrch_MEM <= inst_tlbsrch;
    end
    else if (MEM_valid && WB_ready) begin
        inst_tlbsrch_MEM <= 1'b0;
    end
end

always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        inst_tlbrd_MEM <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        inst_tlbrd_MEM <= inst_tlbrd;
    end
    else if (MEM_valid && WB_ready) begin
        inst_tlbrd_MEM <= 1'b0;
    end
end

//tlbָ  дCSR
//wvalue_from_tlbrd[89:80] = ASID_ASID
//wvalue_from_tlbrd[79:61] = TLBEHI_VPPN
//wvalue_from_tlbrd[60:34] = TLBELO0{PPN, G, MAT, PLV, D, V}
//wvalue_from_tlbrd[33:7] = TLBELO1{PPN, G, MAT, PLV, D, V}
//wvalue_from_tlbrd[6:0] = TLBIDX{NE, PS}
assign wvalue_from_tlbrd[89:80] = {10{inst_tlbrd_MEM && r_e}} & r_asid;
assign wvalue_from_tlbrd[79:61] = {19{inst_tlbrd_MEM && r_e}} & r_vppn;
assign wvalue_from_tlbrd[60:34] = {27{inst_tlbrd_MEM && r_e}}
                             & {r_ppn0, r_g, r_mat0, r_plv0, r_d0, r_v0};
assign wvalue_from_tlbrd[33:7] = {27{inst_tlbrd_MEM && r_e}}
                             & {r_ppn1, r_g, r_mat1, r_plv1, r_d1, r_v1};
assign wvalue_from_tlbrd[6] = inst_tlbrd_MEM & ~r_e;
assign wvalue_from_tlbrd[5:0] = {6{inst_tlbrd_MEM && r_e}} & r_ps;

//wvalue_from_tlbrd[4:0] = TLBIDX{NE, Index}
always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        wvalue_from_tlbsrch <= 5'b0;
    end
    else if (EX_valid && MEM_ready) begin
        if (inst_tlbsrch) begin
            wvalue_from_tlbsrch[4] <= ~s1_found;
            wvalue_from_tlbsrch[3:0] <= {4{s1_found}} & s1_index;
        end
    end
    else if (MEM_valid && WB_ready) begin
        wvalue_from_tlbsrch <= 5'b0;
    end
end

assign csr_re = inst_csr_rd_MEM || inst_csr_wr_MEM || inst_csr_xchg_MEM;
assign csr_we = inst_csr_wr_MEM || inst_csr_xchg_MEM;
assign csr_wvalue = inst_csr_wr_MEM ? rkd_value_MEM :
                    (rkd_value_MEM & csr_wmask) | (csr_rvalue & ~csr_wmask);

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
    .has_int_out(has_int),

    .CRMD_DA(csr_crmd_da),
    .CRMD_PG(csr_crmd_pg),
    .CRMD_PLV(csr_crmd_plv),    
    .CRMD_DATF(csr_crmd_datf),
    .CRMD_DATM(csr_crmd_datm),
    .DMW0(csr_dmw0),
    .DMW1(csr_dmw1),
    .ASID(csr_asid_asid),
    .TLBEHI_VPPN(csr_tlbehi_vppn),
    .TLBIDX(csr_tlbidx),
    .TLBELO0(csr_tlbelo0),
    .TLBELO1(csr_tlbelo1),
    .ESTAT_Ecode(csr_estat_ecode),

    .is_tlbsrch(inst_tlbsrch_MEM),
    .is_tlbrd(inst_tlbrd_MEM),
    .wvalue_from_tlbsrch(wvalue_from_tlbsrch),
    .wvalue_from_tlbrd(wvalue_from_tlbrd)
);

//exceptions and interrupts
//ID      ж ?, MEM       �    ж 
assign exception_valid = excp_ADEF_MEM || excp_ALE_MEM || excp_BRK_MEM || excp_INE_MEM
                       || excp_SYS_MEM || has_int_MEM || excp_PIF_MEM || excp_PIL_MEM || excp_PIS_MEM || excp_PPI_MEM || excp_PME_MEM || excp_TLBR_MEM;
assign ecode = has_int_MEM ? 6'h0 :
               excp_PIL_MEM ? 6'h1 :
               excp_PIS_MEM ? 6'h2 :
               excp_PIF_MEM ? 6'h3 :
               excp_PME_MEM ? 6'h4 :
               excp_PPI_MEM ? 6'h7 :
               excp_ADEF_MEM ? 6'h8 :
               excp_SYS_MEM ? 6'hB :
               excp_BRK_MEM ? 6'hC :
               excp_INE_MEM ? 6'hD :
               excp_ALE_MEM ? 6'h9 :
               excp_TLBR_MEM ? 6'h3F :
               6'h1A;
assign esubcode = 9'h000;
assign pc_at_exception = |pc_MEM ? pc_MEM :
                         |pc_EX ? pc_EX :
                         |pc_ID ? pc_ID :
                         |pc_IF ? pc_IF :
                         pc;
assign badv_wr_data = excp_PIF_MEM ? virpc_MEM : data_sram_addr_MEM;

assign exception_flush = exception_valid || inst_ertn_MEM || refetch_MEM;


always @(posedge clk) begin
    if (reset) begin
        exception_flush_reg = 1'b0;
        exception_target_pc_reg <= 32'b0;
    end
    else if (exception_flush && ~inst_sram_data_ok) begin
        exception_flush_reg = 1'b1;
        exception_target_pc_reg <= exception_valid ? eentry_addr_for_pc :
                                   inst_ertn_MEM ? era_addr_for_pc :
                                   refetch_MEM ? (virpc_MEM-4) :
                                   32'b0;
    end
    else if (inst_sram_data_ok) begin
        exception_flush_reg = 1'b0;
        exception_target_pc_reg <= 32'b0;
    end
end

//TLB
//TLBSRCHָ    EX             ?,    ÷ô ָ   TLB   Ҷ˿ ,   MEM         CSR
//TLBWR  TLBFILLָ    MEM       CSR      TLB
//TLBRDָ    MEM    TLB         CSR
//INVTLBָ    EX             ?,    ÷ô ָ   TLB   Ҷ˿ 
always @(posedge clk) begin
    if (reset || (exception_flush || exception_flush_reg)) begin
        write_tlb <= 1'b0;
    end
    else if (EX_valid && MEM_ready) begin
        write_tlb <= inst_tlbwr || inst_tlbfill;
    end
    else if (MEM_valid && WB_ready) begin
        write_tlb <= 1'b0;
    end
end

assign csr_asid_asid_data = ((inst_csr_wr_MEM || inst_csr_wr_MEM)
                            && (csr_num == 14'h18)) ? csr_wvalue[9:0] :
                            inst_tlbrd_MEM ? wvalue_from_tlbrd[89:80] :
                            csr_asid_asid;
assign csr_tlbehi_vppn_data = ((inst_csr_wr_MEM || inst_csr_wr_MEM)
                            && (csr_num == 14'h11)) ? csr_wvalue[31:13] :
                            inst_tlbrd_MEM ? wvalue_from_tlbrd[79:61] :
                            csr_tlbehi_vppn;

tlb u_tlb (
    .clk(clk),
    .rst(reset),   

    // search port 0 (for fetch)
    .s0_vppn(s0_vppn),
    .s0_va_bit12(s0_va_bit12),
    .s0_asid(s0_asid),
    .s0_found(s0_found),
    .s0_index(s0_index),
    .s0_ppn(s0_ppn),
    .s0_ps(s0_ps),
    .s0_plv(s0_plv),
    .s0_mat(s0_mat),
    .s0_d(s0_d),
    .s0_v(s0_v),

    // search port 1 (for load/store)
    .s1_vppn(s1_vppn),
    .s1_va_bit12(s1_va_bit12),
    .s1_asid(s1_asid),
    .s1_found(s1_found),
    .s1_index(s1_index),
    .s1_ppn(s1_ppn),
    .s1_ps(s1_ps),
    .s1_plv(s1_plv),
    .s1_mat(s1_mat),
    .s1_d(s1_d),
    .s1_v(s1_v),

    // invtlb opcode
    .invtlb_valid(invtlb_valid),
    .invtlb_op(invtlb_op),

    // write port
    .we(tlb_we),
    .w_index(w_index),
    .w_e(w_e),
    .w_vppn(w_vppn),
    .w_ps(w_ps),
    .w_asid(w_asid),
    .w_g(w_g),

    .w_ppn0(w_ppn0),
    .w_plv0(w_plv0),
    .w_mat0(w_mat0),
    .w_d0(w_d0),
    .w_v0(w_v0),

    .w_ppn1(w_ppn1),
    .w_plv1(w_plv1),
    .w_mat1(w_mat1),
    .w_d1(w_d1),
    .w_v1(w_v1),

    // read port
    .r_index(r_index),
    .r_e(r_e),
    .r_vppn(r_vppn),
    .r_ps(r_ps),
    .r_asid(r_asid),
    .r_g(r_g),

    .r_ppn0(r_ppn0),
    .r_plv0(r_plv0),
    .r_mat0(r_mat0),
    .r_d0(r_d0),
    .r_v0(r_v0),
    .r_ppn1(r_ppn1),
    .r_plv1(r_plv1),
    .r_mat1(r_mat1),
    .r_d1(r_d1),
    .r_v1(r_v1)
);

assign s0_vppn = nextpc[31:13];
assign s0_va_bit12 = nextpc[12];
assign s0_asid = csr_asid_asid;
assign pc_from_tlb = {32{s0_found}} & {s0_ppn, nextpc[11:0]};

assign s1_vppn = inst_invtlb ? (forward_load_data2 ? mem_result[31:13] :
                                forward_csr_data2 ? csr_result[31:13] :
                                rkd_value_EX[31:13]) :
                 inst_tlbsrch ? csr_tlbehi_vppn_data
                 : mem_vaddr[31:13];
assign s1_va_bit12 = mem_vaddr[12];
assign s1_asid = inst_invtlb ? (forward_load_data1 ? mem_result[9:0] :
                                forward_csr_data1 ? csr_result[9:0] :
                                rj_value_EX[9:0]) :
                 csr_asid_asid_data;
assign mem_paddr_from_tlb = {32{s1_found}} & {s1_ppn, mem_vaddr[11:0]};

assign invtlb_valid = inst_invtlb;
assign invtlb_op = inst_EX[4:0];

assign tlb_we = write_tlb;
assign w_index = csr_tlbidx[3:0];
assign w_e = ~csr_tlbidx[31] || (csr_estat_ecode == 6'h3f);
assign w_vppn = csr_tlbehi_vppn;
assign w_ps = csr_tlbidx[29:24];
assign w_asid = csr_asid_asid;
assign w_g = csr_tlbelo0[6];

assign w_ppn0 = csr_tlbelo0[27:8];
assign w_plv0 = csr_tlbelo0[3:2];
assign w_mat0 = csr_tlbelo0[5:4];
assign w_d0 = csr_tlbelo0[1];
assign w_v0 = csr_tlbelo0[0];

assign w_ppn1 = csr_tlbelo1[27:8];
assign w_plv1 = csr_tlbelo1[3:2];
assign w_mat1 = csr_tlbelo1[5:4];
assign w_d1 = csr_tlbelo1[1];
assign w_v1 = csr_tlbelo1[0];

assign r_index = csr_tlbidx[3:0];

endmodule
