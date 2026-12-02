`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Master Register Module Testbench

Summary:  his testbench verifies the spi_master top-level
 module by simulating a complete SPI transfer.
 It checks reset behavior, the assertion of chip select,
 the start signal initiating a transfer, MOSI shifting out
 tx_data, MISO data being captured into rx_data, and the
 done pulse signaling transfer completion.
*/

module spi_master_TB();
    reg sys_clk;
    reg sys_rst_n;
    reg spi_en;
    reg [7:0] clk_div;
    reg start;
    reg [15:0] tx_data;
    reg MISO;
    wire cs_n;
    wire sclk;
    wire MOSI;
    wire [15:0] rx_data;
    wire busy;
    wire done;
    
    integer i;
    reg[15:0] miso_frame;

spi_master UUT(
    .sys_clk(sys_clk), .sys_rst_n(sys_rst_n), .spi_en(spi_en), 
    .clk_div(clk_div), .start(start), .tx_data(tx_data), .MISO(MISO),
    .cs_n(cs_n), .sclk(sclk), .MOSI(MOSI), .rx_data(rx_data),
    .busy(busy), .done(done)
    );    
    
    initial sys_clk=0;
    always #10 sys_clk = ~sys_clk;
    
    initial begin
        miso_frame = 16'h1940;
        @(negedge cs_n);
        for (i =15; i>=0;i=i-1) begin //MSB FIRST thats why i =15
           @(negedge sclk);
           #1;
           MISO = miso_frame[i];
       end
    end  
    
    initial begin
    //reset for the 5 clock cycles
    sys_rst_n =0;
    spi_en = 0;
    start=0;
    clk_div =8'd2;
    tx_data =0;
    MISO =0;
    #100;
    sys_rst_n= 1; // Must have cs_n and sclk =1 and busy, mosi = 0 after release.
    #20;
    
    //Test 2: 
    spi_en =1;
    tx_data = 16'hA5C3;
start = 1; #20; start = 0;
#500;  $display("t=%0t busy=%b done=%b rx_data=%h", $time, busy, done, rx_data);
#500;  $display("t=%0t busy=%b done=%b rx_data=%h", $time, busy, done, rx_data);
#500;  $display("t=%0t busy=%b done=%b rx_data=%h", $time, busy, done, rx_data);
#500;  $display("t=%0t busy=%b done=%b rx_data=%h", $time, busy, done, rx_data);
#500;  $display("t=%0t busy=%b done=%b rx_data=%h", $time, busy, done, rx_data);
#2500;
    
    //Test 4: 
    start =1;
    #20;
    start =0;
    #20;
    start =1;
    #20;
    start =0;
    #2500;
    
    //Test 5:
    start = 1;
    #20;
    start =0;
    #2500
    start =1;
    #20;
    start =0;
    #2500
    //Test 6:
    spi_en =0;
    start=1;
    #20;
    start =0;
    #200;
    $finish;;
    end
endmodule