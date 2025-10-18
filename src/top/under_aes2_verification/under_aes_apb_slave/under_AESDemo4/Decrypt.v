module Decrypt(
input  wire         clk,
input  wire         rst_n,
input  wire         start,
input  wire [1:0]   key_length,
input  wire [127:0] data_in,
input  wire [127:0] decrypt_key0 ,
input  wire [127:0] decrypt_key1 ,
input  wire [127:0] decrypt_key2 ,
input  wire [127:0] decrypt_key3 ,
input  wire [127:0] decrypt_key4 ,
input  wire [127:0] decrypt_key5 ,
input  wire [127:0] decrypt_key6 ,
input  wire [127:0] decrypt_key7 ,
input  wire [127:0] decrypt_key8 ,
input  wire [127:0] decrypt_key9 ,
input  wire [127:0] decrypt_key10,
input  wire [127:0] decrypt_key11,
input  wire [127:0] decrypt_key12,
input  wire [127:0] decrypt_key13,
input  wire [127:0] decrypt_key14,
output wire [127:0] data_out,
output wire         done,
output reg          busy
);

  //----Code starts here: integrated by Robei-----
    // ========== 状态定义 ==========
            localparam [4:0] IDLE         = 5'd0;    //
            localparam [4:0] FIRST_SETP   = 5'd1;    //convert&add_round_key
            localparam [4:0] ROUND_STEP1  = 5'd2;    //+
            localparam [4:0] ROUND_STEP2  = 5'd3;    //+
            localparam [4:0] ROUND_STEP3  = 5'd4;    //+
            localparam [4:0] ROUND_STEP4  = 5'd5;    //+
            localparam [4:0] ROUND_STEP5  = 5'd6;    //中间9/11/13轮
            localparam [4:0] ROUND_STEP6  = 5'd7;    //+
            localparam [4:0] ROUND_STEP7  = 5'd8;    //+
            localparam [4:0] ROUND_STEP8  = 5'd9;    //+
            localparam [4:0] ROUND_STEP9  = 5'd10;   //+
            localparam [4:0] ROUND_STEP10 = 5'd11;   //+
            localparam [4:0] ROUND_STEP11 = 5'd12;   //+
            localparam [4:0] ROUND_STEP12 = 5'd13;   //+
            localparam [4:0] ROUND_STEP13 = 5'd14;   //+
            localparam [4:0] FINAL_STEP   = 5'd15;  //lasstround&reverse_convert

            localparam [1:0] BIT128 = 2'b00;
            localparam [1:0] BIT192 = 2'b01;
            localparam [1:0] BIT256 = 2'b10;
    
    // ========== 寄存器定义 ==========
        reg [4:0]   current_state,next_state;
        reg [127:0] input_txt_reg;             // ????
        reg [127:0] intermediate_reg;           // 中间轮结果寄存器
        reg [127:0] data_out_reg;
        reg done_reg;
    
          // ========== 数据通路控制 ==========
          // 步骤输出
          wire [127:0] first_step_out, round_step_out, final_step_out;
          
          // 步骤输入
          wire [127:0] first_step_txt_in, round_step_txt_in, final_step_txt_in;
          wire [127:0] first_step_key_in, round_step_key_in, final_step_key_in;
      
          // ========== 数据通路控制 ==========
          // 输入接线
          assign first_step_txt_in = input_txt_reg;
          assign first_step_key_in = (key_length == 2'b00) ?  decrypt_key4 :  // 128
                                     (key_length == 2'b01) ?  decrypt_key2 :  // 192
                                                              decrypt_key0;   // 256
      
          assign round_step_txt_in = intermediate_reg;
          assign round_step_key_in = 
          		(current_state == ROUND_STEP1)  ? decrypt_key1  : 
          		(current_state == ROUND_STEP2)  ? decrypt_key2  : 
          		(current_state == ROUND_STEP3)  ? decrypt_key3  : 
          		(current_state == ROUND_STEP4)  ? decrypt_key4  : 
          		(current_state == ROUND_STEP5)  ? decrypt_key5  : 
          		(current_state == ROUND_STEP6)  ? decrypt_key6  : 
          		(current_state == ROUND_STEP7)  ? decrypt_key7  : 
          		(current_state == ROUND_STEP8)  ? decrypt_key8  : 
          		(current_state == ROUND_STEP9)  ? decrypt_key9  : 
          		(current_state == ROUND_STEP10) ? decrypt_key10 : 
          		(current_state == ROUND_STEP11) ? decrypt_key11 : 
          		(current_state == ROUND_STEP12) ? decrypt_key12 : 
          		(current_state == ROUND_STEP13) ? decrypt_key13 : 
          128'd0;
      
            assign final_step_txt_in = intermediate_reg;
            assign final_step_key_in = decrypt_key14;
    
        
            // ========== 状态机 =========
            // 当前态
            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) current_state <= IDLE;
                else current_state <= next_state;
            end
        
            // 次态
                always @(*) begin
                    next_state = current_state;
                    case (current_state)
                        IDLE        :   if(start) next_state = FIRST_SETP;
                                        else        next_state = IDLE;

                        FIRST_SETP  :   begin
                            case (key_length)
                                BIT128:     next_state = ROUND_STEP5;
                                BIT192:     next_state = ROUND_STEP3;
                                BIT256:     next_state = ROUND_STEP1;
                                default:    next_state = ROUND_STEP5;
                            endcase             
                        end            
                        ROUND_STEP1 :   next_state = ROUND_STEP2;
                        ROUND_STEP2 :   next_state = ROUND_STEP3;
                        ROUND_STEP3 :   next_state = ROUND_STEP4;
                        ROUND_STEP4 :   next_state = ROUND_STEP5;
                        ROUND_STEP5 :   next_state = ROUND_STEP6;
                        ROUND_STEP6 :   next_state = ROUND_STEP7;
                        ROUND_STEP7 :   next_state = ROUND_STEP8;
                        ROUND_STEP8 :   next_state = ROUND_STEP9;
                        ROUND_STEP9 :   next_state = ROUND_STEP10;                   
                        ROUND_STEP10 :  next_state = ROUND_STEP11;
                        ROUND_STEP11 :  next_state = ROUND_STEP12;  
                        ROUND_STEP12 :   next_state = ROUND_STEP13;
                        ROUND_STEP13 :   next_state = FINAL_STEP;            
                        FINAL_STEP  :   next_state = IDLE;
                        default:   next_state = IDLE; // 
            
                    endcase 
                end
    
            // 各状态操作
            always @(posedge clk or negedge rst_n) begin
            
                // 清零寄存器
                if(!rst_n) begin
                    input_txt_reg       <= 128'd0;        // 输入
                    intermediate_reg    <= 128'd0;        // 中间结果寄存
                    data_out_reg        <= 128'd0;
                    done_reg            <= 1'b0;
                    busy                <= 1'b0;
                end
                else begin
                    done_reg <= 1'b0;
                    case(current_state)
                        IDLE: begin
                            busy     <= 1'b0; 
                            if(start) begin
                                // 锁存输入
                                input_txt_reg  <= data_in;
                                busy           <= 1'b1;

                            end
                        end
                        FIRST_SETP: begin
                              intermediate_reg <= first_step_out;
                              busy             <= 1'b1;
                        end
        
                        ROUND_STEP1: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP2: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP3: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP4: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP5: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP6: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP7: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP8: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP9: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP10: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP11: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP12: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
                        ROUND_STEP13: begin
                              intermediate_reg <= round_step_out;
                              busy             <= 1'b1;
                        end
        
                    // lockdown final data
                        FINAL_STEP: begin
                              data_out_reg <= final_step_out;
                              busy             <= 1'b1;
                              done_reg <= 1'b1;
                        end
        
                        default:;
                    endcase
        
                end
            end
            // ========== 输出分配 ==========
            assign data_out = data_out_reg;
            assign done     = done_reg;
//---Module instantiation---
  first_step_de first_step_de1(
    .data_in(first_step_txt_in),
    .w_in(first_step_key_in),
    .data_out(first_step_out)
);

  round_de round_de2(
    .data_in(round_step_txt_in),
    .key_in(round_step_key_in),
    .data_out(round_step_out)
);

  final_step_de final_step_de3(
    .data_in(final_step_txt_in),
    .key_in(final_step_key_in),
    .data_out(final_step_out)
);

endmodule    //Decrypt
