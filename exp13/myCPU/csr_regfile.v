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
    output                         has_int_out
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


    //================================================================
    // 2. CSR Read Logic (Combinational)
    //================================================================
    // CSR addresses
    localparam CSR_CRMD   = 14'h0;
    localparam CSR_PRMD   = 14'h1;
    localparam CSR_ECFG   = 14'h4;
    localparam CSR_ESTAT  = 14'h5;
    localparam CSR_ERA    = 14'h6;
    localparam CSR_BADV   = 14'h7;
    localparam CSR_EENTRY = 14'h0c;
    localparam CSR_SAVE0  = 14'h30;
    localparam CSR_SAVE1  = 14'h31;
    localparam CSR_SAVE2  = 14'h32;
    localparam CSR_SAVE3  = 14'h33;
    localparam CSR_TID    = 14'h40;
    localparam CSR_TCFG   = 14'h41;
    localparam CSR_TVAL   = 14'h42;
    localparam CSR_TICLR  = 14'h44;

    // ����ѡ������������߼����޼�����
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
                      | ({32{csr_num == CSR_TICLR}} & 32'b0);

    // Output for pipeline control
    assign eentry_out = eentry;
    assign era_out    = era;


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
            crmd   <= 32'h00000008; // PLV=0, IE=0, DA=1
            prmd   <= 32'h0;
            ecfg   <= 32'h0;
            era    <= 32'h0;
            badv   <= 32'h0;
            eentry <= 32'h80000180; // Default exception entry address
            save0  <= 32'h0;
            save1  <= 32'h0;
            save2  <= 32'h0;
            save3  <= 32'h0;
            tid    <= 32'h0; // CoreID = cpuid[8:0]
            tcfg   <= 32'h0;
        end
        else begin
            // Exception/Interrupt Handling (highest priority)
            if (exception_valid) begin
                era       <= exception_pc;
                prmd[2:0] <= crmd[2:0];    // Save crmd_ie, crmd_plv to prmd_pie, prmd_pplv
                crmd[2:0] <= 3'b0;         // crmd_ie, crmd_plv

                // For address-related exceptions, save the bad address
                if (exception_ecode == 6'd8 /* ALE */ || exception_ecode == 6'd9 /* ADEF */) begin
                    badv <= (exception_ecode == 6'd8 && exception_esubcode == 9'd0) ?
                            exception_pc :  //ADEF
                            badv_wr_data;   //ADEM, ALE
                end
            end

            // ERTN Instruction Handling
            else if (is_ertn) begin
                crmd[2:0] <= prmd[2:0]; // Restore crmd_ie, crmd_plv from PRMD
            end

            // Normal CSR Write Instruction
            else if (csr_we) begin
                case (csr_num)
                    CSR_CRMD:   crmd <= csr_wvalue;
                    CSR_PRMD:   prmd <= csr_wvalue;
                    CSR_ECFG:   ecfg <= csr_wvalue;
                    CSR_ERA:    era <= csr_wvalue;
                    CSR_EENTRY: eentry <= {csr_wvalue[31:6], 6'b0};
                    CSR_SAVE0:  save0 <= csr_wvalue;
                    CSR_SAVE1:  save1 <= csr_wvalue;
                    CSR_SAVE2:  save2 <= csr_wvalue;
                    CSR_SAVE3:  save3 <= csr_wvalue;
                    CSR_TCFG:   tcfg <= csr_wvalue;
                    CSR_TID:    tid <= csr_wvalue;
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
