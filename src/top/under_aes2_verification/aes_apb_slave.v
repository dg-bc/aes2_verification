module aes_apb_slave(
input wire PCLK,
input wire PRESETn,
input wire PENABLE,
input wire PSEL,
input wire PWRITE,
input wire [31:0] PADDR,
output wire PREADY,
output wire PSLVERR,
input wire [31:0] PWDATA,
output wire [31:0] PRDATA
);
  wire aes_controller_aes_start;
  wire [1:0] aes_controller_aes_op;
  wire AESDemo4_busy;
  wire AESDemo4_done;
  wire [127:0] aes_controller_aes_data_in;
  wire [127:0] AESDemo4_data_out;
  wire [1:0] aes_controller_aes_key_length;
  wire [255:0] aes_controller_aes_key_in;
  wire psel_gated_clk3_clk_gated;

  //----Code starts here: integrated by Robei-----
  //no_code
//---Module instantiation---
  AESDemo4 AESDemo4(
    .clk(PCLK),
    .rst_n(PRESETn),
    .start(aes_controller_aes_start),
    .op(aes_controller_aes_op),
    .data_in(aes_controller_aes_data_in),
    .data_out(AESDemo4_data_out),
    .done(AESDemo4_done),
    .busy(AESDemo4_busy),
    .key_in(aes_controller_aes_key_in),
    .key_length(aes_controller_aes_key_length)
);

  aes_controller aes_controller(
    .aes_start(aes_controller_aes_start),
    .aes_op(aes_controller_aes_op),
    .aes_busy(AESDemo4_busy),
    .aes_done(AESDemo4_done),
    .aes_data_in(aes_controller_aes_data_in),
    .aes_data_out(AESDemo4_data_out),
    .PCLK(PCLK),
    .PRESETn(PRESETn),
    .PENABLE(PENABLE),
    .PSEL(PSEL),
    .PWRITE(PWRITE),
    .PREADY(PREADY),
    .PSLVERR(PSLVERR),
    .PADDR(PADDR),
    .PWDATA(PWDATA),
    .PRDATA(PRDATA),
    .aes_key_in(aes_controller_aes_key_in),
    .aes_key_length(aes_controller_aes_key_length)
);

endmodule    //aes_apb_slave
