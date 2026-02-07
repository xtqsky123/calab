`define WORD_WIDTH 32

module csr_regfile(
    input                          clk,
    input                          rst,

    // CSR Read/Write Ports (from instruction decode/execute stage)
    input                          csr_re,         // Read enable for CSR
    input                          csr_we,         // Write enable for CSR
    input  [13:0]                  csr_num,        // CSR number
    input  [`WORD_WIDTH-1:0]       csr_wvalue,     // Data to write to CSR
    output [`WORD_WIDTH-1:0]       csr_rvalue,     // Data read from CSR

    // Exception/Interrupt Interface (from CPU pipeline)
    input                          exception_valid, // An exception or interrupt is occurring
    input  [5:0]                   exception_ecode, // Exception code
    input  [8:0]                   exception_esubcode, // Exception subcode
    input  [`WORD_WIDTH-1:0]       exception_pc,    // PC of the faulting instruction
    input  [`WORD_WIDTH-1:0]       badv_wr_data,    // Bad virtual address for ALE/ADEF

    // ERTN instruction interface
    input                          is_ertn,         // ertn instruction is executing

    // Outputs to control pipeline
    output [`WORD_WIDTH-1:0]       eentry_out,      // Exception entry address for PC redirect
    output [`WORD_WIDTH-1:0]       era_out,         // Exception return address for ertn
    output                         has_int_out,

    // Outputs for MMU
    output                         CRMD_DA,         // Direct Translation Mode
    output                         CRMD_PG,         // Mapped Translation Mode
    output [1:0]                   CRMD_PLV,        //find the level
    output [1:0]                   CRMD_DATF,
    output [1:0]                   CRMD_DATM,
    output [`WORD_WIDTH-1:0]       DMW0,            // Direct Mapping Window
    output [`WORD_WIDTH-1:0]       DMW1,
    output [9:0]                   ASID,            // Address Space Identifier
    output [18:0]                  TLBEHI_VPPN,
    output [31:0]                  TLBIDX,
    output [31:0]                  TLBELO0,
    output [31:0]                  TLBELO1,
    output [5:0]                   ESTAT_Ecode,

    input                          is_tlbsrch,
    input                          is_tlbrd,
    input  [4:0]                   wvalue_from_tlbsrch,
    input  [89:0]                  wvalue_from_tlbrd   // Combined data from tlb to write csr
);

    //================================================================
    // 1. CSR Register Declarations
    //================================================================
    reg [`WORD_WIDTH-1:0] crmd;
    reg [`WORD_WIDTH-1:0] prmd;
    reg [`WORD_WIDTH-1:0] estat;
    reg [`WORD_WIDTH-1:0] era;
    reg [`WORD_WIDTH-1:0] eentry;
    reg [`WORD_WIDTH-1:0] save0, save1, save2, save3;
    reg [`WORD_WIDTH-1:0] ecfg;
    reg [`WORD_WIDTH-1:0] badv;
    reg [`WORD_WIDTH-1:0] tid;
    reg [`WORD_WIDTH-1:0] tcfg;
    reg [`WORD_WIDTH-1:0] timer_cnt; // Internal timer counter
    reg [`WORD_WIDTH-1:0] dmw0, dmw1;
    reg [`WORD_WIDTH-1:0] asid;
    reg [`WORD_WIDTH-1:0] tlbehi;
    reg [`WORD_WIDTH-1:0] tlbelo0, tlbelo1;
    reg [`WORD_WIDTH-1:0] tlbidx;
    reg [`WORD_WIDTH-1:0] tlbrentry;


    //================================================================
    // 2. CSR Read Logic (Combinational)
    //================================================================
    // CSR addresses
    localparam CSR_CRMD      = 14'h0;
    localparam CSR_PRMD      = 14'h1;
    localparam CSR_ECFG      = 14'h4;
    localparam CSR_ESTAT     = 14'h5;
    localparam CSR_ERA       = 14'h6;
    localparam CSR_BADV      = 14'h7;
    localparam CSR_EENTRY    = 14'hc;
    localparam CSR_TLBIDX    = 14'h10;
    localparam CSR_TLBEHI    = 14'h11;
    localparam CSR_TLBELO0   = 14'h12;
    localparam CSR_TLBELO1   = 14'h13;
    localparam CSR_ASID      = 14'h18;
    localparam CSR_SAVE0     = 14'h30;
    localparam CSR_SAVE1     = 14'h31;
    localparam CSR_SAVE2     = 14'h32;
    localparam CSR_SAVE3     = 14'h33;
    localparam CSR_TID       = 14'h40;
    localparam CSR_TCFG      = 14'h41;
    localparam CSR_TVAL      = 14'h42;
    localparam CSR_TICLR     = 14'h44;
    localparam CSR_TLBRENTRY = 14'h88;
    localparam CSR_DMW0      = 14'h180;
    localparam CSR_DMW1      = 14'h181;

    assign csr_rvalue = ({32{csr_num == CSR_CRMD}} & {23'b0, crmd[8:0]})
                      | ({32{csr_num == CSR_PRMD}} & {28'b0, prmd[2:0]})
                      | ({32{csr_num == CSR_ECFG}} & {19'b0, ecfg[12:11], 1'b0, ecfg[9:0]})
                      | ({32{csr_num == CSR_ESTAT}} & {1'b0, estat[30:16], 3'b0, estat[12:11],
                                                       1'b0, estat[9:0]})
                      | ({32{csr_num == CSR_ERA}} & era)
                      | ({32{csr_num == CSR_BADV}} & badv)
                      | ({32{csr_num == CSR_EENTRY}} & eentry)
                      | ({32{csr_num == CSR_SAVE0}} & save0)
                      | ({32{csr_num == CSR_SAVE1}} & save1)
                      | ({32{csr_num == CSR_SAVE2}} & save2)
                      | ({32{csr_num == CSR_SAVE3}} & save3)
                      | ({32{csr_num == CSR_TID}} & tid)
                      | ({32{csr_num == CSR_TCFG}} & tcfg)
                      | ({32{csr_num == CSR_TVAL}} & timer_cnt)
                      | ({32{csr_num == CSR_TICLR}} & 32'b0)
                      | ({32{csr_num == CSR_DMW0}} & {dmw0[31:29], 1'b0, dmw0[27:25], 19'b0,
                                                      dmw0[5:3], 2'b0, dmw0[0]})
                      | ({32{csr_num == CSR_DMW1}} & {dmw1[31:29], 1'b0, dmw1[27:25], 19'b0,
                                                      dmw1[5:3], 2'b0, dmw1[0]})
                      | ({32{csr_num == CSR_ASID}} & {8'b0, asid[23:16], 6'b0, asid[9:0]})
                      | ({32{csr_num == CSR_TLBEHI}} & {tlbehi[31:13], 13'b0})
                      | ({32{csr_num == CSR_TLBELO0}} & tlbelo0)
                      | ({32{csr_num == CSR_TLBELO1}} & tlbelo1)
                      | ({32{csr_num == CSR_TLBIDX}} & {tlbidx[31], 1'b0, tlbidx[29:24], 8'b0,
                                                        tlbidx[15:0]})
                      | ({32{csr_num == CSR_TLBRENTRY}} & {tlbrentry[31:6], 6'b0});

    // Output for pipeline control
    assign eentry_out = (exception_ecode == 6'h3f) ? tlbrentry : eentry;
    assign era_out    = era;

    assign CRMD_DA = crmd[3];
    assign CRMD_PG = crmd[4];
    assign CRMD_PLV = crmd[1:0];
    assign CRMD_DATF = crmd[6:5];
    assign CRMD_DATM = crmd[8:7];
    assign DMW0 = dmw0;
    assign DMW1 = dmw1;
    assign ASID = asid[9:0];
    assign TLBEHI_VPPN = tlbehi[31:13];
    assign TLBIDX = tlbidx;
    assign TLBELO0 = tlbelo0;
    assign TLBELO1 = tlbelo1;
    assign ESTAT_Ecode = estat[21:16];

    //================================================================
    // 3. Wires for Interrupt and Exception Logic
    //================================================================
    wire timer_en = tcfg[0];
    wire timer_periodic = tcfg[1];
    wire [`WORD_WIDTH-1:0] timer_init_val = tcfg[31:2];

    // Timer Counter
    always @(posedge clk) begin
        if (rst) begin
            timer_cnt <= 32'hffffffff;
        end
        else if (csr_we && csr_num == CSR_TCFG && csr_wvalue[0]) begin
            timer_cnt <= {csr_wvalue[31:2], 2'b0};
        end
        else if (timer_en && timer_cnt != 32'hffffffff) begin
            if (timer_cnt == 32'b0 && timer_periodic) begin
                timer_cnt <= {timer_init_val, 2'b0};
            end
            else begin
                    timer_cnt <= timer_cnt - 1'b1;
            end
        end
    end

    //Interrupt detection
    wire [12:0] estat_is = estat[12:0];
    wire [12:0] ecfg_lie = ecfg[12:0];
    wire        crmd_ie  = crmd[2];
    assign has_int_out = ((estat_is & ecfg_lie) != 13'b0) && (crmd_ie == 1'b1);


    //================================================================
    // 4. CSR Write and State Update Logic (Synchronous)
    //================================================================
    always @(posedge clk) begin
        if (rst) begin
            // Reset state
            crmd      <= 32'h00000008; // PLV=0, IE=0, DA=1
            prmd      <= 32'h0;
            ecfg      <= 32'h0;
            era       <= 32'h0;
            badv      <= 32'h0;
            eentry    <= 32'h80000180; // Default exception entry address
            save0     <= 32'h0;
            save1     <= 32'h0;
            save2     <= 32'h0;
            save3     <= 32'h0;
            tid       <= 32'h0; // CoreID = cpuid[8:0]
            tcfg      <= 32'h0;
            dmw0      <= 32'h0;
            dmw1      <= 32'h0;
            asid      <= 32'h000a0000;
            tlbehi    <= 32'h0;
            tlbelo0   <= 32'h0;
            tlbelo1   <= 32'h0;
            tlbidx    <= 32'h0;
            tlbrentry <= 32'h0;
        end
        else begin
            // Exception/Interrupt Handling (highest priority)
            if (exception_valid) begin

                prmd[2:0] <= crmd[2:0];    // Save crmd_ie, crmd_plv to prmd_pie, prmd_pplv
                crmd[2:0] <= 3'b0;         // crmd_ie, crmd_plv

                if(exception_ecode == 6'h3)
                        era <= badv_wr_data;
                else
                        era <= exception_pc;

                // For address-related exceptions, save the bad address
                if (exception_ecode == 6'h8 /* ALE */ || exception_ecode == 6'h9 /* ADEF */) begin
                    badv <= (exception_ecode == 6'h8 && exception_esubcode == 9'h0) ?
                            exception_pc :  //ADEF
                            badv_wr_data;   //ADEM, ALE
                end

                // For TLB, address translation module
                if (exception_ecode == 6'h3f) begin
                    crmd[3] <= 1'b1;    //crmd_da
                    crmd[4] <= 1'b0;    //crmd_pg
                end 

                if(exception_ecode == 6'h1 ||exception_ecode == 6'h2 ||exception_ecode == 6'h3 ||exception_ecode == 6'h4 ||exception_ecode == 6'h7 ||exception_ecode == 6'h3F )begin
                        tlbehi[31:13] <= badv_wr_data[31:13];
                        badv <= badv_wr_data;
                end

            end

            // ERTN Instruction Handling
            else if (is_ertn) begin
                crmd[2:0] <= prmd[2:0]; // Restore crmd_ie, crmd_plv from PRMD
                if (estat[21:16] == 6'h3f) begin
                    crmd[3] <= 1'b0;    //crmd_da
                    crmd[4] <= 1'b1;    //crmd_pg
                end
            end

            // TLBRD Instruction write info from tlb
            else if (is_tlbsrch) begin
                tlbidx[31] <= wvalue_from_tlbsrch[4];
                tlbidx[3:0] <= wvalue_from_tlbsrch[3:0];
            end
            else if (is_tlbrd) begin
                asid[9:0] <= wvalue_from_tlbrd[89:80];
                tlbehi[31:13] <= wvalue_from_tlbrd[79:61];
                {tlbelo0[27:8], tlbelo0[6:0]} <= wvalue_from_tlbrd[60:34];
                {tlbelo1[27:8], tlbelo1[6:0]} <= wvalue_from_tlbrd[33:7];
                {tlbidx[31], tlbidx[29:24]} <= wvalue_from_tlbrd[6:0];
            end

            // Normal CSR Write Instruction
            else if (csr_we) begin
                case (csr_num)
                    CSR_CRMD:crmd <= csr_wvalue;
                    CSR_PRMD:      prmd <= csr_wvalue;
                    CSR_ECFG:      ecfg <= csr_wvalue;
                    CSR_ERA:       era <= csr_wvalue;
                    CSR_EENTRY:    eentry <= {csr_wvalue[31:6], 6'b0};
                    CSR_SAVE0:     save0 <= csr_wvalue;
                    CSR_SAVE1:     save1 <= csr_wvalue;
                    CSR_SAVE2:     save2 <= csr_wvalue;
                    CSR_SAVE3:     save3 <= csr_wvalue;
                    CSR_TCFG:      tcfg <= csr_wvalue;
                    CSR_TID:       tid <= csr_wvalue;
                    CSR_DMW0:      dmw0 <= csr_wvalue;
                    CSR_DMW1:      dmw1 <= csr_wvalue;
                    CSR_ASID:      asid[9:0] <= csr_wvalue[9:0];
                    CSR_TLBEHI:    tlbehi <= csr_wvalue;
                    CSR_TLBELO0:   tlbelo0 <= csr_wvalue;
                    CSR_TLBELO1:   tlbelo1 <= csr_wvalue;
                    CSR_TLBIDX:    tlbidx  <= csr_wvalue;
                    CSR_TLBRENTRY: tlbrentry <= csr_wvalue;
                    default: ;
                endcase
            end
        end
    end

    //ESTAT
    always @(posedge clk) begin
        if (rst) begin
            estat <= 32'b0;
        end
        else if (csr_we && csr_num == CSR_ESTAT) begin
            estat[1:0] <= csr_wvalue[1:0];
        end

        if (timer_cnt == 32'b0) begin
            estat[11] <= 1'b1;
        end
        else if (csr_we && csr_num == CSR_TICLR && csr_wvalue[0]) begin
            estat[11] <= 1'b0;
        end

        if (exception_valid) begin
            estat[30:16] <= {exception_esubcode, exception_ecode};
        end
    end

endmodule
