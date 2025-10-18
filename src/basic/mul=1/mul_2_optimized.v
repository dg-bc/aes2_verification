module mul_2_optimized(
input wire [7:0] data_in,
output wire [7:0] data_out
);

  // 优化的GF(2^8)乘法实现，使用移位和条件异或
  // data_out = data_in * 2 in GF(2^8)
  assign data_out = {data_in[6:0], 1'b0} ^ (8'h1b & {8{data_in[7]}});

endmodule
