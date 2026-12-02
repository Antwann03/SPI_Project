`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Master Project 1

Design Name: SPI Cloock Divider Testbench

Summary: This project is where we will generate two single cycle signals.
*/

module spi_clk_div_TB();
    reg sys_clk;
    reg sys_rst_n;
    reg en;
    reg [7:0] clk_div;
    wire fall_en;
    wire rise_en;
    
spi_clk_div UUT (
    .sys_clk(sys_clk), .sys_rst_n(sys_rst_n), .en(en), 
    .clk_div(clk_div), .fall_en(fall_en), .rise_en(rise_en)
);
    initial sys_clk=0;
    always #10 sys_clk = ~sys_clk;
    initial begin
    // We are asserting the sys_rst_n = 0 for 5 clock cycles
    // also rise and fall must be 0 during and after reset
    sys_rst_n = 0;
    en=0;
    clk_div = 8'd2;
    // 5 cycles
    #100;
    
    //release rest, en still 0
    // the fall and rise must still be 0
    sys_rst_n = 1;
    #40;
    
    //clk_div = 2, see if they alternate
    en =1;
    #200;
    //deassert en, all pulses supprsesed, counter held at zero.
    en =0;
    #60;
    //Repeating test 2
    clk_div = 8'd0;
    en = 1;
    #100;
    
    en =0;
    #40;
    $finish;
end
endmodule
