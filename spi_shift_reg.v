`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Shift Register Module

Summary: This verilog file is where it will handle the communicaiton between each module.
Handling the serial data processing. 
It will be in charge of shifiting the tx_data out of the MOSI (Master Out - Slave in)
line one bit at a time on each SCLK falling edge.
It will aslo handle shifting data in from the MISo on each rising edge
*/

module spi_shift_reg(
    // System clock source from 50 Hz by PS side
    input sys_clk,
    // Active Low Synchronous reset
    input sys_rst_n,
    //Single cycle falling edge enabled from spi_clk_div module
    input fall_en,
    //Single cycle rising edge enabled from spi_clk_div module
    input rise_en,
    // tx data is captured into the trasnmit shift register. 
    input load,
    // 16 bit parallel transmit data. Happens when loaded is asserted
    input [15:0] tx_data ,
    // Serial data from SPI peripheral. Sampled to shift reg
    input MISO,
    // asserts for on one clk cycle after 16bit to receive shift register
    input latch_rx,
    // MOSI will only update when it a falling edege and it will hold it until fall_en pulses
    output reg MOSI,
    // updates when latch_rx is asserted. Also holds it value between transfers 
    output reg [15:0] rx_data
    );
    // "Both registers": Inlcude a tx_shift_reg and rx_shift reg
    reg [15:0] tx_shift_reg;
    reg [15:0] rx_shift_reg;
    always @(posedge sys_clk) begin
        if(!sys_rst_n) begin
            tx_shift_reg <= 16'd0;
            rx_shift_reg <= 16'd0;
            rx_data <= 16'd0;
            //1 bit MOSI
            MOSI <= 1'b0;
        end else begin
            if(load)
               tx_shift_reg<= tx_data;
            else if(fall_en) begin
                // MOSI loade with MSB of tx shift register
                MOSI   <= tx_shift_reg[15];
                // tx shift regsiters will shift left by one bit
                tx_shift_reg <= tx_shift_reg << 1;
            end else if (rise_en) begin
                // rx shift is shifts left by one bit and MISO line is capture for its LSB
                rx_shift_reg <= (rx_shift_reg <<1)|MISO;
            end 
            if (latch_rx)
                rx_data <= rx_shift_reg;
            end
         end
endmodule
