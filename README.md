# Overview
This project implements a custom SPI Master controller in Verilog. Part 1 covers the RTL design and behavioral simulation of all five modules, verifying correct SPI communication before hardware integration.
# Design Summary
The SPI Master is built from five Verilog modules. `spi_master` is the top-level integration module. The four supporting submodules are:
 
- spi_clk_div: generates fall_en and `rise_en` strobes from a configurable clock divider to drive SCLK timing
- spi_cs_ctrl: controls the chip select line (cs_n), asserting and deasserting it around each transfer
- spi_shift_reg handles serial-to-parallel (MISO) and parallel-to-serial (MOSI) shifting, and latches the received word into rx_data
- spi_fsm sequences the transfer states (IDLE → TRANSFER → DONE), manages bit counting, and issues control signals to the other submodules

# Verification and Results
Each submodule was verified individually with its own testbench before integration. The top-level spi_master_TB testbench then verified the full integrated design. MISO was driven with the 16-bit test frame 0x1940 during simulation. Once a 16-bit transfer was completed, rx_data correctly captured 0x1940, confirming proper MISO sampling and latching behavior.
### Clock Divider (spi_clk_div)
![clk_div](SPI_Clk_Div_Simu_TB.png)
 
### Shift Register (spi_shift_reg)
![shift_reg](SPI_Shift_Reg_Simu_TB.png)
 
### Chip Select Control (spi_cs_ctrl)
![cs_ctrl](SPI_Cs_Ctrl_Simu_TB.png)
 
### FSM (spi_fsm)
![fsm](FSM_Simu_TB.png)
 
### Top-Level Integration (spi_master)
![master](SPI_Master_Simu_TB.png)

# Known Issues or Limitations
One issue encountered was rx_data not updating during simulation. This was resolved by two fixes which was adjusting the spi_shift_reg module to handle latch_rx as a separate if statement (instead of else if), and running run all in the Vivado Tcl console to ensure the simulation ran past the default 1000ns limit.
# References
ece520L_fall26_design_project_part1_spi_master.pdf
