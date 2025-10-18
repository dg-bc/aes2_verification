//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
//-------------------6_26不再使用------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
module mixcolumn(
input wire [127:0] data_in,
output wire [127:0] data_out
);

  //----Code starts here: integrated by Robei-----
    wire [7:0] tmp00,tmp01,tmp02,tmp03;
    wire [7:0] tmp10,tmp11,tmp12,tmp13;
    wire [7:0] tmp20,tmp21,tmp22,tmp23;
    wire [7:0] tmp30,tmp31,tmp32,tmp33;
    
    wire [7:0] datain00,datain01,datain02,datain03;
    wire [7:0] datain10,datain11,datain12,datain13;
    wire [7:0] datain20,datain21,datain22,datain23;
    wire [7:0] datain30,datain31,datain32,datain33;
    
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
    
      wire [7:0] m2_tmp_out00,m2_tmp_out01,m2_tmp_out02,m2_tmp_out03;
      wire [7:0] m3_tmp_out00,m3_tmp_out01,m3_tmp_out02,m3_tmp_out03;
    
      wire [7:0] m2_tmp_out10,m2_tmp_out11,m2_tmp_out12,m2_tmp_out13;
      wire [7:0] m3_tmp_out10,m3_tmp_out11,m3_tmp_out12,m3_tmp_out13;
    
      wire [7:0] m2_tmp_out20,m2_tmp_out21,m2_tmp_out22,m2_tmp_out23;
      wire [7:0] m3_tmp_out20,m3_tmp_out21,m3_tmp_out22,m3_tmp_out23;
    
      wire [7:0] m2_tmp_out30,m2_tmp_out31,m2_tmp_out32,m2_tmp_out33;
      wire [7:0] m3_tmp_out30,m3_tmp_out31,m3_tmp_out32,m3_tmp_out33;
    
    //assign tmp1=m_data_in[31:24];
    //assign tmp2=m_data_in[23:16];
    //assign tmp3=m_data_in[15:8];
    //assign tmp4=m_data_in[7:0];
    
    
    assign tmp00 = m2_tmp_out00 ^ m3_tmp_out10 ^ datain20 ^ datain30;
    assign tmp10 = datain00 ^ m2_tmp_out10 ^ m3_tmp_out20 ^ datain30;
    assign tmp20 = datain00 ^ datain10 ^ m2_tmp_out20 ^ m3_tmp_out30;
    assign tmp30 = m3_tmp_out00 ^ datain10 ^ datain20 ^ m2_tmp_out30;
    
    assign tmp01 = m2_tmp_out01 ^ m3_tmp_out11 ^ datain21 ^ datain31;
    assign tmp11 = datain01 ^ m2_tmp_out11 ^ m3_tmp_out21 ^ datain31;
    assign tmp21 = datain01 ^ datain11 ^ m2_tmp_out21 ^ m3_tmp_out31;
    assign tmp31 = m3_tmp_out01 ^ datain11 ^ datain21 ^ m2_tmp_out31;
    
    assign tmp02 = m2_tmp_out02 ^ m3_tmp_out12 ^ datain22 ^ datain32;
    assign tmp12 = datain02 ^ m2_tmp_out12 ^ m3_tmp_out22 ^ datain32;
    assign tmp22 = datain02 ^ datain12 ^ m2_tmp_out22 ^ m3_tmp_out32;
    assign tmp32 = m3_tmp_out02 ^ datain12 ^ datain22 ^ m2_tmp_out32;
    
    assign tmp03 = m2_tmp_out03 ^ m3_tmp_out13 ^ datain23 ^ datain33;
    assign tmp13 = datain03 ^ m2_tmp_out13 ^ m3_tmp_out23 ^ datain33;
    assign tmp23 = datain03 ^ datain13 ^ m2_tmp_out23 ^ m3_tmp_out33;
    assign tmp33 = m3_tmp_out03 ^ datain13 ^ datain23 ^ m2_tmp_out33;
    
    assign data_out = {tmp00,tmp01,tmp02,tmp03,tmp10,tmp11,tmp12,tmp13,tmp20,tmp21,tmp22,tmp23,tmp30,tmp31,tmp32,tmp33};
    
//---Module instantiation---
  mul_2 mul_21(
    .data_in(datain00),
    .data_out(m2_tmp_out00)
);

  mul_2 mul_22(
    .data_in(datain01),
    .data_out(m2_tmp_out01)
);

  mul_2 mul_23(
    .data_in(datain02),
    .data_out(m2_tmp_out02)
);

  mul_2 mul_24(
    .data_in(datain03),
    .data_out(m2_tmp_out03)
);

  mul_2 mul_25(
    .data_in(datain10),
    .data_out(m2_tmp_out10)
);

  mul_2 mul_26(
    .data_in(datain11),
    .data_out(m2_tmp_out11)
);

  mul_2 mul_27(
    .data_in(datain12),
    .data_out(m2_tmp_out12)
);

  mul_2 mul_28(
    .data_in(datain13),
    .data_out(m2_tmp_out13)
);

  mul_2 mul_29(
    .data_in(datain20),
    .data_out(m2_tmp_out20)
);

  mul_2 mul_210(
    .data_in(datain21),
    .data_out(m2_tmp_out21)
);

  mul_2 mul_211(
    .data_in(datain22),
    .data_out(m2_tmp_out22)
);

  mul_2 mul_212(
    .data_in(datain23),
    .data_out(m2_tmp_out23)
);

  mul_2 mul_213(
    .data_in(datain30),
    .data_out(m2_tmp_out30)
);

  mul_2 mul_214(
    .data_in(datain31),
    .data_out(m2_tmp_out31)
);

  mul_2 mul_215(
    .data_in(datain32),
    .data_out(m2_tmp_out32)
);

  mul_2 mul_216(
    .data_in(datain33),
    .data_out(m2_tmp_out33)
);

  mul_3 mul_317(
    .data_out(m3_tmp_out00),
    .data_in(datain00)
);

  mul_3 mul_318(
    .data_out(m3_tmp_out01),
    .data_in(datain01)
);

  mul_3 mul_319(
    .data_out(m3_tmp_out02),
    .data_in(datain02)
);

  mul_3 mul_320(
    .data_out(m3_tmp_out03),
    .data_in(datain03)
);

  mul_3 mul_321(
    .data_out(m3_tmp_out10),
    .data_in(datain10)
);

  mul_3 mul_322(
    .data_out(m3_tmp_out11),
    .data_in(datain11)
);

  mul_3 mul_323(
    .data_out(m3_tmp_out12),
    .data_in(datain12)
);

  mul_3 mul_324(
    .data_out(m3_tmp_out13),
    .data_in(datain13)
);

  mul_3 mul_325(
    .data_out(m3_tmp_out20),
    .data_in(datain20)
);

  mul_3 mul_326(
    .data_out(m3_tmp_out21),
    .data_in(datain21)
);

  mul_3 mul_327(
    .data_out(m3_tmp_out22),
    .data_in(datain22)
);

  mul_3 mul_328(
    .data_out(m3_tmp_out23),
    .data_in(datain23)
);

  mul_3 mul_329(
    .data_out(m3_tmp_out30),
    .data_in(datain30)
);

  mul_3 mul_330(
    .data_out(m3_tmp_out31),
    .data_in(datain31)
);

  mul_3 mul_331(
    .data_out(m3_tmp_out32),
    .data_in(datain32)
);

  mul_3 mul_332(
    .data_out(m3_tmp_out33),
    .data_in(datain33)
);

endmodule    //mixcolumn
