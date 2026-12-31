// fpga_top.sv - neumann_soc on Digilent Basys 3 (XC7A35T), system clock 50 MHz.
module fpga_top #(
    parameter DBG_CLKS_PER_BIT = 434            // 50 MHz / 115200
) (
    input        clk,                           // 100 MHz oscillator
    input        btnC,                          // reset, active high
    input  [7:0] sw,                            // gpio_i[7:0]
    input  [1:0] sw_boot,                       // gpio_i[31:30], SW15..SW14 (10 = debug boot, 00 = SPI flash boot)
    output [7:0] led,                           // gpio_o[15:8]
    output       led_halted,                    // LD15: core halted by debug
    input        RsRx,                          // debug UART (on-board USB)
    output       RsTx,
    input        uart_rx,                       // application UART (Pmod JA)
    output       uart_tx,
    // Onboard QSPI flash (SPI mode) for autonomous boot
    input        sdc_miso,
    output       sdc_mosi,
    output       sdc_cs_n
);
  logic clk50_q = 1'b0;
  wire  clk50;
  always_ff @(posedge clk) clk50_q <= ~clk50_q;
  BUFG u_bufg (.I(clk50_q), .O(clk50));

  wire [31:0] gpio_o, gpio_oe;
  assign led = gpio_o[15:8] & gpio_oe[15:8];

  wire sdc_sck;

  // Route SoC SDC SPI clock to Basys 3 onboard QSPI flash CCLK
  STARTUPE2 #(
      .PROG_USR("FALSE"),
      .SIM_CCLK_FREQ(0.0)
  ) u_startupe2 (
      .CFGCLK    (),
      .CFGMCLK   (),
      .EOS       (),
      .PREQ      (),
      .CLK       (1'b0),
      .GSR       (1'b0),
      .GTS       (1'b0),
      .KEYCLEARB (1'b0),
      .PACK      (1'b0),
      .USRCCLKO  (sdc_sck),
      .USRCCLKTS (1'b0),
      .USRDONEO  (1'b1),
      .USRDONETS (1'b1)
  );

  neumann_soc #(.CLK_GATING(0), .DBG_CLKS_PER_BIT(DBG_CLKS_PER_BIT)) u_soc (
    .clk_i(clk50), .rst_ni(~btnC), .test_en_i(1'b0), .fetch_enable_i(1'b1),
    .dbg_rx_i(RsRx), .dbg_tx_o(RsTx), .dbg_halted_o(led_halted),
    .uart_rx_i(uart_rx), .uart_tx_o(uart_tx),
    .gpio_i({sw_boot, 22'b0, sw}), .gpio_o(gpio_o), .gpio_oe_o(gpio_oe),
    .spi_miso_i(1'b1), .spi_mosi_o(), .spi_cs_o(), .spi_sck_o(),
    .sdc_miso_i(sdc_miso), .sdc_mosi_o(sdc_mosi), .sdc_cs_o(sdc_cs_n), .sdc_sck_o(sdc_sck));
endmodule