module add_round_key(
input wire [127:0] data_in,
input wire [127:0] w_in,
output wire [127:0] data_out
);

  //----Code starts here: integrated by Robei-----
    wire [7:0] tmp00,tmp01,tmp02,tmp03;
    wire [7:0] tmp10,tmp11,tmp12,tmp13;
    wire [7:0] tmp20,tmp21,tmp22,tmp23;
    wire [7:0] tmp30,tmp31,tmp32,tmp33;
    
    wire [7:0] win00,win01,win02,win03;
    wire [7:0] win10,win11,win12,win13;
    wire [7:0] win20,win21,win22,win23;
    wire [7:0] win30,win31,win32,win33;
    
    wire [7:0] datain00,datain01,datain02,datain03;
    wire [7:0] datain10,datain11,datain12,datain13;
    wire [7:0] datain20,datain21,datain22,datain23;
    wire [7:0] datain30,datain31,datain32,datain33;
    
    // w_in[127:0] 拆分成16个8-bit wire
      assign win00 = w_in[127:120];
      assign win01 = w_in[119:112];
      assign win02 = w_in[111:104];
      assign win03 = w_in[103:96];
      assign win10 = w_in[95:88];
      assign win11 = w_in[87:80];
      assign win12 = w_in[79:72];
      assign win13 = w_in[71:64];
      assign win20 = w_in[63:56];
      assign win21 = w_in[55:48];
      assign win22 = w_in[47:40];
      assign win23 = w_in[39:32];
      assign win30 = w_in[31:24];
      assign win31 = w_in[23:16];
      assign win32 = w_in[15:8];
      assign win33 = w_in[7:0];
    
    // data_in[127:0] 拆分成16个8-bit wire
      assign datain00 = data_in[127:120];
      assign datain01 = data_in[119:112];
      assign datain02 = data_in[111:104];
      assign datain03 = data_in[103:96];
      assign datain10 = data_in[95:88];
      assign datain11 = data_in[87:80];
      assign datain12 = data_in[79:72];
      assign datain13 = data_in[71:64];
      assign datain20 = data_in[63:56];
      assign datain21 = data_in[55:48];
      assign datain22 = data_in[47:40];
      assign datain23 = data_in[39:32];
      assign datain30 = data_in[31:24];
      assign datain31 = data_in[23:16];
      assign datain32 = data_in[15:8];
      assign datain33 = data_in[7:0];
    
      assign tmp00 = win00 ^ datain00;
      assign tmp10 = win01 ^ datain10;
      assign tmp20 = win02 ^ datain20;
      assign tmp30 = win03 ^ datain30;
    
      assign tmp01 = win10 ^ datain01;
      assign tmp11 = win11 ^ datain11;
      assign tmp21 = win12 ^ datain21;
      assign tmp31 = win13 ^ datain31;
    
      assign tmp02 = win20 ^ datain02;
      assign tmp12 = win21 ^ datain12;
      assign tmp22 = win22 ^ datain22;
      assign tmp32 = win23 ^ datain32;
    
      assign tmp03 = win30 ^ datain03;
      assign tmp13 = win31 ^ datain13;
      assign tmp23 = win32 ^ datain23;
      assign tmp33 = win33 ^ datain33;
    
    assign data_out = {tmp00,tmp01,tmp02,tmp03,tmp10,tmp11,tmp12,tmp13,tmp20,tmp21,tmp22,tmp23,tmp30,tmp31,tmp32,tmp33};
    
    
endmodule    //add_round_key
