module cache(
    input         clk,
    input         resetn,
    
    // CPU <-> Cache �ӿ�
    input         valid,      // ������Ч
    input         op,         // 1: write, 0: read
    input         uncached,   // 1: uncached, 0: cached
    input  [ 7:0] index,      // addr[11:4]
    input  [19:0] tag,        // addr[31:12]
    input  [ 3:0] offset,     // addr[3:0]
    input  [ 3:0] wstrb,      // д�ֽ�ʹ��
    input  [31:0] wdata,      // д����
    output        addr_ok,    // ��ַ����OK
    output        data_ok,    // ���ݴ���OK
    output [31:0] rdata,      // ����������

    // AXI <-> Cache �ӿ�
    // Read Channel
    output        rd_req,     // ��������Ч
    output [ 2:0] rd_type,    // 3'b100:CacheLine, 3'b010:Uncached
    output [31:0] rd_addr,    // �������ַ
    input         rd_rdy,     // �����������ź�
    input         ret_valid,  // ����������Ч
    input         ret_last,   // �����������һ�δ���
    input  [31:0] ret_data,   // ��������
    
    // Write Channel
    output        wr_req,     // д������Ч
    output [ 2:0] wr_type,    // 3'b100:CacheLine, 3'b010:Uncached
    output [31:0] wr_addr,    // д�����ַ
    output [ 3:0] wr_wstrb,   // д����дʹ��
    output [127:0]wr_data,    // д�ص�һ������
    input         wr_rdy,     // д���������ź�
    input         wr_bvalid   
);

    //=======================================================
    // �������źŶ���
    //=======================================================
    wire rst = ~resetn;
    genvar i, j;

    parameter IDLE    = 5'b00001;
    parameter LOOKUP  = 5'b00010;
    parameter MISS    = 5'b00100;
    parameter REPLACE = 5'b01000;
    parameter REFILL  = 5'b10000;

    reg [4:0] curstate;
    reg [4:0] nxtstate;

    parameter WRBUF_IDLE  = 2'b01;
    parameter WRBUF_WRITE = 2'b10;

    reg [1:0] wrbuf_curstate;
    reg [1:0] wrbuf_nxtstate;

    reg [1:0] ret_cnt;
    reg [69:0] req_buf; 
    
    wire        uncached_r;
    wire        op_r;
    wire [ 3:0] wstrb_r;
    wire [31:0] wdata_r;
    wire [ 7:0] index_r;
    wire [19:0] tag_r;
    wire [ 3:0] offset_r;

    wire        tag_we    [1:0];
    wire [ 7:0] tag_addr  [1:0];
    wire [19:0] tag_wdata [1:0]; 
    wire [19:0] tag_rdata [1:0];
    
    wire [ 3:0] data_bank_we    [1:0][3:0];
    wire [ 7:0] data_bank_addr  [1:0][3:0];
    wire [31:0] data_bank_wdata [1:0][3:0];
    wire [31:0] data_bank_rdata [1:0][3:0];

    reg  [255:0] dirty_arr [1:0];
    reg  [255:0] valid_arr [1:0];
    
    wire replace_way;           
    wire hit_write;             
    wire hit_write_hazard;      
    wire [1:0] way_hit;         
    wire cache_hit;             
    wire [31:0] load_res;       

    reg uncached_wr_pending;    
    wire uncached_used = (curstate == IDLE) ? uncached : uncached_r;

    // ��������¼"��һ����������������"��Ϣ������ hazard ���
    reg        hazard_op;        // <<< ����
    reg [ 7:0] hazard_idx;       // <<<
    reg [ 3:0] hazard_offset;    // <<<

    //=======================================================
    // [����/�޸�] һ����ά���߼�
    //=======================================================
    
    // 1. ʶ�� Uncached �����Ƿ������˻����е���Ч��
    wire uncached_hit_raw = (way_hit[0] || way_hit[1]) && uncached_r;
    wire hit_way_idx      = way_hit[1]; // 0: Way0, 1: Way1
    
    // 2. ʶ���Ƿ����������� (�ؼ��ź�)
    wire uncached_hit_dirty = uncached_hit_raw && dirty_arr[hit_way_idx][index_r];

    // 3. ����"��Ҫ��д"״̬
    // ����� MISS ״̬���ұ�ѡ�е��滻·����Ч����ģ�����Ҫ��д��
    // �������ͨ�� Cache Miss �滻��Ҳ���� Uncached ��������������ǿ���滻��
    wire way_dirty_valid = valid_arr[replace_way][index_r] && dirty_arr[replace_way][index_r];

    //=======================================================
    // �����߼�ʵ��
    //=======================================================

    assign {uncached_r, op_r, wstrb_r, wdata_r, index_r, tag_r, offset_r} = req_buf;

    assign way_hit[0] = valid_arr[0][index_r] && (tag_rdata[0] == tag_r);
    assign way_hit[1] = valid_arr[1][index_r] && (tag_rdata[1] == tag_r);
    
    // ����� cache_hit ���ڳ���� Cache ����
    assign cache_hit  = (way_hit[0] || way_hit[1]) && !uncached_r;

    assign load_res = data_bank_rdata[way_hit[1]][offset_r[3:2]]; 
    assign rdata = ret_valid ? ret_data : load_res;

    assign hit_write = (curstate == LOOKUP) && cache_hit && op_r;

  // ֻ��"д��������д"��"��һ�ķ����������Ƕ�"���ҵ�ַƥ��ʱ�����ͻ
    assign hit_write_hazard = (wrbuf_curstate == WRBUF_WRITE) &&
                            !hazard_op &&                           // ��һ���Ƕ�
                            (hazard_idx == wrbuf_index) &&
                            (hazard_offset[3:2] == wrbuf_offset[3:2]);

    always @(posedge clk) begin
        if (rst) begin
            hazard_op     <= 1'b0;
            hazard_idx    <= 8'h0;
            hazard_offset <= 4'h0;
        end
        else if (valid && addr_ok) begin   // ֻ�����ֳɹ��Ÿ���
            hazard_op     <= op;
            hazard_idx    <= index;
            hazard_offset <= offset;
        end
        // ���򱣳���һ��ֵ
    end

    // Uncached Write Pending ״̬��
    always @(posedge clk) begin
        if (rst) begin
            uncached_wr_pending <= 1'b0;
        end
        // ע�⣺��������л�д��way_dirty_valid�������� pending����Ϊ�������� Cache Line Write
        else if (curstate == MISS && wr_rdy && uncached_r && op_r && !way_dirty_valid) begin
            uncached_wr_pending <= 1'b1;
        end
        else if (wr_bvalid) begin
            uncached_wr_pending <= 1'b0;
        end
    end

    //-------------------------------------------------------
    // [�޸�] ��״̬��
    //-------------------------------------------------------
    always @(posedge clk) begin
        if (rst) curstate <= IDLE;
        else     curstate <= nxtstate;
    end

    always @(*) begin
        case (curstate)
            IDLE: begin
                if (valid && !hit_write_hazard && !uncached_wr_pending) 
                    nxtstate = LOOKUP;
                else                            
                    nxtstate = IDLE;
            end
            LOOKUP: begin
                if (cache_hit && (!valid || hit_write_hazard))  nxtstate = IDLE;
                else if (cache_hit && valid)                    nxtstate = LOOKUP;
                
                // [�޸�] Uncached �����߼�
                else if (uncached_r) begin
                    // ����������У�������ȥ MISS ״̬����д���ڴ� (Flush)
                    if (uncached_hit_dirty) begin
                        nxtstate = MISS;
                    end
                    // ���� Uncached ����
                    else if (op_r) nxtstate = MISS;    // Uncached Store
                    else           nxtstate = REPLACE; // Uncached Load
                end
                
                else if (dirty_arr[replace_way][index_r] && valid_arr[replace_way][index_r]) 
                          nxtstate = MISS;
                else      nxtstate = REPLACE;
            end
            MISS: begin
                if (!wr_rdy) nxtstate = MISS;
                else begin
                    // [�޸�] �������Ϊ�˽�� Uncached ��ͻ�����е����л�д
                    if (uncached_r && way_dirty_valid) begin
                        // д����ɺ󣬷��� LOOKUP ���³��ԣ���ʱ Cache ���ѱ���Ϊ��Ч��������ͨ Uncached ������
                        nxtstate = LOOKUP;
                    end
                    // ���� Uncached Store
                    else if (uncached_r) begin
                        nxtstate = IDLE;
                    end
                    // ���� Dirty Miss ��д��ɣ�ȥ Replace ��������
                    else begin
                        nxtstate = REPLACE;
                    end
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

    // Write Buffer ״̬��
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

    always @(posedge clk) begin
        if (rst) req_buf <= 70'b0;
        else if (valid && addr_ok) 
            req_buf <= {uncached, op, wstrb, wdata, index, tag, offset};
    end

    always @(posedge clk) begin
        if (rst) ret_cnt <= 2'b0;
        else if (ret_valid && !ret_last) ret_cnt <= ret_cnt + 1;
        else if (ret_valid && ret_last)  ret_cnt <= 2'b0;
    end

    //-------------------------------------------------------
    // [�޸�] LFSR �� �滻·ѡ��
    //-------------------------------------------------------
    reg [2:0] lfsr;
    always @(posedge clk) begin
        if (rst) lfsr <= 3'b111;
        else if (ret_valid && ret_last) 
            lfsr <= {lfsr[0], lfsr[2] ^ lfsr[0], lfsr[1]};
    end
    
    // ����� Uncached �����������У�ǿ���滻���е���һ· (Flush target)
    // ����ʹ������滻
    assign replace_way = uncached_hit_dirty ? hit_way_idx : lfsr[0]; 

    //-------------------------------------------------------
    // [�޸�] Dirty & Valid Array �����߼�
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
        end else if (curstate == MISS && wr_rdy && way_dirty_valid) begin
            // [����] �����б�д�غ���� Dirty λ
            dirty_arr[replace_way][index_r] <= 1'b0;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            valid_arr[0] <= 256'b0;
            valid_arr[1] <= 256'b0;
        end else if (ret_valid && ret_last) begin
            if (!uncached_r)
                valid_arr[replace_way][index_r] <= 1'b1;
        end else if (curstate == MISS && wr_rdy && uncached_r && way_dirty_valid) begin
            // [����] Uncached ǿ�ƻ�д�󣬱��뽫 Cache ����Ϊ��Ч (Invalidate)
            // �����ص� LOOKUP ��uncached_hit_dirty �ͻ�Ϊ�٣��Ӷ��������� Uncached ����
            valid_arr[replace_way][index_r] <= 1'b0;
        end
    end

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
            // ���ﱣ����ԭ�еĵ�ַ�߼�����ע����� Write Buffer æµ��addr_ok �������������󣬼�С�˷���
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
    // [�޸�] AXI ����ź��߼�
    //=======================================================
    
    // ����� Uncached ʹ�ã�����ʱ���ڽ������л�д��way_dirty_valid���������αװ�� CacheLine д
    assign wr_type  = (uncached_r && way_dirty_valid) ? 3'b100 : (uncached_r ? 3'b010 : 3'b100);
    assign rd_type  = uncached_r ? 3'b010 : 3'b100;
    
    assign rd_addr = uncached_r ? {tag_r, index_r, offset_r} 
                                : {tag_r, index_r, 4'b0000}; 
    
    // д��ַѡ������� Uncached ���µ����л�д����ַ���� Tag RAM (�����ַ)���������������ַ
    assign wr_addr = (uncached_r && !way_dirty_valid) ? {tag_r, index_r, offset_r} 
                                : {tag_rdata[replace_way][19:0], index_r, 4'b0000};

    // д�������
    reg wr_req_r;
    assign wr_req = wr_req_r;
    always @(posedge clk) begin
        if (rst) begin
            wr_req_r <= 1'b0;
        end 
        else if (wr_rdy) begin
            wr_req_r <= 1'b0;
        end
        else if ( (curstate == MISS && nxtstate == REPLACE) || // Dirty Eviction for Cached
                  (curstate == LOOKUP && nxtstate == MISS)  || // Uncached Store Start OR Eviction Start
                  (curstate == MISS && uncached_r && !way_dirty_valid) ) // Uncached Store Wait (non-evict)
        begin
            wr_req_r <= 1'b1; 
        end
    end

    assign rd_req = (curstate == REPLACE);

    assign wr_wstrb = (uncached_r && !way_dirty_valid) ? wstrb_r : 4'hf;
    
    // д����ѡ������ǻ�д������ Uncached �����ģ����� Cache ���ݣ������ Uncached Store���� CPU ����
    assign wr_data  = (uncached_r && !way_dirty_valid) ? {96'b0, wdata_r} :
                      {data_bank_rdata[replace_way][3],
                       data_bank_rdata[replace_way][2],
                       data_bank_rdata[replace_way][1],
                       data_bank_rdata[replace_way][0]};

    // [�޸�] addr_ok
    // ���� !wrbuf_curstate ��ֹ Store ��� Data RAM ��ͻ
    assign addr_ok = (curstate == IDLE && !uncached_wr_pending && wrbuf_curstate == WRBUF_IDLE) || 
                     (curstate == LOOKUP && valid && cache_hit && op) || 
                     (curstate == LOOKUP && valid && cache_hit && ~op && ~hit_write_hazard);
    
    assign data_ok = (curstate == LOOKUP && cache_hit) || 
                     (curstate == LOOKUP && op_r) || 
                     (~op_r && curstate == REFILL && ret_valid && 
                        (uncached_r ? 1'b1 : (ret_cnt == offset_r[3:2]))
                     );

endmodule