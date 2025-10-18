// 4. xor 模块 - 异或
module normal_xor(
input wire [31:0] xor_a,
input wire [31:0] xor_b,
output wire [31:0] data_out
);

  //----Code starts here: integrated by Robei-----
    assign data_out = (xor_a ^ xor_b);
endmodule    // xor
