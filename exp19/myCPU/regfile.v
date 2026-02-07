module regfile(
    input  wire        clk,
    // READ PORT 1
    input  wire [ 4:0] raddr1,
    output wire [31:0] rdata1,
    // READ PORT 2
    input  wire [ 4:0] raddr2,
    output wire [31:0] rdata2,
    // WRITE PORT
    input  wire        we,       //write enable, HIGH valid
    input  wire [ 4:0] waddr,
    input  wire [31:0] wdata
);
reg [31:0] rf[31:0];


(* mark_debug = "true" *) wire [31:0] debug_rf_0;
assign debug_rf_0 = rf[0];

(* mark_debug = "true" *) wire [31:0] debug_rf_1;
assign debug_rf_1 = rf[1];

(* mark_debug = "true" *) wire [31:0] debug_rf_4;
assign debug_rf_4 = rf[4];

(* mark_debug = "true" *) wire [31:0] debug_rf_5;
assign debug_rf_5 = rf[5];

(* mark_debug = "true" *) wire [31:0] debug_rf_7;
assign debug_rf_7 = rf[7];

(* mark_debug = "true" *) wire [31:0] debug_rf_12;
assign debug_rf_12 = rf[12];

(* mark_debug = "true" *) wire [31:0] debug_rf_13;
assign debug_rf_13 = rf[13];

(* mark_debug = "true" *) wire [31:0] debug_rf_14;
assign debug_rf_14 = rf[14];

(* mark_debug = "true" *) wire [31:0] debug_rf_15;
assign debug_rf_15 = rf[15];

(* mark_debug = "true" *) wire [31:0] debug_rf_17;
assign debug_rf_17 = rf[17];

(* mark_debug = "true" *) wire [31:0] debug_rf_19;
assign debug_rf_19 = rf[19];

(* mark_debug = "true" *) wire [31:0] debug_rf_25;
assign debug_rf_25 = rf[25];

(* mark_debug = "true" *) wire [31:0] debug_rf_26;
assign debug_rf_26 = rf[26];

(* mark_debug = "true" *) wire [31:0] debug_rf_27;
assign debug_rf_27 = rf[27];

(* mark_debug = "true" *) wire [31:0] debug_rf_30;
assign debug_rf_30 = rf[30];

//WRITE
always @(posedge clk) begin
    if (we && waddr != 5'b0)
        rf[waddr] <= wdata;
end

//READ OUT 1
assign rdata1 = (raddr1==5'b0) ? 32'b0 : rf[raddr1];

//READ OUT 2
assign rdata2 = (raddr2==5'b0) ? 32'b0 : rf[raddr2];

endmodule
