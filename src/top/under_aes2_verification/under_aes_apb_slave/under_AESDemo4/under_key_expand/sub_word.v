// 2. SubWord 模块 - 4个并行S盒替换
module sub_word(
input wire [31:0] data_in,
output wire [31:0] data_out
);

  //----Code starts here: integrated by Robei-----
      // S盒模块输出
      wire [7:0] sbox_out [3:0];
      assign data_out = {sbox_out[3], sbox_out[2], sbox_out[1], sbox_out[0]};
//---Module instantiation---
  sbox sbox0(
    .dout(sbox_out[3]),
    .data(data_in[31:24])
);

  sbox sbox1(
    .dout(sbox_out[2]),
    .data(data_in[23:16])
);

  sbox sbox2(
    .dout(sbox_out[1]),
    .data(data_in[15:8])
);

  sbox sbox3(
    .dout(sbox_out[0]),
    .data(data_in[7:0])
);

endmodule    //sub_word
