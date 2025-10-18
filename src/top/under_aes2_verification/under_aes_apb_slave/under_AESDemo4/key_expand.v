/*  未优化lut使用  */

module key_expand(
input wire clk,
input wire rst_n,
input wire start,
input wire [255:0] key,
output wire [127:0] key_expanded0,
output wire [127:0] key_expanded1,
output wire [127:0] key_expanded2,
output wire [127:0] key_expanded3,
output wire [127:0] key_expanded4,
output wire [127:0] key_expanded5,
output wire [127:0] key_expanded6,
output wire [127:0] key_expanded7,
output wire [127:0] key_expanded8,
output wire [127:0] key_expanded9,
output wire [127:0] key_expanded10,
output reg done,
output reg busy,
input wire [1:0] length,
output wire [127:0] key_expanded11,
output wire [127:0] key_expanded12,
output wire [127:0] key_expanded13,
output wire [127:0] key_expanded14
);

  //----Code starts here: integrated by Robei-----
            // ================== 状态定义 ==================
            localparam IDLE                 = 3'd0;
            localparam T_ROTWORD_STEP       = 3'd1;  // T_RotWord
            localparam T_SUBWORD_STEP       = 3'd2;  // T_SubWord
            localparam T_RCONXOR_STEP       = 3'd3;  // T_RconXOR 
            localparam XOR_STEP             = 3'd4;  //
            localparam STEP_DONE            = 3'd5;  // 完成
            localparam MODE8_4_SUBWORD_STEP = 3'd6;  // 256特殊sub(w[i-1])
    
            // ===== 模式长度定义 =====
            localparam [1:0] BIT128 = 2'b00;
            localparam [1:0] BIT192 = 2'b01;
            localparam [1:0] BIT256 = 2'b10;
    
            
            // ================== 内部寄存器声明 ==================
            reg [2:0]     current_state, next_state;
            reg [5:0]     index;           // 当前处理的密钥字索引
            reg [31:0]    w[0:59];         // 60个子密钥寄存器，覆盖128bit、192bit、256bit
            reg [31:0]    hist[0:7];       // 历史窗口：存储最近计算的8个字
            reg [31:0]    T_rotword_out_reg, T_subword_out_reg, T_rcon_out_reg; // 各步骤输出缓存
            reg [31:0]    subword_prev1_reg; // 256特殊处理
            // ================== 模块实例化和连接 ==================
            
            // 各计算模块输出
            // -- T函数 --
            wire [31:0] T_rot_out, T_sub_out, T_rcon_out, T_w_prev1;
            wire [31:0] sub_word_w_prev1, sub_prev1, xor_out;
        
            // 模块输入数据
            wire [31:0] T_rot_in, T_sub_in, T_rcon_in;
            wire [31:0] w_pprev;
            wire [31:0] w_prev8;
            wire [31:0] w_prev6;
            wire [31:0] w_prev4;
            wire [31:0] w_prev1;
        
            // 轮常数索引
            wire [3:0] rcon_index; 
        
            // ================== 数据通路控制 ==================
            // 模块输入
            assign w_prev1 = hist[0];  // w[i-1] 总是 hist[0]
            assign w_prev4 = hist[3];  // w[i-4] 总是 hist[3]
            assign w_prev6 = hist[5];  // w[i-6] 总是 hist[5]
            assign w_prev8 = hist[7];  // w[i-8] 总是 hist[7]
    
            assign w_pprev = (length == BIT256) ?   w_prev8 :
                             (length == BIT192) ?   w_prev6 :
                                                    w_prev4;
            // -- T 函数 --
            assign T_rot_in  = w_prev1;           // RotWord输入
            assign T_sub_in  = T_rotword_out_reg;   // SubWord输入
            assign T_rcon_in = T_subword_out_reg;   // Rcon XOR输入
            assign T_w_prev1   = T_rcon_out_reg;    // T(w[i-1])
    
            // -- 256特殊处理结果 --
            assign sub_prev1 = subword_prev1_reg;
            
            // 轮常数索引
            assign rcon_index =(length == BIT256) ? (index / 8) :
                               (length == BIT192) ? (index / 6) : 
                                                    (index >> 2); //rom配合，存1-10
    
            // 256 %8 == 4 特殊处理
            wire mode_8_4_pathselection = (length == BIT256 && index >=8 && index % 8 == 4); 
            // N的倍数，异或数据通路
            wire mode_n_pathselection = (length == BIT256) ?    (index >= 8) && (index % 8 == 0) : 
                                        (length == BIT192) ?    (index >= 6) && (index % 6 == 0) : 
                                        (length == BIT128) ?    (index >= 4) && (index[1:0] == 2'b00) : 
                                                                1'b0;
            wire [31:0] xor_a = mode_8_4_pathselection  ?   sub_prev1 : // sub(w[i-1])
                                mode_n_pathselection    ?   T_w_prev1 : // T(w[i-1])
                                                            w_prev1;    // w[i-1]
            wire [31:0] xor_b = (length == BIT256) ?   w_prev8 : // 256 // w[i-N]
                                (length == BIT192) ?   w_prev6 : // 192 // w[i-N]
                                                       w_prev4;  // 128 // w[i-N]
    
            // 组装所有轮密钥
            assign key_expanded0  = {w[ 0], w[ 1], w[ 2], w[ 3]};
            assign key_expanded1  = {w[ 4], w[ 5], w[ 6], w[ 7]};
            assign key_expanded2  = {w[ 8], w[ 9], w[10], w[11]};
            assign key_expanded3  = {w[12], w[13], w[14], w[15]};
            assign key_expanded4  = {w[16], w[17], w[18], w[19]};
            assign key_expanded5  = {w[20], w[21], w[22], w[23]};
            assign key_expanded6  = {w[24], w[25], w[26], w[27]};
            assign key_expanded7  = {w[28], w[29], w[30], w[31]};
            assign key_expanded8  = {w[32], w[33], w[34], w[35]};
            assign key_expanded9  = {w[36], w[37], w[38], w[39]};
            assign key_expanded10 = {w[40], w[41], w[42], w[43]};
            assign key_expanded11 = {w[44], w[45], w[46], w[47]};
            assign key_expanded12 = {w[48], w[49], w[50], w[51]};
            assign key_expanded13 = {w[52], w[53], w[54], w[55]};
            assign key_expanded14 = {w[56], w[57], w[58], w[59]};
    
            // ================== 状态机实现 ==================
            // 第一段: 状态寄存器
            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) current_state <= IDLE;
                else current_state <= next_state;
            end
            
            // 第二段: 下一状态逻辑
            always @(*) begin
                next_state = current_state;  // 默认保持当前状态
                case (current_state)
                    IDLE:   begin
                            if (start)  next_state = T_ROTWORD_STEP;
                            else        next_state = IDLE;
                    end
                    T_ROTWORD_STEP:              next_state = T_SUBWORD_STEP;  // T1
                    T_SUBWORD_STEP:              next_state = T_RCONXOR_STEP;  // T2 
                    T_RCONXOR_STEP:              next_state = XOR_STEP;        // T3
                    MODE8_4_SUBWORD_STEP:        next_state = XOR_STEP;
                    XOR_STEP:  begin
                            case (length)
                                BIT128: begin
                                    if      (index == 43)           next_state = STEP_DONE;
                                    else if (index[1:0]==2'b11)     next_state = T_ROTWORD_STEP; // 当前第4i-1时（下一步4i）跳转step1
                                    else                            next_state = XOR_STEP;
                                end
                                BIT192: begin
                                    if      (index == 51)           next_state = STEP_DONE;
                                    else if ((index+1) % 6 == 0)    next_state = T_ROTWORD_STEP; // 当前第6i-1时（下一步6i）跳转step1
                                    else                            next_state = XOR_STEP;
                                end
                                BIT256: begin
                                    if      (index == 59)           next_state = STEP_DONE;
                                    else if ((index+1) % 8 == 0)    next_state = T_ROTWORD_STEP; // 当前第8i-1时（下一步8i）跳转T_ROTWORD_STEP
                                    else if ((index+1) % 8 == 4)    next_state = MODE8_4_SUBWORD_STEP; // 当前第时（下一步）跳转MODE8_4_SUBWORD_STEP
                                    else                            next_state = XOR_STEP;
                                end
                                default: ;
                            endcase
                    end
                    STEP_DONE:          next_state = IDLE; // 完成
                    default:        next_state = IDLE;
                endcase
            end
            
            // 第三段: 数据通路控制
            integer i;
            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                    // 复位初始化
                    index <= 0;
                    done <= 1'b0;
                    busy <= 1'b0;
                    T_rotword_out_reg <= 32'd0;
                    T_subword_out_reg <= 32'd0;
                    T_rcon_out_reg    <= 32'd0;
                    subword_prev1_reg <= 32'b0;


                    // 清除所有密钥字
                    for (i = 0; i < 60; i = i + 1)
                        w[i] <= 32'd0;
                end 
                else begin
                    case (current_state)
                        IDLE: begin
                            busy      <= 1'b0;
                            done      <= 1'b0;
                            if (start) begin
                                // 锁存输入密钥
                                
                                w[0] <= key[255:224];
                                w[1] <= key[223:192];
                                w[2] <= key[191:160];
                                w[3] <= key[159:128];
                                w[4] <= key[127:96];
                                w[5] <= key[95:64];
                                w[6] <= key[63:32];
                                w[7] <= key[31:0];
                                // 初始化历史窗口 (重要：根据模式设置不同位置)
                                case (length)
                                    BIT128: begin
                                        // w[i-1] = w[3] -> hist[0]
                                        // w[i-4] = w[0] -> hist[3]
                                        hist[0] <= key[159:128]; // w[3]
                                        hist[1] <= key[191:160]; // w[2]
                                        hist[2] <= key[223:192]; // w[1]
                                        hist[3] <= key[255:224]; // w[0]
                                        // 其余设置为0
                                        hist[4] <= 32'd0;
                                        hist[5] <= 32'd0;
                                        hist[6] <= 32'd0;
                                        hist[7] <= 32'd0;
                                    end
                                    
                                    BIT192: begin
                                        // w[i-1] = w[5] -> hist[0]
                                        // w[i-6] = w[0] -> hist[5]
                                        hist[0] <= key[95:64];   // w[5]
                                        hist[1] <= key[127:96];  // w[4]
                                        hist[2] <= key[159:128]; // w[3]
                                        hist[3] <= key[191:160]; // w[2]
                                        hist[4] <= key[223:192]; // w[1]
                                        hist[5] <= key[255:224]; // w[0]
                                        // 其余设置为0
                                        hist[6] <= 32'd0;
                                        hist[7] <= 32'd0;
                                    end
                                    
                                    BIT256: begin
                                        // w[i-1] = w[7] -> hist[0]
                                        // w[i-8] = w[0] -> hist[7]
                                        hist[0] <= key[31:0];   // w[7]
                                        hist[1] <= key[63:32];  // w[6]
                                        hist[2] <= key[95:64];  // w[5]
                                        hist[3] <= key[127:96]; // w[4]
                                        hist[4] <= key[159:128]; // w[3]
                                        hist[5] <= key[191:160]; // w[2]
                                        hist[6] <= key[223:192]; // w[1]
                                        hist[7] <= key[255:224]; // w[0]
                                    end
                                endcase
                                
                                // 重置索引和完成标志
                                case (length)
                                    BIT128: index <= 4;
                                    BIT192: index <= 6;
                                    BIT256: index <= 8;
                                    default: index <= 4;
                                endcase
                                done  <= 1'b0;
                                busy  <= 1'b1;
                            end
                        end
                        
                        T_ROTWORD_STEP: begin
                            // 锁存RotWord结果
                            T_rotword_out_reg <= T_rot_out;
                            busy      <= 1'b1;
                        end
                        
                        T_SUBWORD_STEP: begin
                            // 锁存SubWord结果
                            T_subword_out_reg <= T_sub_out;
                            busy      <= 1'b1;
                        end
                        
                        T_RCONXOR_STEP: begin
                            // 锁存Rcon XOR结果
                            T_rcon_out_reg <= T_rcon_out;
                        end

                        MODE8_4_SUBWORD_STEP: begin
                            // 锁存256特殊subword处理结果
                            subword_prev1_reg <= sub_word_w_prev1;
                        end
                        
                        XOR_STEP: begin
                            // 锁存最终结果到w数组
                            w[index] <= xor_out;
                            
                            // 滑动窗口
                            for (i = 7; i > 0; i = i - 1) begin
                                hist[i] <= hist[i-1];
                            end
                            hist[0] <= xor_out;  // 添加新字到最新位置
                            busy <= 1'b1;
                            // 更新索引
                            index <= index + 1;
                        end
                        
                        STEP_DONE: begin
                            // 设置完成标志
                            busy <= 1'b1;
                            done <= 1'b1;
                        end
                    endcase
                end
            end
//---Module instantiation---
  sub_word sub_word_T(
    .data_in(T_sub_in),
    .data_out(T_sub_out)
);

  rcon_xor rcon_xor_T(
    .data_in(T_rcon_in),
    .data_out(T_rcon_out),
    .rcon_index(rcon_index)
);

  rot_word rot_word_T(
    .data_in(T_rot_in),
    .data_out(T_rot_out)
);

  normal_xor normal_xor(
    .xor_a(xor_a),
    .xor_b(xor_b),
    .data_out(xor_out)
);

  sub_word sub_word_mode8_4(
    .data_in(w_prev1),
    .data_out(sub_word_w_prev1)
);

endmodule    //key_expand
