module bridge_sram_axi(
    input         aclk,
    input         aresetn,

    // AXI Read Address Channel
    output [ 3:0] arid,
    output [31:0] araddr,
    output [ 7:0] arlen,
    output [ 2:0] arsize,
    output [ 1:0] arburst,
    output [ 1:0] arlock,
    output [ 3:0] arcache,
    output [ 2:0] arprot,
    output        arvalid,
    input         arready,

    // AXI Read Data Channel
    input  [ 3:0] rid,
    input  [31:0] rdata,
    input  [ 1:0] rresp,
    input         rlast,
    input         rvalid,
    output        rready,

    // AXI Write Address Channel
    output [ 3:0] awid,
    output [31:0] awaddr,
    output [ 7:0] awlen,
    output [ 2:0] awsize,
    output [ 1:0] awburst,
    output [ 1:0] awlock,
    output [ 3:0] awcache,
    output [ 2:0] awprot,
    output        awvalid,
    input         awready,

    // AXI Write Data Channel
    output [ 3:0] wid,
    output [31:0] wdata,
    output [ 3:0] wstrb,
    output        wlast,
    output        wvalid,
    input         wready,

    // AXI Write Response Channel
    input  [ 3:0] bid,
    input  [ 1:0] bresp,
    input         bvalid,
    output        bready,

    // ICache Interface (Read Only)
    input         icache_rd_req,
    input  [ 2:0] icache_rd_type,
    input  [31:0] icache_rd_addr,
    output        icache_rd_rdy,
    output        icache_ret_valid,
    output        icache_ret_last,
    output [31:0] icache_ret_data,

    // DCache Read Interface
    input         dcache_rd_req,
    input  [ 2:0] dcache_rd_type,
    input  [31:0] dcache_rd_addr,
    output        dcache_rd_rdy,
    output        dcache_ret_valid,
    output        dcache_ret_last,
    output [31:0] dcache_ret_data,

    // DCache Write Interface
    input         dcache_wr_req,
    input  [ 2:0] dcache_wr_type,
    input  [31:0] dcache_wr_addr,
    input  [ 3:0] dcache_wr_wstrb,
    input [127:0] dcache_wr_data,
    output        dcache_wr_rdy,
    output        dcache_wr_bvalid   // [新增] 写响应信号
);

    //================================================================
    // AXI 固定参数定义
    //================================================================
    assign arburst = 2'b01; // INCR
    assign arlock  = 2'b00;
    assign arcache = 4'b0000;
    assign arprot  = 3'b000;

    assign awburst = 2'b01; // INCR
    assign awlock  = 2'b00;
    assign awcache = 4'b0000;
    assign awprot  = 3'b000;
    
    // ID 定义: 0=Instruction, 1=Data
    localparam ID_ICACHE = 4'd0;
    localparam ID_DCACHE = 4'd1;

    // AXI Size: 4 bytes (32-bit bus)
    localparam SIZE_4B = 3'b010;
    assign arsize = SIZE_4B;
    assign awsize = SIZE_4B;

    // AXI Len:
    // 3'b100 (Cache Line 16B) -> 4 beats -> len = 3
    // 3'b010 (Uncached 4B)    -> 1 beat  -> len = 0
    // 注意：Cache 模块输出 type=3'b100 代表 Line, type=3'b010 代表 Uncached
    
    //================================================================
    // 读通道逻辑 (Read Channel)
    //================================================================
    
    // --- 1. 读请求仲裁 (AR Channel) ---
    // 简单的状态机处理 AR 请求
    reg [1:0] ar_state;
    localparam AR_IDLE = 2'd0;
    localparam AR_SEND = 2'd1;

    // 锁存当前服务的请求信息
    reg [31:0] ar_addr_reg;
    reg [ 3:0] ar_id_reg;
    reg [ 7:0] ar_len_reg;
    
    // 仲裁逻辑: DCache 优先
    wire read_req_avail = dcache_rd_req || icache_rd_req;
    wire dcache_win     = dcache_rd_req; // 只要 DCache 有请求就优先

    always @(posedge aclk) begin
        if (~aresetn) begin
            ar_state <= AR_IDLE;
            ar_addr_reg <= 32'b0;
            ar_id_reg   <= 4'b0;
            ar_len_reg  <= 8'b0;
        end else begin
            case (ar_state)
                AR_IDLE: begin
                    if (read_req_avail) begin
                        ar_state <= AR_SEND;
                        if (dcache_win) begin
                            ar_addr_reg <= dcache_rd_addr;
                            ar_id_reg   <= ID_DCACHE;
                            // 3'b100(Line)->3, 3'b010(Uncached)->0
                            ar_len_reg  <= (dcache_rd_type == 3'b100) ? 8'd3 : 8'd0; 
                        end else begin
                            ar_addr_reg <= icache_rd_addr;
                            ar_id_reg   <= ID_ICACHE;
                            ar_len_reg  <= (icache_rd_type == 3'b100) ? 8'd3 : 8'd0;
                        end
                    end
                end
                AR_SEND: begin
                    if (arready) begin
                        ar_state <= AR_IDLE;
                    end
                end
                default: ar_state <= AR_IDLE;
            endcase
        end
    end

    // AXI AR 输出
    assign arid    = ar_id_reg;
    assign araddr  = ar_addr_reg;
    assign arlen   = ar_len_reg;
    assign arvalid = (ar_state == AR_SEND);

    // Cache 握手信号 (rd_rdy)
    // 当 AXI 握手成功(arready=1)时，向对应的 Cache 发送 rdy
    assign dcache_rd_rdy = (ar_state == AR_SEND && arready && ar_id_reg == ID_DCACHE);
    assign icache_rd_rdy = (ar_state == AR_SEND && arready && ar_id_reg == ID_ICACHE);


    // --- 2. 读响应路由 (R Channel) ---
    // AXI Rready 始终准备好 (简化设计，假设 Cache 能吞吐)
    assign rready = 1'b1;

    // 根据 RID 路由数据
    // ICache 接口
    assign icache_ret_valid = rvalid && (rid == ID_ICACHE);
    assign icache_ret_last  = rlast;
    assign icache_ret_data  = rdata;

    // DCache 接口
    assign dcache_ret_valid = rvalid && (rid == ID_DCACHE);
    assign dcache_ret_last  = rlast;
    assign dcache_ret_data  = rdata;


    //================================================================
    // 写通道逻辑 (Write Channel)
    //================================================================
    
    // DCache 输出的是 128 位数据，AXI 总线是 32 位
    // 需要将 128 位拆分为 4 次 32 位传输 (对于 Cache Line 写回)
    // 或者 1 次 32 位传输 (对于 Uncached Store)

    reg [2:0] w_state;
    localparam W_IDLE  = 3'd0;
    localparam W_AW    = 3'd1;
    localparam W_DATA  = 3'd2;
    localparam W_RESP  = 3'd3;

    reg [31:0] aw_addr_reg;
    reg [ 7:0] aw_len_reg;
    reg [127:0] w_data_buf;  // 缓存 128位数据
    reg [ 3:0]  w_strb_reg;  // 缓存写掩码(Uncached用)
    reg [ 1:0]  w_cnt;       // 突发传输计数

    always @(posedge aclk) begin
        if (~aresetn) begin
            w_state <= W_IDLE;
            aw_addr_reg <= 32'b0;
            aw_len_reg  <= 8'b0;
            w_data_buf  <= 128'b0;
            w_strb_reg  <= 4'b0;
            w_cnt       <= 2'b0;
        end else begin
            case (w_state)
                W_IDLE: begin
                    if (dcache_wr_req) begin
                        w_state <= W_AW;
                        aw_addr_reg <= dcache_wr_addr;
                        // 锁存数据
                        w_data_buf  <= dcache_wr_data;
                        w_strb_reg  <= dcache_wr_wstrb;
                        // 设定长度
                        // 3'b100(Line)->3 (4 beats), 3'b010(Uncached)->0 (1 beat)
                        aw_len_reg  <= (dcache_wr_type == 3'b100) ? 8'd3 : 8'd0;
                        w_cnt <= 2'b0;
                    end
                end
                W_AW: begin
                    // 发送地址
                    if (awready) begin
                        w_state <= W_DATA;
                    end
                end
                W_DATA: begin
                    // 发送数据
                    if (wready) begin
                        if (w_cnt == aw_len_reg[1:0]) begin
                            w_state <= W_RESP;
                        end else begin
                            w_cnt <= w_cnt + 1;
                        end
                    end
                end
                W_RESP: begin
                    // 等待响应
                    if (bvalid) begin
                        w_state <= W_IDLE;
                    end
                end
                default: w_state <= W_IDLE;
            endcase
        end
    end

    // --- AW 通道输出 ---
    assign awid    = ID_DCACHE;
    assign awaddr  = aw_addr_reg;
    assign awlen   = aw_len_reg;
    assign awvalid = (w_state == W_AW);

    // --- W 通道输出 ---
    assign wid     = ID_DCACHE;
    
    // 数据多路选择器 (根据计数器选择 32位)
    // 注意：Uncached 数据通常放在低 32 位 (由 Cache 模块处理)
    // Cached Line 数据也是从低位开始传输 (AXI INCR 模式)
    assign wdata = (w_cnt == 2'd0) ? w_data_buf[31:0]   :
                   (w_cnt == 2'd1) ? w_data_buf[63:32]  :
                   (w_cnt == 2'd2) ? w_data_buf[95:64]  :
                                     w_data_buf[127:96];

    // WSTRB 控制
    // 如果是 Cached Line (len=3), 总是全写 (4'hf)
    // 如果是 Uncached (len=0), 使用锁存的 wstrb
    assign wstrb = (aw_len_reg == 8'd3) ? 4'hf : w_strb_reg;

    assign wlast   = (w_state == W_DATA) && (w_cnt == aw_len_reg[1:0]);
    assign wvalid  = (w_state == W_DATA);

    // --- B 通道输出 ---
    assign bready = 1'b1; // 始终准备好接收写响应

    // Cache 握手信号
    // 写请求握手：在 IDLE 状态接收到请求时立刻握手 (或者等到地址握手完成，这里选择立即握手简化 Cache 逻辑)
    // 注意：Cache 模块需要在收到 rdy 后撤销 req。
    // 为了防止 Cache 在 Bridge 忙碌时认为请求已接受，只有在 IDLE -> AW 转换时产生 rdy
    assign dcache_wr_rdy = (w_state == W_IDLE && dcache_wr_req);

    // [新增] 写响应信号透传
    // 当收到 AXI 的 bvalid 时，传递给 DCache
    // 只有 DCache 会写，所以直接传
    assign dcache_wr_bvalid = (w_state == W_RESP && bvalid);

endmodule