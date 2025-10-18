//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
//----------------6_26不再使用（ssm）---------------------
//
//--------------6_27退回计算方法重新使用-------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
module inversemixcolumn(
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
      
    wire [7:0] m9_tmp_out00,m9_tmp_out01,m9_tmp_out02,m9_tmp_out03;
    wire [7:0] mb_tmp_out00,mb_tmp_out01,mb_tmp_out02,mb_tmp_out03;
    wire [7:0] md_tmp_out00,md_tmp_out01,md_tmp_out02,md_tmp_out03;
    wire [7:0] me_tmp_out00,me_tmp_out01,me_tmp_out02,me_tmp_out03;
    
    wire [7:0] m9_tmp_out10,m9_tmp_out11,m9_tmp_out12,m9_tmp_out13;
    wire [7:0] mb_tmp_out10,mb_tmp_out11,mb_tmp_out12,mb_tmp_out13;
    wire [7:0] md_tmp_out10,md_tmp_out11,md_tmp_out12,md_tmp_out13;
    wire [7:0] me_tmp_out10,me_tmp_out11,me_tmp_out12,me_tmp_out13;
    
    wire [7:0] m9_tmp_out20,m9_tmp_out21,m9_tmp_out22,m9_tmp_out23;
    wire [7:0] mb_tmp_out20,mb_tmp_out21,mb_tmp_out22,mb_tmp_out23;
    wire [7:0] md_tmp_out20,md_tmp_out21,md_tmp_out22,md_tmp_out23;
    wire [7:0] me_tmp_out20,me_tmp_out21,me_tmp_out22,me_tmp_out23;
    
    wire [7:0] m9_tmp_out30,m9_tmp_out31,m9_tmp_out32,m9_tmp_out33;
    wire [7:0] mb_tmp_out30,mb_tmp_out31,mb_tmp_out32,mb_tmp_out33;
    wire [7:0] md_tmp_out30,md_tmp_out31,md_tmp_out32,md_tmp_out33;
    wire [7:0] me_tmp_out30,me_tmp_out31,me_tmp_out32,me_tmp_out33;
        
        // mul_9 m1 (.data_in(datain00),.data_out(m9_tmp_out00));
        // mul_9 m2 (.data_in(datain01),.data_out(m9_tmp_out01));
        // mul_9 m3 (.data_in(datain02),.data_out(m9_tmp_out02));
        // mul_9 m4 (.data_in(datain03),.data_out(m9_tmp_out03));
      
        // mul_9 m5 (.data_in(datain10),.data_out(m9_tmp_out10));
        // mul_9 m6 (.data_in(datain11),.data_out(m9_tmp_out11));
        // mul_9 m7 (.data_in(datain12),.data_out(m9_tmp_out12));
        // mul_9 m8 (.data_in(datain13),.data_out(m9_tmp_out13));
      
        // mul_9 m9 (.data_in(datain20),.data_out(m9_tmp_out20));
        // mul_9 m10 (.data_in(datain21),.data_out(m9_tmp_out21));
        // mul_9 m11 (.data_in(datain22),.data_out(m9_tmp_out22));
        // mul_9 m12 (.data_in(datain23),.data_out(m9_tmp_out23));
      
        // mul_9 m13 (.data_in(datain30),.data_out(m9_tmp_out30));
        // mul_9 m14 (.data_in(datain31),.data_out(m9_tmp_out31));
        // mul_9 m15 (.data_in(datain32),.data_out(m9_tmp_out32));
        // mul_9 m16 (.data_in(datain33),.data_out(m9_tmp_out33));
    
        // mul_b m17 (.data_in(datain00),.data_out(mb_tmp_out00));
        // mul_b m18 (.data_in(datain01),.data_out(mb_tmp_out01));
        // mul_b m19 (.data_in(datain02),.data_out(mb_tmp_out02));
        // mul_b m20 (.data_in(datain03),.data_out(mb_tmp_out03));
      
        // mul_b m21 (.data_in(datain10),.data_out(mb_tmp_out10));
        // mul_b m22 (.data_in(datain11),.data_out(mb_tmp_out11));
        // mul_b m23 (.data_in(datain12),.data_out(mb_tmp_out12));
        // mul_b m24 (.data_in(datain13),.data_out(mb_tmp_out13));
      
        // mul_b m25 (.data_in(datain20),.data_out(mb_tmp_out20));
        // mul_b m26 (.data_in(datain21),.data_out(mb_tmp_out21));
        // mul_b m27 (.data_in(datain22),.data_out(mb_tmp_out22));
        // mul_b m28 (.data_in(datain23),.data_out(mb_tmp_out23));
      
        // mul_b m29 (.data_in(datain30),.data_out(mb_tmp_out30));
        // mul_b m30 (.data_in(datain31),.data_out(mb_tmp_out31));
        // mul_b m31 (.data_in(datain32),.data_out(mb_tmp_out32));
        // mul_b m32 (.data_in(datain33),.data_out(mb_tmp_out33));
    
        // mul_d m33 (.data_in(datain00),.data_out(md_tmp_out00));
        // mul_d m34 (.data_in(datain01),.data_out(md_tmp_out01));
        // mul_d m35 (.data_in(datain02),.data_out(md_tmp_out02));
        // mul_d m36 (.data_in(datain03),.data_out(md_tmp_out03));
      
        // mul_d m37 (.data_in(datain10),.data_out(md_tmp_out10));
        // mul_d m38 (.data_in(datain11),.data_out(md_tmp_out11));
        // mul_d m39 (.data_in(datain12),.data_out(md_tmp_out12));
        // mul_d m40 (.data_in(datain13),.data_out(md_tmp_out13));
      
        // mul_d m41 (.data_in(datain20),.data_out(md_tmp_out20));
        // mul_d m42 (.data_in(datain21),.data_out(md_tmp_out21));
        // mul_d m43 (.data_in(datain22),.data_out(md_tmp_out22));
        // mul_d m44 (.data_in(datain23),.data_out(md_tmp_out23));
      
        // mul_d m45 (.data_in(datain30),.data_out(md_tmp_out30));
        // mul_d m46 (.data_in(datain31),.data_out(md_tmp_out31));
        // mul_d m47 (.data_in(datain32),.data_out(md_tmp_out32));
        // mul_d m48 (.data_in(datain33),.data_out(md_tmp_out33));
    
        // mul_e m49 (.data_in(datain00),.data_out(me_tmp_out00));
        // mul_e m50 (.data_in(datain01),.data_out(me_tmp_out01));
        // mul_e m51 (.data_in(datain02),.data_out(me_tmp_out02));
        // mul_e m52 (.data_in(datain03),.data_out(me_tmp_out03));
      
        // mul_e m53 (.data_in(datain10),.data_out(me_tmp_out10));
        // mul_e m54 (.data_in(datain11),.data_out(me_tmp_out11));
        // mul_e m55 (.data_in(datain12),.data_out(me_tmp_out12));
        // mul_e m56 (.data_in(datain13),.data_out(me_tmp_out13));
      
        // mul_e m57 (.data_in(datain20),.data_out(me_tmp_out20));
        // mul_e m58 (.data_in(datain21),.data_out(me_tmp_out21));
        // mul_e m59 (.data_in(datain22),.data_out(me_tmp_out22));
        // mul_e m60 (.data_in(datain23),.data_out(me_tmp_out23));
      
        // mul_e m61 (.data_in(datain30),.data_out(me_tmp_out30));
        // mul_e m62 (.data_in(datain31),.data_out(me_tmp_out31));
        // mul_e m63 (.data_in(datain32),.data_out(me_tmp_out32));
        // mul_e m64 (.data_in(datain33),.data_out(me_tmp_out33));
    
        // 逆列混合输出逻辑
        assign tmp00 = me_tmp_out00 ^ mb_tmp_out10 ^ md_tmp_out20 ^ m9_tmp_out30;
        assign tmp10 = m9_tmp_out00 ^ me_tmp_out10 ^ mb_tmp_out20 ^ md_tmp_out30;
        assign tmp20 = md_tmp_out00 ^ m9_tmp_out10 ^ me_tmp_out20 ^ mb_tmp_out30;
        assign tmp30 = mb_tmp_out00 ^ md_tmp_out10 ^ m9_tmp_out20 ^ me_tmp_out30;
    
        assign tmp01 = me_tmp_out01 ^ mb_tmp_out11 ^ md_tmp_out21 ^ m9_tmp_out31;
        assign tmp11 = m9_tmp_out01 ^ me_tmp_out11 ^ mb_tmp_out21 ^ md_tmp_out31;
        assign tmp21 = md_tmp_out01 ^ m9_tmp_out11 ^ me_tmp_out21 ^ mb_tmp_out31;
        assign tmp31 = mb_tmp_out01 ^ md_tmp_out11 ^ m9_tmp_out21 ^ me_tmp_out31;
    
        assign tmp02 = me_tmp_out02 ^ mb_tmp_out12 ^ md_tmp_out22 ^ m9_tmp_out32;
        assign tmp12 = m9_tmp_out02 ^ me_tmp_out12 ^ mb_tmp_out22 ^ md_tmp_out32;
        assign tmp22 = md_tmp_out02 ^ m9_tmp_out12 ^ me_tmp_out22 ^ mb_tmp_out32;
        assign tmp32 = mb_tmp_out02 ^ md_tmp_out12 ^ m9_tmp_out22 ^ me_tmp_out32;
    
        assign tmp03 = me_tmp_out03 ^ mb_tmp_out13 ^ md_tmp_out23 ^ m9_tmp_out33;
        assign tmp13 = m9_tmp_out03 ^ me_tmp_out13 ^ mb_tmp_out23 ^ md_tmp_out33;
        assign tmp23 = md_tmp_out03 ^ m9_tmp_out13 ^ me_tmp_out23 ^ mb_tmp_out33;
        assign tmp33 = mb_tmp_out03 ^ md_tmp_out13 ^ m9_tmp_out23 ^ me_tmp_out33;
      
      assign data_out = {tmp00,tmp01,tmp02,tmp03,tmp10,tmp11,tmp12,tmp13,tmp20,tmp21,tmp22,tmp23,tmp30,tmp31,tmp32,tmp33};
  
//---Module instantiation---
  mul_9_4 mul_9_40(
    .data_in0(datain00),
    .data_in1(datain01),
    .data_in2(datain02),
    .data_in3(datain03),
    .data_out0(m9_tmp_out00),
    .data_out1(m9_tmp_out01),
    .data_out2(m9_tmp_out02),
    .data_out3(m9_tmp_out03)
);

  mul_9_4 mul_9_41(
    .data_in0(datain10),
    .data_in1(datain11),
    .data_in2(datain12),
    .data_in3(datain13),
    .data_out0(m9_tmp_out10),
    .data_out1(m9_tmp_out11),
    .data_out2(m9_tmp_out12),
    .data_out3(m9_tmp_out13)
);

  mul_9_4 mul_9_42(
    .data_in0(datain20),
    .data_in1(datain21),
    .data_in2(datain22),
    .data_in3(datain23),
    .data_out0(m9_tmp_out20),
    .data_out1(m9_tmp_out21),
    .data_out2(m9_tmp_out22),
    .data_out3(m9_tmp_out23)
);

  mul_9_4 mul_9_43(
    .data_in0(datain30),
    .data_in1(datain31),
    .data_in2(datain32),
    .data_in3(datain33),
    .data_out0(m9_tmp_out30),
    .data_out1(m9_tmp_out31),
    .data_out2(m9_tmp_out32),
    .data_out3(m9_tmp_out33)
);

  mul_b_4 mul_b_40(
    .data_in0(datain00),
    .data_in1(datain01),
    .data_in2(datain02),
    .data_in3(datain03),
    .data_out0(mb_tmp_out00),
    .data_out1(mb_tmp_out01),
    .data_out2(mb_tmp_out02),
    .data_out3(mb_tmp_out03)
);

  mul_b_4 mul_b_41(
    .data_in0(datain10),
    .data_in1(datain11),
    .data_in2(datain12),
    .data_in3(datain13),
    .data_out0(mb_tmp_out10),
    .data_out1(mb_tmp_out11),
    .data_out2(mb_tmp_out12),
    .data_out3(mb_tmp_out13)
);

  mul_b_4 mul_b_42(
    .data_in0(datain20),
    .data_in1(datain21),
    .data_in2(datain22),
    .data_in3(datain23),
    .data_out0(mb_tmp_out20),
    .data_out1(mb_tmp_out21),
    .data_out2(mb_tmp_out22),
    .data_out3(mb_tmp_out23)
);

  mul_b_4 mul_b_43(
    .data_in0(datain30),
    .data_in1(datain31),
    .data_in2(datain32),
    .data_in3(datain33),
    .data_out0(mb_tmp_out30),
    .data_out1(mb_tmp_out31),
    .data_out2(mb_tmp_out32),
    .data_out3(mb_tmp_out33)
);

  mul_d_4 mul_d_40(
    .data_in0(datain00),
    .data_in1(datain01),
    .data_in2(datain02),
    .data_in3(datain03),
    .data_out0(md_tmp_out00),
    .data_out1(md_tmp_out01),
    .data_out2(md_tmp_out02),
    .data_out3(md_tmp_out03)
);

  mul_d_4 mul_d_41(
    .data_in0(datain10),
    .data_in1(datain11),
    .data_in2(datain12),
    .data_in3(datain13),
    .data_out0(md_tmp_out10),
    .data_out1(md_tmp_out11),
    .data_out2(md_tmp_out12),
    .data_out3(md_tmp_out13)
);

  mul_d_4 mul_d_42(
    .data_in0(datain20),
    .data_in1(datain21),
    .data_in2(datain22),
    .data_in3(datain23),
    .data_out0(md_tmp_out20),
    .data_out1(md_tmp_out21),
    .data_out2(md_tmp_out22),
    .data_out3(md_tmp_out23)
);

  mul_d_4 mul_d_43(
    .data_in0(datain30),
    .data_in1(datain31),
    .data_in2(datain32),
    .data_in3(datain33),
    .data_out0(md_tmp_out30),
    .data_out1(md_tmp_out31),
    .data_out2(md_tmp_out32),
    .data_out3(md_tmp_out33)
);

  mul_e_4 mul_e_40(
    .data_in0(datain00),
    .data_in1(datain01),
    .data_in2(datain02),
    .data_in3(datain03),
    .data_out0(me_tmp_out00),
    .data_out1(me_tmp_out01),
    .data_out2(me_tmp_out02),
    .data_out3(me_tmp_out03)
);

  mul_e_4 mul_e_41(
    .data_in0(datain10),
    .data_in1(datain11),
    .data_in2(datain12),
    .data_in3(datain13),
    .data_out0(me_tmp_out10),
    .data_out1(me_tmp_out11),
    .data_out2(me_tmp_out12),
    .data_out3(me_tmp_out13)
);

  mul_e_4 mul_e_42(
    .data_in0(datain20),
    .data_in1(datain21),
    .data_in2(datain22),
    .data_in3(datain23),
    .data_out0(me_tmp_out20),
    .data_out1(me_tmp_out21),
    .data_out2(me_tmp_out22),
    .data_out3(me_tmp_out23)
);

  mul_e_4 mul_e_43(
    .data_in0(datain30),
    .data_in1(datain31),
    .data_in2(datain32),
    .data_in3(datain33),
    .data_out0(me_tmp_out30),
    .data_out1(me_tmp_out31),
    .data_out2(me_tmp_out32),
    .data_out3(me_tmp_out33)
);

endmodule    //inversemixcolumn
