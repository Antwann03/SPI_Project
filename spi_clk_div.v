`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Master Project 1

Design Name: SPI Cloock Divider

Summary: This project is where we will generate two single cycle signals.
*/

module spi_clk_div(
    // System  clock sourced from the 50 MHz clock provided by the PS.
    input sys_clk,
    // Active-low synchronous reset. All internal counters and outputs are cleared to zero on reset.
    input sys_rst_n,
    // Clock Divider Enable
    input en,
    // 8 bit clock divider value
    input [7:0] clk_div,
    // Falling Edge Event
    output reg fall_en,
    // Rising Edge Event
    output reg rise_en
    );
    
    reg [7:0] count;
    reg phasebit;
    //positive-edge triggered
    always @(posedge sys_clk) begin
        // reset asserted (active low =0)
        if(!sys_rst_n) begin
            //counter cleared
            count <= 8'd0;
            //phase cleared
            phasebit <= 1'b0;
            //fall_en cleared
            fall_en <= 1'b0;
            //rise_en cleared
            rise_en <= 1'b0;
        end else if(!en) begin
            //counter cleared next rising edge
            count <= 8'd0;
            //phase cleared next rising edge
            phasebit <= 1'b0;
            // fall_en suppressed
            fall_en <= 1'b0;
            //rise_en suppressed
            rise_en <= 1'b0;
        end else begin
            // counts 0 to clk_div inclsucide, wraps to 0 
            // cont >= clk_div is for reset to 0, otherwise increment by 1
            count <= (count >= clk_div) ? 8'd0: count +1;
            //toggles phasebit on every wrap
            if(count >= clk_div) phasebit <= ~phasebit;
            // 1 cycle pulse when counter wraps and phased = 0 (falling edege)
            fall_en <= (count >= clk_div) & ~phasebit;
            // 1 cycle pulse when counter wraps and phased = 1 (rising edege)
            rise_en <= (count >= clk_div) & phasebit;
        end
    end
endmodule
