// ==============================================================
// -tb--6.30第一版时序控制slave的tb，完成标准三段式状态机读写ram式--
// ------当前使用算核仍为AESDemo2--------------------------------
// ==============================================================
`timescale 1ps/1ps
module apb_master_test();
reg 		PCLK;
reg 		PRESETn;

wire 		PSEL;
wire 		PENABLE;
wire [31:0] PADDR;
wire 		PWRITE;
wire [31:0] PWDATA;
wire [31:0] PRDATA;
wire 		PREADY;
wire 		PSLVERR;


wire 		uart_rx;
wire 		uart_tx;

reg  	  	en_to_dut;
reg [7:0] 	byte_to_dut;

wire apb_slave4_aes_start;
wire apb_slave4_aes_enc_dec;
wire AESDemo33_busy;
wire [127:0] apb_slave4_aes_key;
wire AESDemo33_done;
wire [127:0] apb_slave4_aes_data_in;
wire [127:0] AESDemo33_data_out;

wire        rx_valid;       // 接收数据有效标志
wire [7:0]  rx_data;        // 接收到的数据
wire        rx_overflow;    // 溢出标志
reg [31:0]  received_data;  // 接收到的4字节数据
integer     byte_count;     // 字节计数器

//----Code starts here: integrated by Robei-----
//--------------------------------------
//时钟生成
//--------------------------------------
initial begin
    PCLK    = 0;
	PRESETn = 0;
end
//always #(5) PCLK = ~PCLK; 
always #(5) PCLK   = ~PCLK;


task RESET;
	begin
	PRESETn = 0;
    #100;
	PRESETn = 0;
    #100;
	PRESETn = 1;
	$display("at Time=%t, reset dut",$realtime);
	end
endtask

//--------------------------------------
// =========任务：执行uart测试========
//--------------------------------------
task run_uart_write_test;
    begin
        en_to_dut = 0; byte_to_dut = 0;
        RESET();
		byte_count = 0;
        received_data = 32'h0;
        
        // 发送写操作序列
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "w";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "4";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "1";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "1";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "1";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "1";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "1";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "1";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "1";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "1";
        @(posedge PCLK); en_to_dut <= 0; // 结束发送
        
        // 等待并接收4个字节
        while(byte_count < 4) begin
            wait(rx_valid);  // 等待有效字节
            received_data = received_data | (rx_data << (byte_count * 8));
            $display("at Time=%t, received byte %0d: %h", $realtime, byte_count, rx_data);
            byte_count = byte_count + 1;
        end
        
        $display("=================================================================");
        $display("at Time=%t, FINAL RESULT: 4-byte data = %h", $realtime, received_data);
        $display("=================================================================");
    end
endtask

task run_uart_read_test;
    begin
        en_to_dut = 0; byte_to_dut = 0;
        byte_count = 0;
        received_data = 32'h0;
        
        // 发送读操作序列
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "r";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "0";
        @(posedge PCLK); en_to_dut <= 1; byte_to_dut <= "4";
        @(posedge PCLK); en_to_dut <= 0;
        
        // 等待并接收4个字节
        while(byte_count < 4) begin
            wait(rx_valid);  // 等待有效字节
            received_data = received_data | (rx_data << (byte_count * 8));
            $display("at Time=%t, received byte %0d: %h", $realtime, byte_count, rx_data);
            byte_count = byte_count + 1;
        end
        
        $display("=================================================================");
        $display("at Time=%t, FINAL RESULT: 4-byte data = %h", $realtime, received_data);
        $display("=================================================================");
    end
endtask



initial begin
	run_uart_write_test();
	run_uart_read_test();
	#100000;
	$finish;
end

initial begin
	$dumpfile ("apb_master_test.vcd");
	$dumpvars;
end

initial begin
    $dumpfile("inter.vcd");       // VCD 文件名
    $dumpvars(0, apb_master_test); // 0 = 转储所有层次
    // 注意：VCD 不支持 $dumpSVA 或 $dumpMDA
end

//---Module instantiation---
uart_tx #(
    .FIFO_EA                   ( 8              )
) u_uart_tx (
    .rstn                      ( PRESETn              ),
    .clk                       ( PCLK                 ),
    .i_tready                  (                      ),
    .i_tvalid                  ( en_to_dut            ),
    .i_tdata                   ( byte_to_dut          ),
    .i_tkeep                   ( 1'b1                 ),
    .i_tlast                   ( 1'b0                 ),
    .o_uart_tx                 ( uart_rx              )
);

uart_rx #(
    .FIFO_EA(0)  // 不使用FIFO缓存
) u_uart_rx (
    .rstn       (PRESETn),
    .clk        (PCLK),
    .i_uart_rx  (uart_tx),     // 监控DUT发送的数据
    .o_tready   (1'b1),        // 始终准备好接收
    .o_tvalid   (rx_valid),    // 输出有效标志
    .o_tdata    (rx_data),     // 接收到的数据
    .o_overflow (rx_overflow)  // 溢出标志
);

uart_apb_master uart_apb_master(
    .PCLK					   (PCLK				  ),
    .PRESETn				   (PRESETn				  ),
    .PSEL					   (PSEL				  ),
    .PENABLE				   (PENABLE				  ),
    .PADDR					   (PADDR 				  ),
    .PWRITE					   (PWRITE				  ),
    .PWDATA					   (PWDATA				  ),
    .PRDATA					   (PRDATA				  ),
    .PREADY					   (PREADY				  ),
    .PSLVERR				   (PSLVERR				  ),
	
	.i_uart_rx 				   (uart_rx),
	.o_uart_tx				   (uart_tx)
);

apb_slave apb_slave_inst(
	.aes_start				(apb_slave4_aes_start),
	.aes_enc_dec			(apb_slave4_aes_enc_dec),
	.aes_busy				(AESDemo33_busy),
	.aes_done				(AESDemo33_done),
	.aes_key				(apb_slave4_aes_key),
	.aes_data_in			(apb_slave4_aes_data_in),
	.aes_data_out			(AESDemo33_data_out),
	.PCLK					(PCLK),
	.PRESETn				(PRESETn),
	.PENABLE				(PENABLE),
	.PSEL					(PSEL),
	.PWRITE					(PWRITE),
	.PREADY					(PREADY),
	.PSLVERR				(PSLVERR),
	.PADDR					(PADDR),
	.PWDATA					(PWDATA),
	.PRDATA					(PRDATA)
);

AESDemo3 AESDemo3_inst(
	.rst_n					(PRESETn),
	.start					(apb_slave4_aes_start),
	.enc_dec				(apb_slave4_aes_enc_dec),
	.key_in					(apb_slave4_aes_key),
	.data_in				(apb_slave4_aes_data_in),
	.clk					(PCLK),
	.done					(AESDemo33_done),
	.busy					(AESDemo33_busy),
	.data_out				(AESDemo33_data_out)
);



endmodule    //apb_master_test
