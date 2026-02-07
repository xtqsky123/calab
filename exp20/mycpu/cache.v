module cache(
    input         clk,
    input         resetn,
    
    // CPU <-> Cache 接口
    input         valid,      // 请求有效
    input         op,         // 1: write, 0: read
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
    output [ 2:0] rd_type,    // 请求类型: 3'b100 (Cache Line)
    output [31:0] rd_addr,    // 读请求地址
    input         rd_rdy,     // 读请求握手信号
    input         ret_valid,  // 返回数据有效
    input         ret_last,   // 返回数据最后一次传输
    input  [31:0] ret_data,   // 返回数据
    
    // Write Channel
    output        wr_req,     // 写请求有效
    output [ 2:0] wr_type,    // 请求类型: 3'b100 (Cache Line)
    output [31:0] wr_addr,    // 写请求地址
    output [ 3:0] wr_wstrb,   // 写请求写使能 (固定为4'hf)
    output [127:0]wr_data,    // 写回的一行数据
    input         wr_rdy      // 写请求握手信号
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
    reg [68:0] req_buf;         // 请求缓存: {op, wstrb, wdata, index, tag, offset}
    
    // 请求缓存拆包信号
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

    //=======================================================
    // 核心逻辑实现
    //=======================================================

    // 请求缓存赋值
    assign {op_r, wstrb_r, wdata_r, index_r, tag_r, offset_r} = req_buf;

    // Tag 比较逻辑
    // 判断Valid位且Tag匹配
    assign way_hit[0] = valid_arr[0][index_r] && (tag_rdata[0] == tag_r);
    assign way_hit[1] = valid_arr[1][index_r] && (tag_rdata[1] == tag_r);
    assign cache_hit  = way_hit[0] || way_hit[1];

    // 读数据选择 (命中时)
    // 根据命中的路号和偏移量选择对应的Bank数据
    assign load_res = data_bank_rdata[way_hit[1]][offset_r[3:2]]; 

    // 最终读数据输出 (Refill时直通返回数据，否则取Cache读出数据)
    assign rdata = ret_valid ? ret_data : load_res;

    // Hit Write 判断
    // 当前在LOOKUP状态，Cache命中，且是写操作
    assign hit_write = (curstate == LOOKUP) && cache_hit && op_r;

    // Hit Write Hazard 判断 (解决RAW冲突)
    // 1. 当前是LOOKUP且发生Hit Write，同时新请求是读同一地址
    // 2. Write Buffer正在写，同时新请求是读同一行同一Bank
    assign hit_write_hazard = ((curstate == LOOKUP) && hit_write && valid && ~op && {index, offset} == {index_r, offset_r}) || 
                              ((wrbuf_curstate == WRBUF_WRITE) && valid && ~op && (index == index_r && offset[3:2] == offset_r[3:2]));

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
                if (valid && !hit_write_hazard) nxtstate = LOOKUP;
                else                            nxtstate = IDLE;
            end
            LOOKUP: begin
                // 如果命中且没有新的冲突请求，返回IDLE；如果有新请求继续LOOKUP
                if (cache_hit && (!valid || hit_write_hazard))  nxtstate = IDLE;
                else if (cache_hit && valid)                    nxtstate = LOOKUP;
                // 未命中：如果待替换行是脏的且有效，去MISS(准备写回)，否则去REPLACE(读新行)
                else if (dirty_arr[replace_way][index_r] && valid_arr[replace_way][index_r]) 
                                                                nxtstate = MISS;
                else                                            nxtstate = REPLACE;
            end
            MISS: begin
                // 等待写请求握手完成 (wr_rdy)
                if (!wr_rdy) nxtstate = MISS;
                else         nxtstate = REPLACE;
            end
            REPLACE: begin
                // 等待读请求握手完成 (rd_rdy)
                if (!rd_rdy) nxtstate = REPLACE;
                else         nxtstate = REFILL;
            end
            REFILL: begin
                // 等待最后一个数据返回
                if (ret_valid && ret_last) nxtstate = IDLE;
                else                       nxtstate = REFILL;
            end
            default: nxtstate = IDLE;
        endcase
    end

    //-------------------------------------------------------
    // Write Buffer 状态机 (处理 Hit Write)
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
    reg  [48:0] write_buf; // {way, index, offset, wstrb, wdata}
    wire        wrbuf_way;
    wire [ 7:0] wrbuf_index;
    wire [ 3:0] wrbuf_offset;
    wire [ 3:0] wrbuf_wstrb;
    wire [31:0] wrbuf_wdata;

    always @(posedge clk) begin
        if (rst) write_buf <= 49'b0;
        else if (hit_write) 
            // 命中时，锁存要写入的信息。way_hit[1]为1则写Way1，否则Way0
            write_buf <= {way_hit[1], index_r, offset_r, wstrb_r, wdata_r};
    end
    assign {wrbuf_way, wrbuf_index, wrbuf_offset, wrbuf_wstrb, wrbuf_wdata} = write_buf;

    //-------------------------------------------------------
    // Request Buffer (锁存当前请求)
    //-------------------------------------------------------
    always @(posedge clk) begin
        if (rst) req_buf <= 69'b0;
        else if (valid && addr_ok) 
            req_buf <= {op, wstrb, wdata, index, tag, offset};
    end

    //-------------------------------------------------------
    // Refill 计数器 (记录AXI返回了第几个字)
    //-------------------------------------------------------
    always @(posedge clk) begin
        if (rst) ret_cnt <= 2'b0;
        else if (ret_valid && !ret_last) ret_cnt <= ret_cnt + 1;
        else if (ret_valid && ret_last)  ret_cnt <= 2'b0;
    end

    //-------------------------------------------------------
    // LFSR (伪随机替换算法)
    //-------------------------------------------------------
    reg [2:0] lfsr;
    always @(posedge clk) begin
        if (rst) lfsr <= 3'b111;
        else if (ret_valid && ret_last) 
            lfsr <= {lfsr[0], lfsr[2] ^ lfsr[0], lfsr[1]};
    end
    assign replace_way = lfsr[0]; // 使用LSB作为替换路选择

    //-------------------------------------------------------
    // Dirty Array & Valid Array (分布式寄存器)
    //-------------------------------------------------------
    always @(posedge clk) begin
        if (rst) begin
            dirty_arr[0] <= 256'b0;
            dirty_arr[1] <= 256'b0;
        end else if (wrbuf_curstate == WRBUF_WRITE) begin
            // Hit Write 写入后置 Dirty
            dirty_arr[wrbuf_way][wrbuf_index] <= 1'b1;
        end else if (ret_valid && ret_last) begin
            // Refill 结束，如果是写请求导致的Miss，置Dirty，否则清Dirty
            dirty_arr[replace_way][index_r] <= op_r;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            valid_arr[0] <= 256'b0;
            valid_arr[1] <= 256'b0;
        end else if (ret_valid && ret_last) begin
            // Refill 结束，置 Valid
            valid_arr[replace_way][index_r] <= 1'b1;
        end
    end

    //=======================================================
    // RAM 实例化与控制信号
    //=======================================================
    
    // Tag RAM 实例化 (2路)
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

    // Tag RAM 信号控制
    // 写使能：Refill结束的最后一拍写Tag
    assign tag_we[0] = ret_valid && ret_last && ~replace_way;
    assign tag_we[1] = ret_valid && ret_last &&  replace_way;
    // 写数据：写入当前的Tag (来自Request Buffer)
    assign tag_wdata[0] = tag_r;
    assign tag_wdata[1] = tag_r;
    // 地址选择：IDLE/LOOKUP用新请求index，否则用锁存的index_r
    assign tag_addr[0] = (curstate == IDLE || curstate == LOOKUP) ? index : index_r;
    assign tag_addr[1] = (curstate == IDLE || curstate == LOOKUP) ? index : index_r;

    // Data Bank RAM 实例化 (2路 * 4 Bank)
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

    // Data RAM 信号控制
    generate
        for (i = 0; i < 4; i = i + 1) begin : bank_ctrl
            // Bank地址：IDLE/LOOKUP用新请求index，否则用锁存的index_r
            assign data_bank_addr[0][i] = (curstate == IDLE || curstate == LOOKUP) ? index : index_r;
            assign data_bank_addr[1][i] = (curstate == IDLE || curstate == LOOKUP) ? index : index_r;

            // Bank写数据逻辑
            // 优先级：WriteBuffer写入 > Store Miss Refill合并 > Read Miss Refill直接写入
            // WriteBuffer写入：来自wrbuf_wdata
            // Store Miss Refill：如果是写缺失导致的Refill，且当前Refill的字正好是写的字，合并写入
            // Read Miss Refill：直接写入ret_data
            assign data_bank_wdata[0][i] = (wrbuf_curstate == WRBUF_WRITE) ? wrbuf_wdata : 
                                           (offset_r[3:2] != i || ~op_r)   ? ret_data : // 非写缺失目标字，直接用AXI数据
                                           {wstrb_r[3] ? wdata_r[31:24] : ret_data[31:24], // 写缺失目标字，按字节掩码合并
                                            wstrb_r[2] ? wdata_r[23:16] : ret_data[23:16],
                                            wstrb_r[1] ? wdata_r[15: 8] : ret_data[15: 8],
                                            wstrb_r[0] ? wdata_r[ 7: 0] : ret_data[ 7: 0]};
            
            assign data_bank_wdata[1][i] = (wrbuf_curstate == WRBUF_WRITE) ? wrbuf_wdata : 
                                           (offset_r[3:2] != i || ~op_r)   ? ret_data :
                                           {wstrb_r[3] ? wdata_r[31:24] : ret_data[31:24],
                                            wstrb_r[2] ? wdata_r[23:16] : ret_data[23:16],
                                            wstrb_r[1] ? wdata_r[15: 8] : ret_data[15: 8],
                                            wstrb_r[0] ? wdata_r[ 7: 0] : ret_data[ 7: 0]};

            // Bank写使能逻辑
            // 两种情况写Data RAM：1. Write Buffer正在写Hit Write数据 2. Refill正在填入AXI数据
            assign data_bank_we[0][i] = {4{(wrbuf_curstate == WRBUF_WRITE) && (wrbuf_offset[3:2] == i) && ~wrbuf_way}} & wrbuf_wstrb
                                      | {4{ret_valid && (ret_cnt == i) && ~replace_way}} & 4'hf;
            
            assign data_bank_we[1][i] = {4{(wrbuf_curstate == WRBUF_WRITE) && (wrbuf_offset[3:2] == i) && wrbuf_way}} & wrbuf_wstrb
                                      | {4{ret_valid && (ret_cnt == i) && replace_way}} & 4'hf;
        end
    endgenerate

    //=======================================================
    // 模块输出信号逻辑
    //=======================================================
    
    // AXI 请求信号
    assign wr_type  = 3'b100; // Cache Line Write
    assign rd_type  = 3'b100; // Cache Line Read
    
    // 读写地址构造
    // 读缺失：使用请求的Tag和Index，Offset置0
    assign rd_addr = {tag_r, index_r, 4'b0000}; 
    // 写回：使用Tag RAM读出的旧Tag和Index，Offset置0
    assign wr_addr = {tag_rdata[replace_way][19:0], index_r, 4'b0000};

    // 写请求控制 (wr_req)
    // 在MISS状态跳转到REPLACE状态时，如果被替换行是脏的，需要发起写请求
    reg wr_req_r;
    assign wr_req = wr_req_r;
    always @(posedge clk) begin
        if (rst) begin
            wr_req_r <= 1'b0;
        end 
        else if (curstate == MISS && nxtstate == REPLACE) begin
            // 注意：这里需要根据实际情况判断是否Dirty，如果是非Dirty替换，其实不需要发wr_req
            // 但根据范例代码，这里似乎直接置1，可能是范例简化了或者默认MISS->REPLACE都是Dirty Writeback?
            // 结合范例注释和逻辑补充：通常MISS状态就是在等写通道Ready，既然在等，说明要写。
            wr_req_r <= 1'b1; 
        end
        else if (wr_rdy) begin
            // 握手成功后拉低
            wr_req_r <= 1'b0;
        end
    end

    // 读请求控制 (rd_req)
    // 在REPLACE状态发起读请求
    assign rd_req = (curstate == REPLACE);

    // 写数据通道
    assign wr_wstrb = 4'hf; // 写回Cache Line总是全写
    // 拼装128位Cache Line数据：从4个Bank读出的数据拼接
    assign wr_data  = {data_bank_rdata[replace_way][3],
                       data_bank_rdata[replace_way][2],
                       data_bank_rdata[replace_way][1],
                       data_bank_rdata[replace_way][0]};

    // CPU握手信号
    // addr_ok: IDLE状态 或者 LOOKUP且命中且写操作 或者 LOOKUP且命中且读操作且无冲突
    assign addr_ok = (curstate == IDLE) || 
                     (curstate == LOOKUP && valid && cache_hit && op) || 
                     (curstate == LOOKUP && valid && cache_hit && ~op && ~hit_write_hazard);
    
    // data_ok: LOOKUP且命中，或者 Refill阶段且当前返回的数据正是请求的数据
    assign data_ok = (curstate == LOOKUP && cache_hit) || 
                     (curstate == LOOKUP && op_r) || // Hit Write 立即返回OK? (范例逻辑)
                     (~op_r && curstate == REFILL && ret_valid && ret_cnt == offset_r[3:2]);

endmodule