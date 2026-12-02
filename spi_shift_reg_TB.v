`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Master Project 1

Design Name: SPI Shifter Register Testbench

Summary: This project is where we will have the interaction of shifting registers tx and rx.
*/


module spi_shift_reg_TB();
    // System clock source from 50 Hz by PS side
    reg sys_clk;
    // Active Low Synchronous reset
    reg sys_rst_n;
    //Single cycle falling edge enabled from spi_clk_div module
    reg fall_en;
    //Single cycle rising edge enabled from spi_clk_div module
    reg rise_en;
    // tx data is captured into the trasnmit shift register. 
    reg load;
    // 16 bit parallel transmit data. Happens when loaded is asserted
    reg [15:0] tx_data;
    // Serial data from SPI peripheral. Sampled to shift reg
    reg MISO;
    // asserts for on one clk cycle after 16bit to receive shift register
    reg latch_rx;
    // MOSI will only update when it a falling edege and it will hold it until fall_en pulses
    wire MOSI;
    // updates when latch_rx is asserted. Also holds it value between transfers 
    wire [15:0] rx_data;
    
    integer i;
    
    spi_shift_reg UUT
    (
    .sys_clk(sys_clk), .sys_rst_n(sys_rst_n), .fall_en(fall_en), .rise_en(rise_en),
    .load(load), .tx_data(tx_data), .MISO(MISO), .latch_rx(latch_rx),
    .MOSI(MOSI), .rx_data(rx_data)
    );
    
    initial sys_clk =0;
    always #10 sys_clk = ~sys_clk;
    initial begin
        sys_rst_n =0;
        fall_en =0;
        rise_en =0;
        load =0;
        tx_data =0;
        MISO =0;
        latch_rx=0;
        #100;
        
        sys_rst_n =1;
        #20;
        //Test 2;
        tx_data = 16'hA5C3;
        load =1;
        #20;
        
        load=0;
        for (i =0;i<16;i=i+1) begin
            if (i <8)
                MISO =1;
            else
                MISO =0;
                 
                fall_en =1;
                #20;
                
                fall_en=0;
                rise_en=1;
                #20;
                
                rise_en=0;
            end
        latch_rx=1;
        #20;
        latch_rx=0;
        #20;
        $finish;    
    end
endmodule