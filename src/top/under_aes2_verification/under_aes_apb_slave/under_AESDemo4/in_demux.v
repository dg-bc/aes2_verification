module in_demux(
input wire [127:0] data_in,
input wire [1:0] op,
output wire [127:0] data_in_enc,
output wire [127:0] data_in_dec,
output wire key_expand_start,
output wire encrypt_start,
output wire decrypt_start,
input wire start
);

  //----Code starts here: integrated by Robei-----
  // ===== 启动 =====
    	assign key_expand_start   = (op == 2'b01) ? start : 1'b0;
    	assign encrypt_start      = (op == 2'b10) ? start : 1'b0;
      assign decrypt_start      = (op == 2'b11) ? start : 1'b0;
  
  
  // ===== 数据 =====
  	assign data_in_enc   = (op == 2'b10) ? data_in : 128'b0;
  	assign data_in_dec   = (op == 2'b11) ? data_in : 128'b0;
endmodule    //in_demux
