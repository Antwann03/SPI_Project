`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Master Project 1

Design Name: SPI CS CTRL Testbench

Summary: Verifies the sp_cs_ctrl module by testing reset behavior, cs_n assertion on assert_cs,
pulse and cs_n deassertion on deassert
*/

module spi_cs_ctrl_TB();
    reg sys_clk;
    reg sys_rst_n;
    reg assert_cs;
    reg deassert_cs;
    wire cs_n;
    
spi_cs_ctrl UUT (
    .sys_clk(sys_clk), .sys_rst_n(sys_rst_n), .cs_n(cs_n),
    .assert_cs(assert_cs), .deassert_cs(deassert_cs)  
    );  
    initial sys_clk=0;
    always #10 sys_clk = ~sys_clk;
    
    initial begin
        //Test 1
        sys_rst_n=0;
        assert_cs =0;
        deassert_cs= 0;
        #100;
        sys_rst_n= 1;
        #20;
        //Test 2; pulse assert_cs
        assert_cs =1;
        #20;
        assert_cs =0;
        #60;
        //Test 3: pulse deassert_cs
        deassert_cs=1;
        #20;
        deassert_cs=0;
        #40;
        $finish;
    end   
endmodule