module aes_verification(
input wire sys_clk,
input wire sys_rst_n,
input wire uart_rxd,
output wire uart_txd
);
  wire uart_apb_master1_PSEL;
  wire uart_apb_master1_PENABLE;
  wire uart_apb_master1_PWRITE;
  wire aes_apb_slave_PREADY;
  wire aes_apb_slave_PSLVERR;
  wire [31:0] uart_apb_master1_PADDR;
  wire [31:0] uart_apb_master1_PWDATA;
  wire [31:0] aes_apb_slave_PRDATA;

  //----Code starts here: integrated by Robei-----
  
//---Module instantiation---
  uart_apb_master uart_apb_master1(
    .PCLK(sys_clk),
    .PRESETn(sys_rst_n),
    .o_uart_tx(uart_txd),
    .i_uart_rx(uart_rxd),
    .PSEL(uart_apb_master1_PSEL),
    .PENABLE(uart_apb_master1_PENABLE),
    .PWRITE(uart_apb_master1_PWRITE),
    .PREADY(aes_apb_slave_PREADY),
    .PSLVERR(aes_apb_slave_PSLVERR),
    .PADDR(uart_apb_master1_PADDR),
    .PWDATA(uart_apb_master1_PWDATA),
    .PRDATA(aes_apb_slave_PRDATA)
);

  aes_apb_slave aes_apb_slave(
    .PCLK(sys_clk),
    .PRESETn(sys_rst_n),
    .PENABLE(uart_apb_master1_PENABLE),
    .PSEL(uart_apb_master1_PSEL),
    .PWRITE(uart_apb_master1_PWRITE),
    .PADDR(uart_apb_master1_PADDR),
    .PREADY(aes_apb_slave_PREADY),
    .PSLVERR(aes_apb_slave_PSLVERR),
    .PWDATA(uart_apb_master1_PWDATA),
    .PRDATA(aes_apb_slave_PRDATA)
);

endmodule    //aes_verification
