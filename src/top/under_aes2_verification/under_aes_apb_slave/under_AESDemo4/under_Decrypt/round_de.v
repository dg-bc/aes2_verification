module round_de(
input wire [127:0] data_in,
input wire [127:0] key_in,
output wire [127:0] data_out
);
  wire [127:0] inverseshiftrows1_data_out;
  wire [127:0] inversesubtytes2_data_out;
  wire [127:0] add_round_key3_data_out;

  //----Code starts here: integrated by Robei-----
//---Module instantiation---
  inverseshiftrows inverseshiftrows1(
    .data_in(data_in),
    .data_out(inverseshiftrows1_data_out)
);

  inversesubtytes inversesubtytes2(
    .data(inverseshiftrows1_data_out),
    .data_out(inversesubtytes2_data_out)
);

  add_round_key add_round_key3(
    .data_in(inversesubtytes2_data_out),
    .w_in(key_in),
    .data_out(add_round_key3_data_out)
);

  inversemixcolumn inversemixcolumn4(
    .data_in(add_round_key3_data_out),
    .data_out(data_out)
);

endmodule    //round_de
