//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
//----------------6_26不再使用（ssm）---------------------
//
//--------------6_27退回计算方法重新使用-------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
module mul_e_4(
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
  //四联mul_e
//---Module instantiation---
  mul_e mul_e1(
    .data_in(data_in1),
    .data_out(data_out1)
);

  mul_e mul_e2(
    .data_in(data_in2),
    .data_out(data_out2)
);

  mul_e mul_e3(
    .data_in(data_in3),
    .data_out(data_out3)
);

  mul_e mul_e0(
    .data_in(data_in0),
    .data_out(data_out0)
);

endmodule    //mul_e_4
