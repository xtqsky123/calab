`define WORD_WIDTH 32

module csr_regfile(
    input                          clk,
    input                          rst,

    // CSR Read/Write Ports (from instruction decode/execute stage)
    input                          csr_rd_en,      // Read enable for CSR
    input                          csr_wr_en,      // Write enable for CSR
    input  [13:0]                  csr_raddr,       // CSR read address
    input  [13:0]                  csr_waddr,        //CSR write address
    input  [`WORD_WIDTH-1:0]       csr_wr_data,    // Data to write to CSR
    output [`WORD_WIDTH-1:0]       csr_rd_data,    // Data read from CSR

    // Exception/Interrupt Interface (from CPU pipeline)
    input                          exception_valid, // An exception or interrupt is occurring
    input  [5:0]                   exception_ecode, // Exception code
    input  [8:0]                   exception_esubcode, // Exception subcode
    input  [`WORD_WIDTH-1:0]       exception_pc,    // PC of the faulting instruction
    input  [`WORD_WIDTH-1:0]       badv_wr_data,    // Bad virtual address for ALE/ADEF
    
    // ERTN instruction interface
    input                          is_ertn,        // ertn instruction is executing

    // Hardware/Software Interrupt Inputs
    input [10:0]                   irq_in,         // External interrupts [7:0], Software interrupts [9:8], Timer interrupt [10]

    // Outputs to control pipeline
    output [`WORD_WIDTH-1:0]       eentry_out,     // Exception entry address for PC redirect
    output [`WORD_WIDTH-1:0]       era_out         // Exception return address for ertn
);

    //================================================================
    // 1. CSR Register Declarations
    //================================================================
    reg [`WORD_WIDTH-1:0] crmd;
    reg [`WORD_WIDTH-1:0] prmd;
    reg [`WORD_WIDTH-1:0] ecfg;
    reg [`WORD_WIDTH-1:0] estat;
    reg [`WORD_WIDTH-1:0] era;
    reg [`WORD_WIDTH-1:0] badv;
    reg [`WORD_WIDTH-1:0] eentry;
    reg [`WORD_WIDTH-1:0] save0, save1, save2, save3;
    reg [`WORD_WIDTH-1:0] tid;
    reg [`WORD_WIDTH-1:0] tcfg;
    reg [`WORD_WIDTH-1:0] tval_counter; // Internal timer counter
    
    // Performance counter (64-bit)
    reg [63:0] cycle_counter;


    //================================================================
    // 2. CSR Read Logic (Combinational)
    //================================================================
    // CSR addresses defined as localparams at the top
    localparam CSR_CRMD   = 14'h0;
    localparam CSR_PRMD   = 14'h1;
    localparam CSR_ECFG   = 14'h4;
    localparam CSR_ESTAT  = 14'h5;
    localparam CSR_ERA    = 14'h6;
    localparam CSR_BADV   = 14'h7;
    localparam CSR_EENTRY = 14'h0c;
    localparam CSR_TID    = 14'h40;
    localparam CSR_TCFG   = 14'h41;
    localparam CSR_TVAL   = 14'h42;
    localparam CSR_TICLR  = 14'h44;
    localparam CSR_SAVE0  = 14'h30;
    localparam CSR_SAVE1  = 14'h31;
    localparam CSR_SAVE2  = 14'h32;
    localparam CSR_SAVE3  = 14'h33;
    localparam CSR_CNTL   = 14'h18;
    localparam CSR_CNTH   = 14'h19;
    localparam CSR_CNTID  = 14'h1C;

    assign csr_rd_data = (csr_raddr == CSR_CRMD)   ? crmd :
                         (csr_raddr == CSR_PRMD)   ? prmd :
                         (csr_raddr == CSR_ECFG)   ? ecfg :
                         (csr_raddr == CSR_ESTAT)  ? estat :
                         (csr_raddr == CSR_ERA)    ? era :
                         (csr_raddr == CSR_BADV)   ? badv :
                         (csr_raddr == CSR_EENTRY) ? eentry :
                         (csr_raddr == CSR_SAVE0)  ? save0 :
                         (csr_raddr == CSR_SAVE1)  ? save1 :
                         (csr_raddr == CSR_SAVE2)  ? save2 :
                         (csr_raddr == CSR_SAVE3)  ? save3 :
                         (csr_raddr == CSR_TID)    ? tid :
                         (csr_raddr == CSR_TCFG)   ? tcfg :
                         (csr_raddr == CSR_TVAL)   ? tval_counter :
                         (csr_raddr == CSR_TICLR)  ? 32'b0 : // TICLR is write-only
                         (csr_raddr == CSR_CNTL)   ? cycle_counter[31:0] :
                         (csr_raddr == CSR_CNTH)   ? cycle_counter[63:32] :
                         (csr_raddr == CSR_CNTID)  ? 32'b0 : // Assuming a simple counter
                         32'b0; // Default to 0 for unimplemented/unknown CSR

    // Output for pipeline control
    assign eentry_out = eentry;
    assign era_out    = era;

    //================================================================
    // 3. Wires for Interrupt and Exception Logic
    //================================================================
    wire timer_en = tcfg[0];
    wire [`WORD_WIDTH-1:0] timer_init_val = tcfg[31:2]; // Use upper bits for init value
    wire timer_irq = estat[11]; // Timer interrupt is bit 11 in ESTAT

    wire [10:0] final_irq;
    // Interrupt enable from ECFG and global enable from CRMD
    assign final_irq = irq_in & ecfg[10:0] & {11{crmd[2]}};


    //================================================================
    // 4. CSR Write and State Update Logic (Synchronous)
    //================================================================
    always @(posedge clk) begin
        if (rst) begin
            // Reset state
            crmd   <= 32'h00000008; // PLV=0, IE=0
            prmd   <= 32'h0;
            ecfg   <= 32'h0;
            estat  <= 32'h0;
            era    <= 32'h0;
            badv   <= 32'h0;
            eentry <= 32'h80000180; // Default exception entry address
            save0  <= 32'h0;
            save1  <= 32'h0;
            save2  <= 32'h0;
            save3  <= 32'h0;
            tid    <= 32'h0; // Example Timer ID
            tcfg   <= 32'h0;
            tval_counter <= 32'h0;
            cycle_counter <= 64'h0;
        end else begin
            // Free-running 64-bit cycle counter
            cycle_counter <= cycle_counter + 1;

            // Timer Counter Logic
            if (timer_en) begin
                if (tval_counter == 0) begin
                    tval_counter <= timer_init_val;
                    if (timer_init_val != 0) begin
                        estat[11] <= 1'b1; // Set timer interrupt pending bit
                    end
                end else begin
                    tval_counter <= tval_counter - 1;
                end
            end

            // Exception/Interrupt Handling (highest priority)
            if (exception_valid) begin
                era    <= exception_pc ;    // 1. Save faulting PC to ERA
                prmd[2:0]  <= crmd[2:0];            // 2. Save current CRMD to PRMD
                crmd[2:0]<= 3'b0;             // 3. Disable global interrupts in CRMD
                // crmd[1:0] <= 2'b00;      // 4. Enter PLV0 (kernel mode) - if PLV is implemented
                
                estat[31:16] <= {1'b0,exception_esubcode,exception_ecode}; // 5. Set Ecode and Esubcode in ESTAT
                
                // For address-related exceptions, save the bad address
                // Assuming specific ecodes for ADEF and ALE
                if (exception_ecode == 6'd8 /* ALE */ || exception_ecode == 6'd9 /* ADEF */) begin
                    badv <= badv_wr_data;
                end
            end
            // ERTN Instruction Handling
            else if (is_ertn) begin
                crmd[2:0] <= prmd[2:0]; // Restore previous mode from PRMD
            end
            // Normal CSR Write Instruction
            else if (csr_wr_en) begin
                case (csr_waddr)
                    CSR_CRMD:   crmd <= csr_wr_data;
                    CSR_PRMD:   prmd <= csr_wr_data;
                    CSR_ECFG:   ecfg <= csr_wr_data;
                    CSR_ERA:    era <= csr_wr_data;
                    CSR_EENTRY: eentry <= csr_wr_data;
                    CSR_BADV:   badv <= csr_wr_data;
                    CSR_SAVE0:  save0 <= csr_wr_data;
                    CSR_SAVE1:  save1 <= csr_wr_data;
                    CSR_SAVE2:  save2 <= csr_wr_data;
                    CSR_SAVE3:  save3 <= csr_wr_data;
                    CSR_TCFG: begin
                        tcfg <= csr_wr_data;
                        // If timer is enabled with a new config, reset the counter
                        if (csr_wr_data[0]) begin
                            tval_counter <= csr_wr_data[31:2];
                        end
                    end
                    CSR_TICLR: begin
                        if (csr_wr_data[0]) begin
                            estat[11] <= 1'b0; // Clear timer interrupt pending bit
                        end
                    end
                    // ESTAT is special. Some bits are read-only, some are writable.
                    // Here we allow software interrupts to be set.
                    CSR_ESTAT: begin
                        estat[9:8] <= csr_wr_data[9:8]; // Allow writing to Software Interrupt bits
                    end
                    // Other CSRs might be read-only or have special write behavior
                    default: ;
                endcase
            end
        end
    end

endmodule