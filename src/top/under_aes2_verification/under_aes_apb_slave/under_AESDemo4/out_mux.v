module out_mux(
input wire [1:0] op,
input wire key_expand_busy,
input wire encrypt_busy,
input wire decrypt_busy,
output wire busy,
input wire key_expand_done,
input wire encrypt_done,
input wire decrypt_done,
output wire done,
input wire [127:0] enc_out,
input wire [127:0] dec_out,
output wire [127:0] data_out
);

  //----Code starts here: integrated by Robei-----
  // ===== 忙 =====
  assign busy =        (op == 2'b10) ? encrypt_busy :
                       (op == 2'b11) ? decrypt_busy :
                       (op == 2'b01) ? key_expand_busy :
                       				1'b0;
                      
  // ===== 完成 =====
  assign done =        (op == 2'b10) ? encrypt_done :
                       (op == 2'b11) ? decrypt_done :
                       (op == 2'b01) ? key_expand_done :
                       				1'b0;
  
  // ===== 数据 =====       
  assign data_out =    (op == 2'b10) ? enc_out :
                       (op == 2'b11) ? dec_out :
                       (op == 2'b01) ? 128'heeeeeeeeffffffffeeeeeeeeffffffff :
                       				128'haaaaaaaabbbbbbbbaaaaaaaabbbbbbbb;
endmodule    //out_mux
