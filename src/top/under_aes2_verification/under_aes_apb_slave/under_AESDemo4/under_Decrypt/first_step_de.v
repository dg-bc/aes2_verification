module first_step_de(
input wire [127:0] data_in,
input wire [127:0] w_in,
output wire [127:0] data_out
);
  wire [127:0] convert1_data_out;

  //----Code starts here: integrated by Robei-----
    //convert和add_round_key整合为first_step
//---Module instantiation---
  convert convert1(
    .data_in(data_in),
    .data_out(convert1_data_out)
);

  add_round_key add_round_key2(
    .data_in(convert1_data_out),
    .w_in(w_in),
    .data_out(data_out)
);

endmodule    //first_step_de
