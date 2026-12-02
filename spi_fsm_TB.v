`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Master Project 1

Design Name: SPI Finite State Machine Testbench

Summary: Coordinates all other submodules such as spi_cs_ctrl, 
spi_shift_reg, and spi_clk_div through a complete SPI transfer.
*/ 

module spi_fsm_TB();
    
    reg sys_clk;
    reg sys_rst_n;
    reg spi_en;
    reg start;
    reg fall_en;
    reg rise_en;
    wire sclk;
    wire clk_div_en;
    wire load;
    wire latch_rx;
    wire assert_cs;
    wire deassert_cs;
    wire busy;
    wire done;
    
    integer i;
    
    spi_fsm UUT (
    .sys_clk(sys_clk), .sys_rst_n(sys_rst_n), .spi_en(spi_en),
    .start(start), .fall_en(fall_en), .rise_en(rise_en), .sclk(sclk),
    .clk_div_en(clk_div_en), .load(load), .latch_rx(latch_rx),
    .assert_cs(assert_cs), .deassert_cs(deassert_cs), .busy(busy),
    .done(done)
    );
    initial sys_clk=0;
    always #10 sys_clk = ~sys_clk;
    
    initial begin
    //Test 1: Asserting reset for 5 clock cyles start
    sys_rst_n =0;
    spi_en =0;
    start=0;
    fall_en =0;
    rise_en =0;
    #100; // ends here
    sys_rst_n =1;
    #20; 
    // verify sclk, busy,and done: 1 0 0

    // Test 2: TRANSFER STATE
    spi_en =1;
    start = 1;
    #20;
    start = 0;
    //AFter 16 rise_en pulses and fall_en
    for(i =0; i <16; i=i+1) begin
        fall_en =1;
        #20;
        fall_en =0;
        
        rise_en =1;
        #20;
        rise_en =0;
    end
    #20;
    
    // Test4:
    sys_rst_n =1;
    start = 1;
    #20;
    start =0;
    for(i =0; i <8; i=i+1) begin
        fall_en =1;
        #20;
        fall_en =0;
        
        rise_en =1;
        #20;
        rise_en =0;
    end
    
    start =1;
    #20;
    start=0;
    for(i =0; i <8; i=i+1) begin
        fall_en =1;
        #20;
        fall_en =0;
        
        rise_en =1;
        #20;
        rise_en =0;
    end
    #60;
    $finish;
    end
endmodule