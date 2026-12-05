# Asynchronous FIFO Design Using Verilog

## Project Overview
This project implements an Asynchronous FIFO (First In First Out) using Verilog HDL.

## Specifications
- FIFO type: Asynchronous FIFO
- Data width: 128 bits (or 32 bits for the FPGA implementation)
- FIFO depth: 16 words
- Pointer synchronization: Gray code
- Independent read and write clocks

## Design Modules
- FIFO RTL design
- Read pointer
- Write pointer
- Gray code synchronization
- Full and empty detection

## Verification
The design is verified using a Verilog testbench with independent read and write clocks.

## Tools Used
- Verilog HDL
- Xilinx Vivado
- Icarus Verilog
- GTKWave
- Cadence tools

