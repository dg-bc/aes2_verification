module aes_controller(
    //===apb=port===
    input  wire         PCLK,
    input  wire         PRESETn,
    // control
    input  wire         PENABLE,
    input  wire         PSEL,
    input  wire         PWRITE,
    output reg          PREADY,
    output reg         PSLVERR,
    // data
    input  wire [31:0]  PADDR,
    input  wire [31:0]  PWDATA,
    output reg  [31:0]  PRDATA,
    
    //===aes=interface===
    // control
    output wire         aes_start,
    output wire [1:0]   aes_op,
    output wire [1:0]   aes_key_length,
    input  wire         aes_busy,
    input  wire         aes_done,    
    // data
    output wire [255:0] aes_key_in,
    output wire [127:0] aes_data_in,
    input  wire [127:0] aes_data_out
);
// ---寄存器声明---
// 数据寄存器
reg [31:0] iv_reg_0;
reg [31:0] iv_reg_1;
reg [31:0] iv_reg_2;
reg [31:0] iv_reg_3;
reg [31:0] input_text_reg_0;
reg [31:0] input_text_reg_1;
reg [31:0] input_text_reg_2;
reg [31:0] input_text_reg_3;
reg [31:0] output_text_reg_0;
reg [31:0] output_text_reg_1;
reg [31:0] output_text_reg_2;
reg [31:0] output_text_reg_3;
reg [31:0] input_key_reg_0;
reg [31:0] input_key_reg_1;
reg [31:0] input_key_reg_2;
reg [31:0] input_key_reg_3;
reg [31:0] input_key_reg_4;
reg [31:0] input_key_reg_5;
reg [31:0] input_key_reg_6;
reg [31:0] input_key_reg_7;
// 控制&状态寄存器
reg [31:0] control_reg;
reg [31:0] state_reg;
reg        op_done;//==//==//
// 地址声明(映射) 
localparam IV_BASE      = 32'h0000_0000; // iv寄存器地址
localparam INPUT_BASE   = 32'h0000_0010; // 输入基地址
localparam OUTPUT_BASE  = 32'h0000_0020; // 输出基地址
localparam CONTROL_ADDR = 32'h0000_0030; // 控制寄存器地址
localparam KEY_BASE     = 32'h0000_0040; // 输入基地址

// =============== APB接口读写寄存器 ===============
  // ---状态机定义---
    // 状态parameter
    localparam IDLE    = 2'd0;
    localparam SETUP   = 2'd1;
    localparam ACCESS  = 2'd2;
    // 状态寄存器
    reg [1:0] current_state, next_state;

  // === 寄存器apb读写逻辑(状态机实现) ===
    // --当前状态--
    always@(posedge PCLK or negedge PRESETn)begin
        if(!PRESETn)begin
            current_state <= IDLE;
        end
        else begin
            current_state <= next_state;
        end
    end

    // --次态--
    always @(*) begin
        case(current_state)
            IDLE:   next_state = (PSEL && !PENABLE) ? SETUP : IDLE;
            SETUP:  next_state = (PENABLE) ? ACCESS : SETUP;
            ACCESS: next_state = IDLE;
            default: next_state = IDLE;
        endcase
    end


    // --工作内容--
    always@(posedge PCLK or negedge PRESETn)begin
        if(!PRESETn)begin
            // 清零全部寄存器
            input_text_reg_0  <= 32'h00;
            input_text_reg_1  <= 32'h00;
            input_text_reg_2  <= 32'h00;
            input_text_reg_3  <= 32'h00;
            control_reg       <= 32'h00;
            state_reg         <= 32'h00;
            input_key_reg_0   <= 32'h00;
            input_key_reg_1   <= 32'h00;
            input_key_reg_2   <= 32'h00;
            input_key_reg_3   <= 32'h00;
            input_key_reg_4   <= 32'h00;
            input_key_reg_5   <= 32'h00;
            input_key_reg_6   <= 32'h00;
            input_key_reg_7   <= 32'h00;
        end else begin
            if (aes_busy)    state_reg[0] <= 0;
            else             state_reg[0] <= state_reg[0];
            case(current_state)
                IDLE:   begin
                    PRDATA <= 32'd0;
                    PREADY <= 1'b0;
                    PSLVERR <= 1'b0;
                end

                SETUP:  begin
                    PRDATA <= 32'd0;
                    PREADY <= 1'b0;
                    PSLVERR <= 1'b0;
                end
                
                ACCESS: begin
                    PREADY <= 1'b1;
                    if(PWRITE)begin
                        // 写
                        case(PADDR)
                            IV_BASE     +32'h00 :;
                            IV_BASE     +32'h04 :;
                            IV_BASE     +32'h08 :;
                            IV_BASE     +32'h0c :;
                            KEY_BASE    +32'h00 : input_key_reg_0   <= PWDATA;
                            KEY_BASE    +32'h04 : input_key_reg_1   <= PWDATA;
                            KEY_BASE    +32'h08 : input_key_reg_2   <= PWDATA;
                            KEY_BASE    +32'h0c : input_key_reg_3   <= PWDATA;
                            KEY_BASE    +32'h10 : input_key_reg_4   <= PWDATA;
                            KEY_BASE    +32'h14 : input_key_reg_5   <= PWDATA;
                            KEY_BASE    +32'h18 : input_key_reg_6   <= PWDATA;
                            KEY_BASE    +32'h1c : input_key_reg_7   <= PWDATA;
                            INPUT_BASE  +32'h00 : input_text_reg_0  <= PWDATA;
                            INPUT_BASE  +32'h04 : input_text_reg_1  <= PWDATA;
                            INPUT_BASE  +32'h08 : input_text_reg_2  <= PWDATA;
                            INPUT_BASE  +32'h0c : input_text_reg_3  <= PWDATA;
                            CONTROL_ADDR+32'h00 : control_reg       <= PWDATA;
                            CONTROL_ADDR+32'h04 : state_reg         <= PWDATA;
                            
                            default:begin
                                PSLVERR <= 1'b1;
                            end
                        endcase
                    end
                    else begin
                        // 读
                        case(PADDR)
                            IV_BASE     +32'h00 : PRDATA <= iv_reg_0;
                            IV_BASE     +32'h04 : PRDATA <= iv_reg_1;
                            IV_BASE     +32'h08 : PRDATA <= iv_reg_2;
                            IV_BASE     +32'h0c : PRDATA <= iv_reg_3;
                            INPUT_BASE  +32'h00 : PRDATA <= input_text_reg_0;
                            INPUT_BASE  +32'h04 : PRDATA <= input_text_reg_1;
                            INPUT_BASE  +32'h08 : PRDATA <= input_text_reg_2;
                            INPUT_BASE  +32'h0c : PRDATA <= input_text_reg_3;
                            OUTPUT_BASE +32'h00 : PRDATA <= output_text_reg_0;
                            OUTPUT_BASE +32'h04 : PRDATA <= output_text_reg_1;
                            OUTPUT_BASE +32'h08 : PRDATA <= output_text_reg_2;
                            OUTPUT_BASE +32'h0c : PRDATA <= output_text_reg_3;
                            KEY_BASE    +32'h00 : PRDATA <= input_key_reg_0;
                            KEY_BASE    +32'h04 : PRDATA <= input_key_reg_1;
                            KEY_BASE    +32'h08 : PRDATA <= input_key_reg_2;
                            KEY_BASE    +32'h0c : PRDATA <= input_key_reg_3;
                            KEY_BASE    +32'h10 : PRDATA <= input_key_reg_4;
                            KEY_BASE    +32'h14 : PRDATA <= input_key_reg_5;
                            KEY_BASE    +32'h18 : PRDATA <= input_key_reg_6;
                            KEY_BASE    +32'h1c : PRDATA <= input_key_reg_7;
                            CONTROL_ADDR+32'h00 : begin
                                // bit0: 无定义，保留
                                // bit1: 操作字(|0NONE|1key_expand|0enc|1dec|)
                                // bit2: 操作字(|0____|0__________|1___|1___|)
                                // bit3: 模式字(|0ECB|1CBC|0CTR|1NONE|)
                                // bit4: 模式字(|0___|0___|1___|1____|)
                                // bit5: 密钥长度(|0_BIT128|1_BIT192|0_BIT256|1_NONE|)
                                // bit6: 密钥长度(|0_______|0_______|1_______|1_____|)
                                                                      /*|   6|    5|  4|  3|  2|  1|   0|*/
                                PRDATA <= {25'h0, control_reg[6:0]};  /*|key_length|_mode__|__op___|none|*/
                            end
                                // bit0: 启动状态（非忙时可读）
                                // bit1: 操作完成标志(op_done)
                                // bit2: 正在计算标志(aes_busy)                                      
                                                                                                       /*|   2|   1|   0|*/                   
                            CONTROL_ADDR+32'h04 : PRDATA <= {29'h0, aes_busy, op_done, state_reg[0]};  /*|busy|done|none|*/            
                            default:begin
                                PSLVERR <= 1'b1;
                                PRDATA <= 32'hDEADBEEF; // 无效地址标记
                            end
                        endcase
                    end
                end
                default:begin
                    // 默认
                    PRDATA <= 32'd0;
                    PREADY <= 1'b0;
                    PSLVERR <= 1'b0;
                end
            endcase
        end
            
    end

// ===== 工作模式控制 =====
    // localparam MODE_ECB_ENC = 
    // localparam MODE_ECB_DEC = 
    localparam [3:0] MODE_CBC_ENC = 4'b0110;// 01100
    localparam [3:0] MODE_CBC_DEC = 4'b0111;
    localparam [3:0] MODE_CTR_ENC = 4'b1010;
    localparam [3:0] MODE_CTR_DEC = 4'b1011;


    localparam [1:0] MODE_ECB = 2'b00;
    localparam [1:0] MODE_CBC = 2'b01;
    localparam [1:0] MODE_CTR = 2'b10;

    localparam [1:0] OP_KEYEXPAND = 2'b01;
    localparam [1:0] OP_ENC = 2'b10;
    localparam [1:0] OP_DEC = 2'b11;

  // === IV更新 ===
    wire [127:0] processed_out;
    wire [127:0] processed_in;        
    always@(posedge PCLK or negedge PRESETn)begin
        if(!PRESETn)begin
            iv_reg_0 <= 0;
            iv_reg_1 <= 0;
            iv_reg_2 <= 0;
            iv_reg_3 <= 0;
        end
        else if (aes_done)begin
            case(control_reg[4:1])
    /* CBC加密 */{MODE_CBC,OP_ENC}:  {iv_reg_0, iv_reg_1, iv_reg_2, iv_reg_3} <= processed_out;
    /* CBC解密 */{MODE_CBC,OP_DEC}:  {iv_reg_0, iv_reg_1, iv_reg_2, iv_reg_3} <= processed_in;
    /* CTR加密 */{MODE_CTR,OP_ENC},  
    /* CTR解密 */{MODE_CTR,OP_DEC}:  iv_reg_3 <= iv_reg_3 + 1;
                default:{iv_reg_0, iv_reg_1, iv_reg_2, iv_reg_3} <= {iv_reg_0, iv_reg_1, iv_reg_2, iv_reg_3};
            endcase 
    //   
        end else if(current_state == ACCESS && PWRITE && (PADDR <= IV_BASE + 32'h0c) && (PADDR >= IV_BASE))begin
            case(PADDR) IV_BASE     +32'h00 : iv_reg_0          <= PWDATA;
                        IV_BASE     +32'h04 : iv_reg_1          <= PWDATA;      
                        IV_BASE     +32'h08 : iv_reg_2          <= PWDATA;
                        IV_BASE     +32'h0c : iv_reg_3          <= PWDATA;
            endcase
        end else {iv_reg_0, iv_reg_1, iv_reg_2, iv_reg_3} <= {iv_reg_0, iv_reg_1, iv_reg_2, iv_reg_3};
    end
  // === 算核控制&数据 ===
    // ---控制---
    assign aes_start = state_reg[0];
    assign aes_op    = (control_reg[4:3] == 2'b10) ? 2'b10 : control_reg[2:1];
    assign aes_key_length = control_reg [6:5];
    // ---数据---
                            /*|   8|   7|   6|    5|  4|  3|  2|  1|    0|*/
                            /*|busy|done|key_length|_mode__|__op___|start|*/
                            // bit1: 操作字(|0NONE|1key_expand|0enc|1dec|)
                            // bit2: 操作字(|0____|0__________|1___|1___|)
                            // bit3: 模式字(|0ECB|1CBC|0CTR|1NONE|)
                            // bit4: 模式字(|0___|0___|1___|1____|)
                            // bit5: 密钥长度(|0_BIT128|1_BIT192|0_BIT256|1_NONE|)
                            // bit6: 密钥长度(|0_______|0_______|1_______|1_____|)

    wire [127:0] input_text = {input_text_reg_0,  input_text_reg_1,   input_text_reg_2,   input_text_reg_3};
    wire [127:0] iv         = {iv_reg_0,          iv_reg_1,           iv_reg_2,           iv_reg_3};
    // wire [127:0] processed_in;     在前面                
    assign processed_in   =   (control_reg[4:1]=={MODE_CBC,OP_ENC}) ? /*cbc_enc*/        {input_text_reg_0 ^ iv_reg_0,   input_text_reg_1 ^ iv_reg_1, input_text_reg_2 ^ iv_reg_2, input_text_reg_3 ^ iv_reg_3}:                           
                              (control_reg[4:1]=={MODE_CTR,OP_ENC}||  /*ctr_enc*/
                               control_reg[4:1]=={MODE_CTR,OP_DEC}) ? /*ctr_dec*/        iv:
                                                                      /*ecb&cbc_dec*/    input_text;

    assign aes_data_in      =   processed_in;
    assign aes_key_in       =  {input_key_reg_0,   input_key_reg_1,    input_key_reg_2,    input_key_reg_3,    input_key_reg_4,    input_key_reg_5,    input_key_reg_6,    input_key_reg_7};
    // ---算核结果锁存---
    initial op_done = 1'b0;
    initial output_text_reg_0 = 32'd0; 
    initial output_text_reg_1 = 32'd0; 
    initial output_text_reg_2 = 32'd0; 
    initial output_text_reg_3 = 32'd0; 

    // wire [127:0] processed_out; 在前面
    assign processed_out =    (control_reg[4:1]=={MODE_CBC,OP_DEC}) ? /*cbc_dec*/      aes_data_out ^ {iv_reg_0, iv_reg_1, iv_reg_2, iv_reg_3}:
                              (control_reg[4:1]=={MODE_CTR,OP_ENC}||  /*ctr_enc*/
                               control_reg[4:1]=={MODE_CTR,OP_DEC}) ? /*ctr_dec*/      aes_data_out ^ input_text:
                                                                      /*ecb&cbc_enc*/  aes_data_out;
    always@(posedge PCLK or negedge PRESETn)begin
        if(!PRESETn)begin
            output_text_reg_0 <= 0;
            output_text_reg_1 <= 0;
            output_text_reg_2 <= 0;
            output_text_reg_3 <= 0;
            op_done <= 1'b0;
        end
        else if (aes_done)begin
            begin
            output_text_reg_0 <= processed_out[127:96];
            output_text_reg_1 <= processed_out[95:64] ;
            output_text_reg_2 <= processed_out[63:32] ;
            output_text_reg_3 <= processed_out[31:0]  ;
            op_done <= 1'b1;
            end
        end
        // 清除done：开始加密后
        else if (aes_start)begin
            op_done <= 1'b0;
        end
    end
endmodule