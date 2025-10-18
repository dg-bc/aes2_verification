// lastround和reverseconvert整合成final_step
module final_step(
input wire [127:0] data_in,
input wire [127:0] key_in,
output wire [127:0] data_out
);
  wire [127:0] lastround1_data_out;

  //----Code starts here: integrated by Robei-----
  // lastround和reverseconvert整合成final_step
//---Module instantiation---
  lastround lastround1(
    .key_in(key_in),
    .data_in(data_in),
    .data_out(lastround1_data_out)
);

  reverseconvert reverseconvert2(
    .data_in(lastround1_data_out),
    .data_out(data_out)
);

endmodule    //final_step
