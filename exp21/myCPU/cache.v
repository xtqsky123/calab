module cache(
    input         clk,
    input         resetn,
    
    // CPU <-> Cache 接口
    input         valid,      // 请求有效
    input         op,         // 1: write, 0: read
    input         uncached,   // 1: uncached, 0: cached
    input  [ 7:0] index,      // addr[11:4]
    input  [19:0] tag,        // addr[31:12]
    input  [ 3:0] offset,     // addr[3:0]
    input  [ 3:0] wstrb,      // 写字节使能
    input  [31:0] wdata,      // 写数据
    output        addr_ok,    // 地址传输OK
    output        data_ok,    // 数据传输OK
    output [31:0] rdata,      // 读出的数据

    // AXI <-> Cache 接口
    // Read Channel
    output        rd_req,     // 读请求有效
    output [ 2:0] rd_type,    // 3'b100:CacheLine, 3'b010:Uncached
    output [31:0] rd_addr,    // 读请求地址
    input         rd_rdy,     // 读请求握手信号
    input         ret_valid,  // 返回数据有效
    input         ret_last,   // 返回数据最后一次传输
    input  [31:0] ret_data,   // 返回数据
    
    // Write Channel
    output        wr_req,     // 写请求有效
    output [ 2:0] wr_type,    // 3'b100:CacheLine, 3'b010:Uncached
    output [31:0] wr_addr,    // 写请求地址
    output [ 3:0] wr_wstrb,   // 写请求写使能
    output [127:0]wr_data,    // 写回的一行数据
    input         wr_rdy,     // 写请求握手信号
    input         wr_bvalid   // [新增] 写响应有效 (B通道)
);

    //=======================================================
    // 参数与信号定义
    //=======================================================
    wire rst = ~resetn;
    genvar i, j;

    // 主状态机状态定义
    parameter IDLE    = 5'b00001;
    parameter LOOKUP  = 5'b00010;
    parameter MISS    = 5'b00100;
    parameter REPLACE = 5'b01000;
    parameter REFILL  = 5'b10000;

    reg [4:0] curstate;
    reg [4:0] nxtstate;

    // Write Buffer 状态机定义
    parameter WRBUF_IDLE  = 2'b01;
    parameter WRBUF_WRITE = 2'b10;

    reg [1:0] wrbuf_curstate;
    reg [1:0] wrbuf_nxtstate;

    // 计数器与请求缓存
    reg [1:0] ret_cnt;          // 记录 Refill 返回数据的计数 (0-3)
    reg [69:0] req_buf;         // {uncached, op, wstrb, wdata, index, tag, offset}
    
    // 请求缓存拆包信号
    wire        uncached_r;
    wire        op_r;
    wire [ 3:0] wstrb_r;
    wire [31:0] wdata_r;
    wire [ 7:0] index_r;
    wire [19:0] tag_r;
    wire [ 3:0] offset_r;

    // RAM 信号
    wire        tag_we    [1:0];
    wire [ 7:0] tag_addr  [1:0];
    wire [19:0] tag_wdata [1:0]; 
    wire [19:0] tag_rdata [1:0];
    
    wire [ 3:0] data_bank_we    [1:0][3:0];
    wire [ 7:0] data_bank_addr  [1:0][3:0];
    wire [31:0] data_bank_wdata [1:0][3:0];
    wire [31:0] data_bank_rdata [1:0][3:0];

    // 元数据寄存器数组
    reg  [255:0] dirty_arr [1:0];
    reg  [255:0] valid_arr [1:0];
    
    // 替换策略与命中逻辑
    wire replace_way;           // 替换路选择 (LFSR)
    wire hit_write;             // 命中写信号
    wire hit_write_hazard;      // 写后读冲突检测
    wire [1:0] way_hit;         // 路命中信号
    wire cache_hit;             // Cache 命中信号
    wire [31:0] load_res;       // 读命中结果

    // [新增] 强序非缓存写状态追踪
    reg uncached_wr_pending;    // 表示有非缓存写请求已发出但未收到 bvalid

    //=======================================================
    // 核心逻辑实现
    //=======================================================

    // 请求缓存赋值
    assign {uncached_r, op_r, wstrb_r, wdata_r, index_r, tag_r, offset_r} = req_buf;

    // Tag 比较逻辑
    assign way_hit[0] = valid_arr[0][index_r] && (tag_rdata[0] == tag_r);
    assign way_hit[1] = valid_arr[1][index_r] && (tag_rdata[1] == tag_r);
    assign cache_hit  = (way_hit[0] || way_hit[1]) && !uncached_r;

    // 读数据选择
    assign load_res = data_bank_rdata[way_hit[1]][offset_r[3:2]]; 

    // 最终读数据输出 
    assign rdata = ret_valid ? ret_data : load_res;

    // Hit Write 判断
    assign hit_write = (curstate == LOOKUP) && cache_hit && op_r;

    // Hit Write Hazard 判断
    assign hit_write_hazard = ((curstate == LOOKUP) && hit_write && valid && ~op && {index, offset} == {index_r, offset_r}) || 
                              ((wrbuf_curstate == WRBUF_WRITE) && valid && ~op && (index == index_r && offset[3:2] == offset_r[3:2]));

    //-------------------------------------------------------
    // [新增] Uncached Write Pending 状态机
    //-------------------------------------------------------
    // 用于记录是否发起了非缓存写请求，但还在等待 AXI 总线的 BVALID 响应。
    // 在此期间，为了保证强序一致性，不允许接受新的 CPU 请求。
    always @(posedge clk) begin
        if (rst) begin
            uncached_wr_pending <= 1'b0;
        end
        else if (curstate == MISS && wr_rdy && uncached_r && op_r) begin
            // 在 MISS 状态成功发出了 Uncached Write 请求
            uncached_wr_pending <= 1'b1;
        end
        else if (wr_bvalid) begin
            // 收到写响应，清除 pending 状态
            uncached_wr_pending <= 1'b0;
        end
    end

    //-------------------------------------------------------
    // 主状态机
    //-------------------------------------------------------
    always @(posedge clk) begin
        if (rst) curstate <= IDLE;
        else     curstate <= nxtstate;
    end

    always @(*) begin
        case (curstate)
            IDLE: begin
                // [修改] 增加 !uncached_wr_pending 条件
                // 如果有未完成的非缓存写，阻塞新请求，保持在 IDLE
                if (valid && !hit_write_hazard && !uncached_wr_pending) 
                    nxtstate = LOOKUP;
                else                            
                    nxtstate = IDLE;
            end
            LOOKUP: begin
                // 1. 命中情况
                if (cache_hit && (!valid || hit_write_hazard))  nxtstate = IDLE;
                else if (cache_hit && valid)                    nxtstate = LOOKUP;
                
                // 2. Uncached 处理
                else if (uncached_r) begin
                    if (op_r) nxtstate = MISS;    // Uncached Store
                    else      nxtstate = REPLACE; // Uncached Load
                end
                
                // 3. Cache Miss 处理
                else if (dirty_arr[replace_way][index_r] && valid_arr[replace_way][index_r]) 
                          nxtstate = MISS;
                else      nxtstate = REPLACE;
            end
            MISS: begin
                // 等待写请求握手完成
                if (!wr_rdy) nxtstate = MISS;
                else begin
                    // Uncached Store 握手后直接回 IDLE，
                    // 但此时 uncached_wr_pending 会拉高，在 IDLE 阻塞后续请求
                    if (uncached_r) nxtstate = IDLE;
                    else            nxtstate = REPLACE;
                end
            end
            REPLACE: begin
                if (!rd_rdy) nxtstate = REPLACE;
                else         nxtstate = REFILL;
            end
            REFILL: begin
                if (ret_valid && ret_last) nxtstate = IDLE;
                else                       nxtstate = REFILL;
            end
            default: nxtstate = IDLE;
        endcase
    end

    //-------------------------------------------------------
    // Write Buffer 状态机
    //-------------------------------------------------------
    always @(posedge clk) begin
        if (rst) wrbuf_curstate <= WRBUF_IDLE;
        else     wrbuf_curstate <= wrbuf_nxtstate;
    end

    always @(*) begin
        case (wrbuf_curstate)
            WRBUF_IDLE: begin
                if (hit_write) wrbuf_nxtstate = WRBUF_WRITE;
                else           wrbuf_nxtstate = WRBUF_IDLE;
            end
            WRBUF_WRITE: begin
                if (hit_write) wrbuf_nxtstate = WRBUF_WRITE;
                else           wrbuf_nxtstate = WRBUF_IDLE;
            end
            default: wrbuf_nxtstate = WRBUF_IDLE;
        endcase
    end

    //-------------------------------------------------------
    // Write Buffer 数据锁存
    //-------------------------------------------------------
    reg  [48:0] write_buf; 
    wire        wrbuf_way;
    wire [ 7:0] wrbuf_index;
    wire [ 3:0] wrbuf_offset;
    wire [ 3:0] wrbuf_wstrb;
    wire [31:0] wrbuf_wdata;

    always @(posedge clk) begin
        if (rst) write_buf <= 49'b0;
        else if (hit_write) 
            write_buf <= {way_hit[1], index_r, offset_r, wstrb_r, wdata_r};
    end
    assign {wrbuf_way, wrbuf_index, wrbuf_offset, wrbuf_wstrb, wrbuf_wdata} = write_buf;

    //-------------------------------------------------------
    // Request Buffer
    //-------------------------------------------------------
    always @(posedge clk) begin
        if (rst) req_buf <= 70'b0;
        else if (valid && addr_ok) 
            req_buf <= {uncached, op, wstrb, wdata, index, tag, offset};
    end

    //-------------------------------------------------------
    // Refill 计数器
    //-------------------------------------------------------
    always @(posedge clk) begin
        if (rst) ret_cnt <= 2'b0;
        else if (ret_valid && !ret_last) ret_cnt <= ret_cnt + 1;
        else if (ret_valid && ret_last)  ret_cnt <= 2'b0;
    end

    //-------------------------------------------------------
    // LFSR
    //-------------------------------------------------------
    reg [2:0] lfsr;
    always @(posedge clk) begin
        if (rst) lfsr <= 3'b111;
        else if (ret_valid && ret_last) 
            lfsr <= {lfsr[0], lfsr[2] ^ lfsr[0], lfsr[1]};
    end
    assign replace_way = lfsr[0]; 

    //-------------------------------------------------------
    // Dirty Array & Valid Array
    //-------------------------------------------------------
    always @(posedge clk) begin
        if (rst) begin
            dirty_arr[0] <= 256'b0;
            dirty_arr[1] <= 256'b0;
        end else if (wrbuf_curstate == WRBUF_WRITE) begin
            dirty_arr[wrbuf_way][wrbuf_index] <= 1'b1;
        end else if (ret_valid && ret_last) begin
            if (!uncached_r)
                dirty_arr[replace_way][index_r] <= op_r;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            valid_arr[0] <= 256'b0;
            valid_arr[1] <= 256'b0;
        end else if (ret_valid && ret_last) begin
            if (!uncached_r)
                valid_arr[replace_way][index_r] <= 1'b1;
        end
    end

    //=======================================================
    // RAM 实例化与控制信号
    //=======================================================
    
    generate 
        for(i=0; i<2; i=i+1) begin : tag_rams
            TAG_RAM tag_ram_i(
                .clka (clk),
                .wea  (tag_we[i]),
                .addra(tag_addr[i]),
                .dina (tag_wdata[i]),
                .douta(tag_rdata[i])
            );
        end
    endgenerate

    assign tag_we[0] = ret_valid && ret_last && ~replace_way && ~uncached_r;
    assign tag_we[1] = ret_valid && ret_last &&  replace_way && ~uncached_r;
    assign tag_wdata[0] = tag_r;
    assign tag_wdata[1] = tag_r;
    assign tag_addr[0] = (curstate == IDLE || curstate == LOOKUP) ? index : index_r;
    assign tag_addr[1] = (curstate == IDLE || curstate == LOOKUP) ? index : index_r;

    generate
        for (i = 0; i < 2; i = i + 1) begin : data_ways
            for (j = 0; j < 4; j = j + 1) begin : data_banks
                DATA_Bank_RAM data_bank_ram_i(
                    .clka (clk),
                    .wea  (data_bank_we[i][j]),
                    .addra(data_bank_addr[i][j]),
                    .dina (data_bank_wdata[i][j]),
                    .douta(data_bank_rdata[i][j])
                );
            end
        end
    endgenerate

    generate
        for (i = 0; i < 4; i = i + 1) begin : bank_ctrl
            assign data_bank_addr[0][i] = (wrbuf_curstate == WRBUF_WRITE)?index_r:(curstate == IDLE || curstate == LOOKUP) ? index : index_r;
            assign data_bank_addr[1][i] = (wrbuf_curstate == WRBUF_WRITE)?index_r:(curstate == IDLE || curstate == LOOKUP) ? index : index_r;

            assign data_bank_wdata[0][i] = (wrbuf_curstate == WRBUF_WRITE) ? wrbuf_wdata : 
                                           (offset_r[3:2] != i || ~op_r)   ? ret_data : 
                                           {wstrb_r[3] ? wdata_r[31:24] : ret_data[31:24],
                                            wstrb_r[2] ? wdata_r[23:16] : ret_data[23:16],
                                            wstrb_r[1] ? wdata_r[15: 8] : ret_data[15: 8],
                                            wstrb_r[0] ? wdata_r[ 7: 0] : ret_data[ 7: 0]};
            
            assign data_bank_wdata[1][i] = (wrbuf_curstate == WRBUF_WRITE) ? wrbuf_wdata : 
                                           (offset_r[3:2] != i || ~op_r)   ? ret_data :
                                           {wstrb_r[3] ? wdata_r[31:24] : ret_data[31:24],
                                            wstrb_r[2] ? wdata_r[23:16] : ret_data[23:16],
                                            wstrb_r[1] ? wdata_r[15: 8] : ret_data[15: 8],
                                            wstrb_r[0] ? wdata_r[ 7: 0] : ret_data[ 7: 0]};

            assign data_bank_we[0][i] = {4{(wrbuf_curstate == WRBUF_WRITE) && (wrbuf_offset[3:2] == i) && ~wrbuf_way}} & wrbuf_wstrb
                                      | {4{ret_valid && (ret_cnt == i) && ~replace_way && ~uncached_r}} & 4'hf;
            
            assign data_bank_we[1][i] = {4{(wrbuf_curstate == WRBUF_WRITE) && (wrbuf_offset[3:2] == i) && wrbuf_way}} & wrbuf_wstrb
                                      | {4{ret_valid && (ret_cnt == i) && replace_way && ~uncached_r}} & 4'hf;
        end
    endgenerate

    //=======================================================
    // 模块输出信号逻辑
    //=======================================================
    
    assign wr_type  = uncached_r ? 3'b010 : 3'b100;
    assign rd_type  = uncached_r ? 3'b010 : 3'b100;
    
    assign rd_addr = uncached_r ? {tag_r, index_r, offset_r} 
                                : {tag_r, index_r, 4'b0000}; 
    
    assign wr_addr = uncached_r ? {tag_r, index_r, offset_r} 
                                : {tag_rdata[replace_way][19:0], index_r, 4'b0000};

    // 写请求控制
    reg wr_req_r;
    assign wr_req = wr_req_r;
    always @(posedge clk) begin
        if (rst) begin
            wr_req_r <= 1'b0;
        end 
        else if (wr_rdy) begin
            wr_req_r <= 1'b0;
        end
        else if ( (curstate == MISS && nxtstate == REPLACE) || // Dirty Eviction
                  (curstate == LOOKUP && nxtstate == MISS)  || // Uncached Store Start
                  (curstate == MISS && uncached_r) )           // Uncached Store Wait
        begin
            wr_req_r <= 1'b1; 
        end
    end

    assign rd_req = (curstate == REPLACE);

    assign wr_wstrb = uncached_r ? wstrb_r : 4'hf;
    assign wr_data  = uncached_r ? {96'b0, wdata_r} :
                      {data_bank_rdata[replace_way][3],
                       data_bank_rdata[replace_way][2],
                       data_bank_rdata[replace_way][1],
                       data_bank_rdata[replace_way][0]};

    // CPU握手信号
    // [修改] addr_ok 增加阻塞条件: 如果有未完成的非缓存写，不接收新地址
    assign addr_ok = (curstate == IDLE && !uncached_wr_pending) || 
                     (curstate == LOOKUP && valid && cache_hit && op) || 
                     (curstate == LOOKUP && valid && cache_hit && ~op && ~hit_write_hazard);
    
    assign data_ok = (curstate == LOOKUP && cache_hit) || 
                     (curstate == LOOKUP && op_r) || 
                     (~op_r && curstate == REFILL && ret_valid && 
                        (uncached_r ? 1'b1 : (ret_cnt == offset_r[3:2]))
                     );

endmodule