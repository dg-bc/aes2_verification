module final_step_de(
input wire [127:0] data_in,
input wire [127:0] key_in,
output wire [127:0] data_out
);
  wire [127:0] inv_lastround1_data_out;

  //----Code starts here: integrated by Robei-----
    // inv_lastround和reverseconvert整合成final_step
//---Module instantiation---
  inv_lastround inv_lastround1(
    .key_in(key_in),
    .data_in(data_in),
    .data_out(inv_lastround1_data_out)
);

  reverseconvert reverseconvert2(
    .data_in(inv_lastround1_data_out),
    .data_out(data_out)
);

endmodule    //final_step_de
