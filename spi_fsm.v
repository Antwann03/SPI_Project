`timescale 1ns / 1ps
/*
Name: Antonio Anzora Jr

Project Name: SPI Master Project 1

Design Name: SPI Finite State Machine

Summary: Coordinates all other submodules such as spi_cs_ctrl, 
spi_shift_reg, and spi_clk_div through a complete SPI transfer.
*/ 

module spi_fsm(
    input sys_clk,
    input sys_rst_n,
    input spi_en,
    input start,
    input fall_en,
    input rise_en,
    output reg sclk,
    output reg clk_div_en,
    output reg load,
    output reg latch_rx,
    output reg assert_cs,
    output reg deassert_cs,
    output reg busy,
    output reg done
    );
 
 // FSM State Encoding Naming Constants
 // IDLE = 0: Waiting for Start
 localparam IDLE = 2'd0;
 // TRANSFER = 1; Active SPI transfer, 16 bits
 localparam TRANSFER = 2'd1;
 // DONE = Transfer Complete, releasing chip select.
 localparam DONE = 2'd2;
// This will be calling IDLE, TRANSFER, or DONE    
 reg [1:0] state;
 // bit_count: Counts rise_en pulses(meannign a total of 16 for a 16-bit transfer)
 reg [4:0] bit_count;
    always @(posedge sys_clk) begin
        if(!sys_rst_n) begin
            state <= IDLE;
            bit_count <=5'd0;
            // IDLE high since Mode 3 is being used.
            sclk <= 1'b1;
            busy <= 1'b0;
            clk_div_en <=1'b0;
            load <=1'b0;
            assert_cs <= 1'b0;
            deassert_cs <= 1'b0;
            latch_rx <= 1'b0;
            done <=1'b0;
        end else begin
        //  This will clear the single cycle pulses every cycle by default.
            load <=1'b0;
            assert_cs <= 1'b0;
            deassert_cs <= 1'b0;
            latch_rx <= 1'b0;
            done <=1'b0;
            
        case(state)
            IDLE: begin
                sclk <= 1'b1;
                busy <= 1'b0;
                clk_div_en <= 1'b0;
                bit_count<=5'd0;
                
                if(start && spi_en) begin
                    state <= TRANSFER;
                    busy <= 1'b1;
                    clk_div_en<=1'b1;
                    // HIGH
                    load<=1'b1;
                    assert_cs <=1'b1;
                end
            end
            
            TRANSFER: begin
                busy <=1'b1;
                clk_div_en <=1'b1;
                // 
                if (fall_en)
                    sclk <= 1'b0;
                else if (rise_en) begin
                    sclk <=1'b1;
                    bit_count <= bit_count +1;
                end
                // After the 16 bit
                if (bit_count ==5'd16) begin
                    latch_rx <=1'b1;
                    clk_div_en <=1'b0;
                    busy <= 1'b0;
                    state <= DONE;
                end
            end
            
            DONE: begin
                sclk <= 1'b1;
                busy <= 1'b0;
                clk_div_en <=1'b0;
                done <= 1'b1;
                deassert_cs <= 1'b1;
                bit_count <=5'd0;
                state <=IDLE;
            end
        endcase     
    end
 end
endmodule
