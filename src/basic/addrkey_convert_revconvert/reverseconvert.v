// lastround和reverseconvert封装在一起，内部不需要clk
module reverseconvert(
input wire [127:0] data_in,
output wire [127:0] data_out
);

  //----Code starts here: integrated by Robei-----
  //实现输入128位状态矩阵转置
    wire [7:0] tmp00,tmp01,tmp02,tmp03;
    wire [7:0] tmp10,tmp11,tmp12,tmp13;
    wire [7:0] tmp20,tmp21,tmp22,tmp23;
    wire [7:0] tmp30,tmp31,tmp32,tmp33;
    
      assign tmp00 = data_in[127:120];
      assign tmp01 = data_in[119:112];
      assign tmp02 = data_in[111:104];
      assign tmp03 = data_in[103:96];
      assign tmp10 = data_in[95:88];
      assign tmp11 = data_in[87:80];
      assign tmp12 = data_in[79:72];
      assign tmp13 = data_in[71:64];
      assign tmp20 = data_in[63:56];
      assign tmp21 = data_in[55:48];
      assign tmp22 = data_in[47:40];
      assign tmp23 = data_in[39:32];
      assign tmp30 = data_in[31:24];
      assign tmp31 = data_in[23:16];
      assign tmp32 = data_in[15:8];
      assign tmp33 = data_in[7:0];
     
      assign data_out={tmp00,tmp10,tmp20,tmp30,tmp01,tmp11,tmp21,tmp31,tmp02,tmp12,tmp22,tmp32,tmp03,tmp13,tmp23,tmp33};
  
endmodule    //reverseconvert
