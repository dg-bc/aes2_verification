//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
//----------------6_26不再使用（ssm）---------------------
//
//--------------6_27退回计算方法重新使用-------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
module inversesubtytes(
input wire [127:0] data,
output reg [127:0] data_out
);

  //----Code starts here: integrated by Robei-----
  	wire [127:0] tmp_out;
            //  inversesbox q0( .data(data[127:120]),.dout(tmp_out[127:120]) );
            //  inversesbox q1( .data(data[119:112]),.dout(tmp_out[119:112]) );
            //  inversesbox q2( .data(data[111:104]),.dout(tmp_out[111:104]) );
            //  inversesbox q3( .data(data[103:96]),.dout(tmp_out[103:96]) );
             
            //  inversesbox q4( .data(data[95:88]),.dout(tmp_out[95:88]) );
            //  inversesbox q5( .data(data[87:80]),.dout(tmp_out[87:80]) );
            //  inversesbox q6( .data(data[79:72]),.dout(tmp_out[79:72]) );
            //  inversesbox q7( .data(data[71:64]),.dout(tmp_out[71:64]) );
             
            //  inversesbox q8( .data(data[63:56]),.dout(tmp_out[63:56]) );
            //  inversesbox q9( .data(data[55:48]),.dout(tmp_out[55:48]) );
            //  inversesbox q10( .data(data[47:40]),.dout(tmp_out[47:40]) );
            //  inversesbox q11( .data(data[39:32]),.dout(tmp_out[39:32]) );
             
            //  inversesbox q12( .data(data[31:24]),.dout(tmp_out[31:24]) );
            //  inversesbox q13( .data(data[23:16]),.dout(tmp_out[23:16]) );
            //  inversesbox q14( .data(data[15:8]),.dout(tmp_out[15:8]) );
            //  inversesbox q15( .data(data[7:0]),.dout(tmp_out[7:0]) );
        	  
      //  	always@(posedge clk)
          always@(*)
        	begin
        	
        	 data_out<=tmp_out;
        	end
//---Module instantiation---
  inversesbox q0(
    .data(data[127:120]),
    .dout(tmp_out[127:120])
);

  inversesbox q1(
    .data(data[119:112]),
    .dout(tmp_out[119:112])
);

  inversesbox q2(
    .data(data[111:104]),
    .dout(tmp_out[111:104])
);

  inversesbox q3(
    .data(data[103:96]),
    .dout(tmp_out[103:96])
);

  inversesbox q4(
    .data(data[95:88]),
    .dout(tmp_out[95:88])
);

  inversesbox q5(
    .data(data[87:80]),
    .dout(tmp_out[87:80])
);

  inversesbox q6(
    .data(data[79:72]),
    .dout(tmp_out[79:72])
);

  inversesbox q7(
    .data(data[71:64]),
    .dout(tmp_out[71:64])
);

  inversesbox q8(
    .data(data[63:56]),
    .dout(tmp_out[63:56])
);

  inversesbox q9(
    .data(data[55:48]),
    .dout(tmp_out[55:48])
);

  inversesbox q10(
    .data(data[47:40]),
    .dout(tmp_out[47:40])
);

  inversesbox q11(
    .data(data[39:32]),
    .dout(tmp_out[39:32])
);

  inversesbox q12(
    .data(data[31:24]),
    .dout(tmp_out[31:24])
);

  inversesbox q13(
    .data(data[23:16]),
    .dout(tmp_out[23:16])
);

  inversesbox q14(
    .data(data[15:8]),
    .dout(tmp_out[15:8])
);

  inversesbox q15(
    .data(data[7:0]),
    .dout(tmp_out[7:0])
);

endmodule    //inversesubtytes
