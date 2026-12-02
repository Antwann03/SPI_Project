`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Master Register Module

Summary: This testbench verifies the spi_master top-level
 module, which interconnects the four SPI submodules:
  spi_clk_div, spi_shift_reg, spi_cs_ctrl, and spi_fsm.
  It validates a complete SPI transfer by checking reset
   behavior, chip select assertion, MOSI output, MISO capture,
   and the done pulse

*/


module spi_master(
    input sys_clk,
    input sys_rst_n,
    input spi_en,
    input [7:0] clk_div,
    input start,
    input [15:0] tx_data,
    input MISO,
    output cs_n,
    output sclk,
    output MOSI,
    output [15:0] rx_data,
    output busy,
    output done
    );
   //Driven by spi_clk_div 
   wire fall_en;
   wire rise_en;
   //Drive by spi_fsm
   wire clk_div_en;
   wire load;
   wire latch_rx;
   wire assert_cs;
   wire deassert_cs;
spi_clk_div     SPI_clk_div_inst(
    .sys_clk(sys_clk), .sys_rst_n(sys_rst_n), .en(clk_div_en), 
    .clk_div(clk_div),
     //Outputs
    .fall_en(fall_en), .rise_en(rise_en)
    );
spi_cs_ctrl     SPI_cs_ctrl_inst(
    .sys_clk(sys_clk), .sys_rst_n(sys_rst_n),
    .assert_cs(assert_cs), .deassert_cs(deassert_cs),
    //Outputs
    .cs_n(cs_n)
    );
spi_shift_reg   SPI_shift_reg_inst(
     .sys_clk(sys_clk), .sys_rst_n(sys_rst_n),
     .fall_en(fall_en), .rise_en(rise_en), .load(load),
     .tx_data(tx_data), .MISO(MISO), .latch_rx(latch_rx),
     //Outputs
     .MOSI(MOSI), .rx_data(rx_data)
     );
spi_fsm         SPI_fsm_inst(
    .sys_clk(sys_clk), .sys_rst_n(sys_rst_n), .spi_en(spi_en),
    .start(start), .fall_en(fall_en), .rise_en(rise_en),
    //Outputs
    .sclk(sclk), .clk_div_en(clk_div_en), .load(load),
    .latch_rx(latch_rx), .assert_cs(assert_cs), .deassert_cs(deassert_cs),
    .busy(busy), .done(done)
    );

endmodule
