`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Master Project 1

Design Name: SPI CS Control

Summary: Manages the active low-chip select signal for SPI mode 3. It drives
cs_n low when assert_cs is pulsed and high when deassert_cs is pulses,
synchronized to the system clock.
*/
module spi_cs_ctrl(
    input sys_clk,
    input sys_rst_n,
    input assert_cs,
    input deassert_cs,
    output reg cs_n
    );
    
    always @(posedge sys_clk) begin
        if(!sys_rst_n) 
            cs_n <=1'b1;   
        else begin
            if(assert_cs)
                cs_n<= 1'b0;
            else if (deassert_cs)
                cs_n <=1'b1;
            end
        end             
endmodule
