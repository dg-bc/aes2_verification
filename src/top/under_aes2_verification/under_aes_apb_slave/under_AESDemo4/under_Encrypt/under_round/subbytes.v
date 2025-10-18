module subbytes(
input wire [127:0] data_in,
output reg [127:0] data_out
);

  //----Code starts here: integrated by Robei-----
  	wire [127:0] tmp_out;
  		
  		
  	//always@(posedge clk)
      always@(*)
  	begin
  	
  	 data_out<=tmp_out;
  	end
      
     // assign tmp_cout_signal = tmp_out;
  
//---Module instantiation---
  sbox sbox1(
    .dout(tmp_out[127:120]),
    .data(data_in[127:120])
);

  sbox sbox2(
    .dout(tmp_out[119:112]),
    .data(data_in[119:112])
);

  sbox sbox3(
    .dout(tmp_out[111:104]),
    .data(data_in[111:104])
);

  sbox sbox4(
    .dout(tmp_out[103:96]),
    .data(data_in[103:96])
);

  sbox sbox5(
    .dout(tmp_out[95:88]),
    .data(data_in[95:88])
);

  sbox sbox6(
    .dout(tmp_out[87:80]),
    .data(data_in[87:80])
);

  sbox sbox7(
    .dout(tmp_out[79:72]),
    .data(data_in[79:72])
);

  sbox sbox8(
    .dout(tmp_out[71:64]),
    .data(data_in[71:64])
);

  sbox sbox9(
    .dout(tmp_out[63:56]),
    .data(data_in[63:56])
);

  sbox sbox10(
    .dout(tmp_out[55:48]),
    .data(data_in[55:48])
);

  sbox sbox11(
    .dout(tmp_out[47:40]),
    .data(data_in[47:40])
);

  sbox sbox12(
    .dout(tmp_out[39:32]),
    .data(data_in[39:32])
);

  sbox sbox13(
    .dout(tmp_out[31:24]),
    .data(data_in[31:24])
);

  sbox sbox14(
    .dout(tmp_out[23:16]),
    .data(data_in[23:16])
);

  sbox sbox15(
    .dout(tmp_out[15:8]),
    .data(data_in[15:8])
);

  sbox sbox16(
    .dout(tmp_out[7:0]),
    .data(data_in[7:0])
);

endmodule    //subbytes
