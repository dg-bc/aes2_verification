//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
//--------------6_27退回计算方式不再使用-------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++
module ssm_inv(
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
    
      wire [7:0] m9is_tmp_out00,m9is_tmp_out01,m9is_tmp_out02,m9is_tmp_out03;
      wire [7:0] mbis_tmp_out00,mbis_tmp_out01,mbis_tmp_out02,mbis_tmp_out03;
      wire [7:0] mdis_tmp_out00,mdis_tmp_out01,mdis_tmp_out02,mdis_tmp_out03;
      wire [7:0] meis_tmp_out00,meis_tmp_out01,meis_tmp_out02,meis_tmp_out03;
        
      wire [7:0] m9is_tmp_out10,m9is_tmp_out11,m9is_tmp_out12,m9is_tmp_out13;
      wire [7:0] mbis_tmp_out10,mbis_tmp_out11,mbis_tmp_out12,mbis_tmp_out13;
      wire [7:0] mdis_tmp_out10,mdis_tmp_out11,mdis_tmp_out12,mdis_tmp_out13;
      wire [7:0] meis_tmp_out10,meis_tmp_out11,meis_tmp_out12,meis_tmp_out13;
      
      wire [7:0] m9is_tmp_out20,m9is_tmp_out21,m9is_tmp_out22,m9is_tmp_out23;
      wire [7:0] mbis_tmp_out20,mbis_tmp_out21,mbis_tmp_out22,mbis_tmp_out23;
      wire [7:0] mdis_tmp_out20,mdis_tmp_out21,mdis_tmp_out22,mdis_tmp_out23;
      wire [7:0] meis_tmp_out20,meis_tmp_out21,meis_tmp_out22,meis_tmp_out23;
      
      wire [7:0] m9is_tmp_out30,m9is_tmp_out31,m9is_tmp_out32,m9is_tmp_out33;
      wire [7:0] mbis_tmp_out30,mbis_tmp_out31,mbis_tmp_out32,mbis_tmp_out33;
      wire [7:0] mdis_tmp_out30,mdis_tmp_out31,mdis_tmp_out32,mdis_tmp_out33;
      wire [7:0] meis_tmp_out30,meis_tmp_out31,meis_tmp_out32,meis_tmp_out33;
      
      mul_9_inv_sbox m9is1( .data_in(datain00),.data_out(m9is_tmp_out00));
      mul_9_inv_sbox m9is2( .data_in(datain01),.data_out(m9is_tmp_out01));
      mul_9_inv_sbox m9is3( .data_in(datain02),.data_out(m9is_tmp_out02));
      mul_9_inv_sbox m9is4( .data_in(datain03),.data_out(m9is_tmp_out03));  
      
      mul_9_inv_sbox m9is5( .data_in(datain10),.data_out(m9is_tmp_out10));
      mul_9_inv_sbox m9is6( .data_in(datain11),.data_out(m9is_tmp_out11));
      mul_9_inv_sbox m9is7( .data_in(datain12),.data_out(m9is_tmp_out12));
      mul_9_inv_sbox m9is8( .data_in(datain13),.data_out(m9is_tmp_out13));  
  
      mul_9_inv_sbox m9is9( .data_in(datain20),.data_out(m9is_tmp_out20));
      mul_9_inv_sbox m9is10( .data_in(datain21),.data_out(m9is_tmp_out21));
      mul_9_inv_sbox m9is11( .data_in(datain22),.data_out(m9is_tmp_out22));
      mul_9_inv_sbox m9is12( .data_in(datain23),.data_out(m9is_tmp_out23)); 
      
      mul_9_inv_sbox m9is13( .data_in(datain30),.data_out(m9is_tmp_out30));
      mul_9_inv_sbox m9is14( .data_in(datain31),.data_out(m9is_tmp_out31));
      mul_9_inv_sbox m9is15( .data_in(datain32),.data_out(m9is_tmp_out32));
      mul_9_inv_sbox m9is16( .data_in(datain33),.data_out(m9is_tmp_out33)); 
      
      mul_b_inv_sbox mbisis1( .data_in(datain00),.data_out(mbis_tmp_out00));
      mul_b_inv_sbox mbisis2( .data_in(datain01),.data_out(mbis_tmp_out01));
      mul_b_inv_sbox mbisis3( .data_in(datain02),.data_out(mbis_tmp_out02));
      mul_b_inv_sbox mbis4( .data_in(datain03),.data_out(mbis_tmp_out03));  
      
      mul_b_inv_sbox mbis5( .data_in(datain10),.data_out(mbis_tmp_out10));
      mul_b_inv_sbox mbis6( .data_in(datain11),.data_out(mbis_tmp_out11));
      mul_b_inv_sbox mbis7( .data_in(datain12),.data_out(mbis_tmp_out12));
      mul_b_inv_sbox mbis8( .data_in(datain13),.data_out(mbis_tmp_out13));  
  
      mul_b_inv_sbox mbis9( .data_in(datain20),.data_out(mbis_tmp_out20));
      mul_b_inv_sbox mbis10( .data_in(datain21),.data_out(mbis_tmp_out21));
      mul_b_inv_sbox mbis11( .data_in(datain22),.data_out(mbis_tmp_out22));
      mul_b_inv_sbox mbis12( .data_in(datain23),.data_out(mbis_tmp_out23)); 
      
      mul_b_inv_sbox mbis13( .data_in(datain30),.data_out(mbis_tmp_out30));
      mul_b_inv_sbox mbis14( .data_in(datain31),.data_out(mbis_tmp_out31));
      mul_b_inv_sbox mbis15( .data_in(datain32),.data_out(mbis_tmp_out32));
      mul_b_inv_sbox mbis16( .data_in(datain33),.data_out(mbis_tmp_out33));         
            
      mul_d_inv_sbox mdis1( .data_in(datain00),.data_out(mdis_tmp_out00));
      mul_d_inv_sbox mdis2( .data_in(datain01),.data_out(mdis_tmp_out01));
      mul_d_inv_sbox mdis3( .data_in(datain02),.data_out(mdis_tmp_out02));
      mul_d_inv_sbox mdis4( .data_in(datain03),.data_out(mdis_tmp_out03));  
      
      mul_d_inv_sbox mdis5( .data_in(datain10),.data_out(mdis_tmp_out10));
      mul_d_inv_sbox mdis6( .data_in(datain11),.data_out(mdis_tmp_out11));
      mul_d_inv_sbox mdis7( .data_in(datain12),.data_out(mdis_tmp_out12));
      mul_d_inv_sbox mdis8( .data_in(datain13),.data_out(mdis_tmp_out13));  
  
      mul_d_inv_sbox mdis9( .data_in(datain20),.data_out(mdis_tmp_out20));
      mul_d_inv_sbox mdis10( .data_in(datain21),.data_out(mdis_tmp_out21));
      mul_d_inv_sbox mdis11( .data_in(datain22),.data_out(mdis_tmp_out22));
      mul_d_inv_sbox mdis12( .data_in(datain23),.data_out(mdis_tmp_out23)); 
      
      mul_d_inv_sbox mdis13( .data_in(datain30),.data_out(mdis_tmp_out30));
      mul_d_inv_sbox mdis14( .data_in(datain31),.data_out(mdis_tmp_out31));
      mul_d_inv_sbox mdis15( .data_in(datain32),.data_out(mdis_tmp_out32));
      mul_d_inv_sbox mdis16( .data_in(datain33),.data_out(mdis_tmp_out33));             
                      
      mul_e_inv_sbox meis1( .data_in(datain00),.data_out(meis_tmp_out00));
      mul_e_inv_sbox meis2( .data_in(datain01),.data_out(meis_tmp_out01));
      mul_e_inv_sbox meis3( .data_in(datain02),.data_out(meis_tmp_out02));
      mul_e_inv_sbox meis4( .data_in(datain03),.data_out(meis_tmp_out03));  
      
      mul_e_inv_sbox meis5( .data_in(datain10),.data_out(meis_tmp_out10));
      mul_e_inv_sbox meis6( .data_in(datain11),.data_out(meis_tmp_out11));
      mul_e_inv_sbox meis7( .data_in(datain12),.data_out(meis_tmp_out12));
      mul_e_inv_sbox meis8( .data_in(datain13),.data_out(meis_tmp_out13));  
  
      mul_e_inv_sbox meis9( .data_in(datain20),.data_out(meis_tmp_out20));
      mul_e_inv_sbox meis10( .data_in(datain21),.data_out(meis_tmp_out21));
      mul_e_inv_sbox meis11( .data_in(datain22),.data_out(meis_tmp_out22));
      mul_e_inv_sbox meis12( .data_in(datain23),.data_out(meis_tmp_out23)); 
      
      mul_e_inv_sbox meis13( .data_in(datain30),.data_out(meis_tmp_out30));
      mul_e_inv_sbox meis14( .data_in(datain31),.data_out(meis_tmp_out31));
      mul_e_inv_sbox meis15( .data_in(datain32),.data_out(meis_tmp_out32));
      mul_e_inv_sbox meis16( .data_in(datain33),.data_out(meis_tmp_out33)); 
                          
      assign tmp00 = meis_tmp_out00 ^ mbis_tmp_out13 ^ mdis_tmp_out22 ^ m9is_tmp_out31;
      assign tmp10 = m9is_tmp_out00 ^ meis_tmp_out13 ^ mbis_tmp_out22 ^ mdis_tmp_out31;
      assign tmp20 = mdis_tmp_out00 ^ m9is_tmp_out13 ^ meis_tmp_out22 ^ mbis_tmp_out31;
      assign tmp30 = mbis_tmp_out00 ^ mdis_tmp_out13 ^ m9is_tmp_out22 ^ meis_tmp_out31;    
      
      assign tmp01 = meis_tmp_out01 ^ mbis_tmp_out10 ^ mdis_tmp_out23 ^ m9is_tmp_out32;
      assign tmp11 = m9is_tmp_out01 ^ meis_tmp_out10 ^ mbis_tmp_out23 ^ mdis_tmp_out32;
      assign tmp21 = mdis_tmp_out01 ^ m9is_tmp_out10 ^ meis_tmp_out23 ^ mbis_tmp_out32;
      assign tmp31 = mbis_tmp_out01 ^ mdis_tmp_out10 ^ m9is_tmp_out23 ^ meis_tmp_out32;     
      
      assign tmp02 = meis_tmp_out02 ^ mbis_tmp_out11 ^ mdis_tmp_out20 ^ m9is_tmp_out33;
      assign tmp12 = m9is_tmp_out02 ^ meis_tmp_out11 ^ mbis_tmp_out20 ^ mdis_tmp_out33;
      assign tmp22 = mdis_tmp_out02 ^ m9is_tmp_out11 ^ meis_tmp_out20 ^ mbis_tmp_out33;
      assign tmp32 = mbis_tmp_out02 ^ mdis_tmp_out11 ^ m9is_tmp_out20 ^ meis_tmp_out33; 
  
      assign tmp03 = meis_tmp_out03 ^ mbis_tmp_out12 ^ mdis_tmp_out21 ^ m9is_tmp_out30;
      assign tmp13 = m9is_tmp_out03 ^ meis_tmp_out12 ^ mbis_tmp_out21 ^ mdis_tmp_out30;
      assign tmp23 = mdis_tmp_out03 ^ m9is_tmp_out12 ^ meis_tmp_out21 ^ mbis_tmp_out30;
      assign tmp33 = mbis_tmp_out03 ^ mdis_tmp_out12 ^ m9is_tmp_out21 ^ meis_tmp_out30; 
      assign data_out = {tmp00,tmp01,tmp02,tmp03,tmp10,tmp11,tmp12,tmp13,tmp20,tmp21,tmp22,tmp23,tmp30,tmp31,tmp32,tmp33};    
//---Module instantiation---
  mul_9_inv_sbox mul_9_inv_sbox1(
    .data_in(),
    .data_out()
);

  mul_b_inv_sbox mul_b_inv_sbox2(
    .data_in(),
    .data_out()
);

  mul_d_inv_sbox mul_d_inv_sbox3(
    .data_in(),
    .data_out()
);

  mul_e_inv_sbox mul_e_inv_sbox4(
    .data_in(),
    .data_out()
);

endmodule    //ssm_inv
