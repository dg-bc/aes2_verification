// lastround和reverseconvert封装在一起，内部不需要clk
module lastround(
input wire [127:0] key_in,
input wire [127:0] data_in,
output wire [127:0] data_out
);
  wire [127:0] subbytes1_data_out;
  wire [127:0] shiftrows2_data_out;

  //----Code starts here: integrated by Robei-----
  wire [127:0]sub_data_out,shift_data_out,mix_data_out, round_data_out; 
    
    
    //subbytes a1(.clk(clk),.data(data_in),.data_out(sub_data_out));
    //shiftrows a2(.clk(clk),.data_in(sub_data_out),.data_out(shift_data_out));
    //mixcolumn a3(.clk(clk),.data_in(shift_data_out),.data_out(mix_data_out));   //最后一轮不需要列混合
    //add_round_key a4(.clk(clk),.data_in(shift_data_out),.w_in(key_in),.data_out(round_data_out));
    //assign data_out=mix_data_out^key_in;    //后续思考是否能优化
    assign data_out = round_data_out;
//---Module instantiation---
  subbytes subbytes1(
    .data_in(data_in),
    .data_out(subbytes1_data_out)
);

  shiftrows shiftrows2(
    .data_in(subbytes1_data_out),
    .data_out(shiftrows2_data_out)
);

  add_round_key add_round_key3(
    .data_in(shiftrows2_data_out),
    .w_in(key_in),
    .data_out(data_out)
);

endmodule    //lastround
