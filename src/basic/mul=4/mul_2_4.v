//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-------------------6_26不再使用------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
module mul_2_4(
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
  //四联mul_2
//---Module instantiation---
  mul_2 mul_20(
    .data_in(data_in0),
    .data_out(data_out0)
);

  mul_2 mul_22(
    .data_in(data_in2),
    .data_out(data_out2)
);

  mul_2 mul_23(
    .data_in(data_in3),
    .data_out(data_out3)
);

  mul_2 mul_21(
    .data_in(data_in1),
    .data_out(data_out1)
);

endmodule    //mul_2_4
