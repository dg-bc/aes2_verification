//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-------------------6_26不再使用------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
module mul_3_4(
input wire data_in0,
input wire data_in1,
input wire data_in2,
input wire data_in3,
output wire data_out0,
output wire data_out1,
output wire data_out2,
output wire data_out3
);

  //----Code starts here: integrated by Robei-----
  //四联mul_3
//---Module instantiation---
  mul_3 mul_31(
    .data_out(data_out0),
    .data_in(data_in0)
);

  mul_3 mul_32(
    .data_out(data_out1),
    .data_in(data_in1)
);

  mul_3 mul_33(
    .data_out(data_out2),
    .data_in(data_in2)
);

  mul_3 mul_34(
    .data_out(data_out3),
    .data_in(data_in3)
);

endmodule    //mul_3_4
