// 1. RotWord 模块 - 循环左移8位
module rot_word(
input wire [31:0] data_in,
output wire [31:0] data_out
);

  //----Code starts here: integrated by Robei-----
      // 循环左移8位：ABCD -> BCDA
      assign data_out = {data_in[23:0], data_in[31:24]};
endmodule    //rot_word
