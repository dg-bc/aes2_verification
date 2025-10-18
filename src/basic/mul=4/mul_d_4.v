//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
//----------------6_26不再使用（ssm）---------------------
//
//--------------6_27退回计算方法重新使用-------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
module mul_d_4(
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
  //四联mul_d
//---Module instantiation---
  mul_d mul_d1(
    .data_in(data_in1),
    .data_out(data_out1)
);

  mul_d mul_d2(
    .data_in(data_in2),
    .data_out(data_out2)
);

  mul_d mul_d3(
    .data_in(data_in3),
    .data_out(data_out3)
);

  mul_d mul_d4(
    .data_in(data_in0),
    .data_out(data_out0)
);

endmodule    //mul_d_4
