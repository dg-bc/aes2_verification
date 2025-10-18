// 3. RconXor 模块 - 轮常数异或
module rcon_xor(
input wire [31:0] data_in,
output wire [31:0] data_out,
input wire [3:0] rcon_index
);

  //----Code starts here: integrated by Robei-----
      // 轮常数ROM
      reg [31:0] rcon[0:15];
      initial begin
          rcon[1] = 32'h01000000; rcon[2] = 32'h02000000;
          rcon[3] = 32'h04000000; rcon[4] = 32'h08000000;
          rcon[5] = 32'h10000000; rcon[6] = 32'h20000000;
          rcon[7] = 32'h40000000; rcon[8] = 32'h80000000;
          rcon[9] = 32'h1b000000; rcon[10] = 32'h36000000;
      end
      assign data_out = data_in ^ rcon[rcon_index];
endmodule    //rcon_xor
