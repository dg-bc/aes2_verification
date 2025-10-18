//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
//----------------6_26不再使用（ssm）---------------------
//
//--------------6_27退回计算方法重新使用-------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
module mul_9_4(
input wire [7:0] data_in0,
input wire [7:0] data_in1,
input wire [7:0] data_in2,
input wire [7:0] data_in3,
output wire [7:0] data_out0,
output wire [7:0] data_out1,
output wire [7:0] data_out2,
output wire [7:0] data_out3
);

  //----Code starts here: integrated by Robei-----
  //四联mul_9
//---Module instantiation---
  mul_9 mul_91(
    .data_in(data_in1),
    .data_out(data_out1)
);

  mul_9 mul_92(
    .data_in(data_in2),
    .data_out(data_out2)
);

  mul_9 mul_93(
    .data_in(data_in3),
    .data_out(data_out3)
);

  mul_9 mul_90(
    .data_in(data_in0),
    .data_out(data_out0)
);

endmodule    //mul_9_4
