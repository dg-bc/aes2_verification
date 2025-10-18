module round(
input wire [127:0] key_in,
input wire [127:0] data_in,
output wire [127:0] data_out
);
  wire [127:0] subbytes_data_out, shiftrows_data_out, mixcolumn_data_out;

  //----Code starts here: integrated by Robei-----
//---Module instantiation---
  subbytes subbytes1(
    .data_in(data_in),
    .data_out(subbytes_data_out)
);

  shiftrows shiftrows1(
    .data_in(subbytes_data_out),
    .data_out(shiftrows_data_out)   
);

  mixcolumn mixcolumn1(
    .data_in(shiftrows_data_out),
    .data_out(mixcolumn_data_out)
);

  add_round_key add_round_key2(
    .data_in(mixcolumn_data_out),
    .w_in(key_in),
    .data_out(data_out)
);

endmodule    //round