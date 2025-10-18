module AESDemo4(
input wire clk,
input wire rst_n,
input wire start,
input wire [1:0] op,
input wire [127:0] data_in,
output wire [127:0] data_out,
output wire done,
output wire busy,
input wire [255:0] key_in,
input wire [1:0] key_length
);
  wire key_expand1_busy;
  wire Encrypt2_busy;
  wire Decrypt_busy;
  wire key_expand1_done;
  wire Encrypt2_done;
  wire Decrypt_done;
  wire [127:0] Decrypt_data_out;
  wire [127:0] Encrypt2_data_out;
  wire in_demux5_key_expand_start;
  wire in_demux5_encrypt_start;
  wire in_demux5_decrypt_start;
  wire [127:0] in_demux5_data_in_enc;
  wire [127:0] in_demux5_data_in_dec;
  wire [127:0] key_expand_key_expanded11;
  wire [127:0] key_expand_key_expanded12;
  wire [127:0] key_expand_key_expanded13;
  wire [127:0] key_expand_key_expanded14;
  wire [127:0] key_expand_key_expanded0;
  wire [127:0] key_expand_key_expanded1;
  wire [127:0] key_expand_key_expanded2;
  wire [127:0] key_expand_key_expanded3;
  wire [127:0] key_expand_key_expanded4;
  wire [127:0] key_expand_key_expanded5;
  wire [127:0] key_expand_key_expanded6;
  wire [127:0] key_expand_key_expanded7;
  wire [127:0] key_expand_key_expanded8;
  wire [127:0] key_expand_key_expanded9;
  wire [127:0] key_expand_key_expanded10;

  //----Code starts here: integrated by Robei-----
  //nocode
//---Module instantiation---
  key_expand key_expand(
    .clk(clk),
    .rst_n(rst_n),
    .start(in_demux5_key_expand_start),
    .key(key_in),
    .key_expanded0(key_expand_key_expanded0),
    .key_expanded1(key_expand_key_expanded1),
    .key_expanded2(key_expand_key_expanded2),
    .key_expanded3(key_expand_key_expanded3),
    .key_expanded4(key_expand_key_expanded4),
    .key_expanded5(key_expand_key_expanded5),
    .key_expanded6(key_expand_key_expanded6),
    .key_expanded7(key_expand_key_expanded7),
    .key_expanded8(key_expand_key_expanded8),
    .key_expanded9(key_expand_key_expanded9),
    .key_expanded10(key_expand_key_expanded10),
    .done(key_expand1_done),
    .busy(key_expand1_busy),
    .length(key_length),
    .key_expanded11(key_expand_key_expanded11),
    .key_expanded12(key_expand_key_expanded12),
    .key_expanded13(key_expand_key_expanded13),
    .key_expanded14(key_expand_key_expanded14)
);

  Encrypt Encrypt(
    .expandedkey_in0(key_expand_key_expanded0),
    .data_in(in_demux5_data_in_enc),
    .data_out(Encrypt2_data_out),
    .expandedkey_in1(key_expand_key_expanded1),
    .expandedkey_in2(key_expand_key_expanded2),
    .expandedkey_in3(key_expand_key_expanded3),
    .expandedkey_in4(key_expand_key_expanded4),
    .expandedkey_in5(key_expand_key_expanded5),
    .expandedkey_in6(key_expand_key_expanded6),
    .expandedkey_in7(key_expand_key_expanded7),
    .expandedkey_in8(key_expand_key_expanded8),
    .expandedkey_in9(key_expand_key_expanded9),
    .expandedkey_in10(key_expand_key_expanded10),
    .clk(clk),
    .start(in_demux5_encrypt_start),
    .rst_n(rst_n),
    .done(Encrypt2_done),
    .busy(Encrypt2_busy),
    .expandedkey_in11(key_expand_key_expanded11),
    .expandedkey_in12(key_expand_key_expanded12),
    .expandedkey_in13(key_expand_key_expanded13),
    .expandedkey_in14(key_expand_key_expanded14),
    .key_length(key_length)
);

  Decrypt Decrypt(
    .decrypt_key0(key_expand_key_expanded14),
    .decrypt_key1(key_expand_key_expanded13),
    .decrypt_key2(key_expand_key_expanded12),
    .decrypt_key3(key_expand_key_expanded11),
    .decrypt_key4(key_expand_key_expanded10),
    .decrypt_key5(key_expand_key_expanded9),
    .decrypt_key6(key_expand_key_expanded8),
    .decrypt_key7(key_expand_key_expanded7),
    .decrypt_key8(key_expand_key_expanded6),
    .decrypt_key9(key_expand_key_expanded5),
    .decrypt_key10(key_expand_key_expanded4),
    .data_in(in_demux5_data_in_dec),
    .data_out(Decrypt_data_out),
    .clk(clk),
    .start(in_demux5_decrypt_start),
    .done(Decrypt_done),
    .rst_n(rst_n),
    .busy(Decrypt_busy),
    .decrypt_key11(key_expand_key_expanded3),
    .decrypt_key12(key_expand_key_expanded2),
    .decrypt_key13(key_expand_key_expanded1),
    .decrypt_key14(key_expand_key_expanded0),
    .key_length(key_length)
);

  out_mux out_mux(
    .op(op),
    .key_expand_busy(key_expand1_busy),
    .encrypt_busy(Encrypt2_busy),
    .decrypt_busy(Decrypt_busy),
    .busy(busy),
    .key_expand_done(key_expand1_done),
    .encrypt_done(Encrypt2_done),
    .decrypt_done(Decrypt_done),
    .done(done),
    .enc_out(Encrypt2_data_out),
    .dec_out(Decrypt_data_out),
    .data_out(data_out)
);

  in_demux in_demux(
    .data_in(data_in),
    .op(op),
    .data_in_enc(in_demux5_data_in_enc),
    .data_in_dec(in_demux5_data_in_dec),
    .key_expand_start(in_demux5_key_expand_start),
    .encrypt_start(in_demux5_encrypt_start),
    .decrypt_start(in_demux5_decrypt_start),
    .start(start)
);

endmodule    //AESDemo4
