# Asynchronous Gray Code FIFO Design Using Verilog

<p align="center">
  <img src="Images/fifo_architecture.png" alt="Asynchronous Gray Code FIFO Architecture" width="850">
</p>

<h3 align="center">FPGA Implementation Using Xilinx Vivado | ASIC Implementation Using Cadence EDA Tools</h3>

<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog-blue">
  <img src="https://img.shields.io/badge/FPGA-ZedBoard-orange">
  <img src="https://img.shields.io/badge/Tool-Xilinx%20Vivado-red">
  <img src="https://img.shields.io/badge/ASIC-Cadence-green">
  <img src="https://img.shields.io/badge/FIFO-Asynchronous-purple">
</p>

---

## 1. Project Overview

This project presents the design and implementation of a **128-bit Asynchronous Gray Code FIFO (First-In First-Out)** using Verilog Hardware Description Language (HDL).

An asynchronous FIFO is a memory buffer used to transfer data between two independent clock domains operating at different frequencies.

The design uses Gray Code pointer synchronization to handle Clock Domain Crossing (CDC), reducing the risk of metastability-related pointer synchronization errors.

The project focuses on RTL design, functional verification, FPGA implementation using Xilinx Vivado, and ASIC synthesis and physical design using Cadence EDA tools.

The design is also adapted to a 32-bit data width for FPGA implementation on the ZedBoard, considering the available physical I/O resources.

## 2. Project Objectives

- Design an asynchronous FIFO using Verilog HDL.
- Implement independent write and read clock domains.
- Implement binary and Gray Code pointers.
- Synchronize pointer information between clock domains.
- Implement FIFO full and empty detection.
- Verify FIFO functionality using a Verilog testbench.
- Simulate the design using Icarus Verilog and GTKWave.
- Implement the FPGA design using Xilinx Vivado.
- Target the ZedBoard FPGA development platform.
- Perform ASIC synthesis using Cadence Genus.
- Explore physical design using Cadence Innovus.
- Analyze power, area and timing characteristics of FPGA and ASIC implementations.

## 3. Design Specifications

| Parameter | Specification |
|---|---|
| Design | Asynchronous FIFO |
| Original Data Width | 128 bits |
| FPGA Data Width | 32 bits |
| FIFO Depth | 16 words |
| Write Clock | Independent clock |
| Read Clock | Independent clock |
| Pointer Type | Binary and Gray Code |
| Synchronization | Gray Code pointer synchronization |
| Full Detection | Write-side logic |
| Empty Detection | Read-side logic |
| HDL | Verilog |

**Note:** The 128-bit design is the original wider RTL version. The 32-bit version is intended for the ZedBoard FPGA implementation.

## 4. Asynchronous FIFO Architecture

The asynchronous FIFO consists of two independent clock domains:

1. Write Clock Domain
2. Read Clock Domain

The FIFO memory stores the incoming data, while binary and Gray Code pointers maintain the read and write positions.

### 4.1 Architecture Diagram

![Asynchronous FIFO Architecture](Images/fifo_architecture.png)

### 4.2 Main Functional Blocks

**FIFO Memory**
- Stores input data.
- Supports independent write and read operations.
- Maintains First-In First-Out data ordering.
- Has a depth of 16 words.

**Write Pointer**
- Maintains the write address.
- Uses a binary pointer for memory addressing.
- Generates the corresponding Gray Code pointer.
- Updates when write enable is active and FIFO is not full.

**Read Pointer**
- Maintains the read address.
- Uses a binary pointer for memory addressing.
- Generates the corresponding Gray Code pointer.
- Updates when read enable is active and FIFO is not empty.

**Gray Code Conversion**

Binary-to-Gray conversion:

\[
G = B \oplus (B >> 1)
\]

Where:

- \(G\) = Gray Code
- \(B\) = Binary Code
- \(\oplus\) = XOR operation

Gray Code changes only one bit between consecutive pointer values, helping reduce the risk of inconsistent pointer sampling during clock domain crossing.

**Pointer Synchronization**

The Gray Code pointers are synchronized between the independent clock domains using synchronizer registers.

**FIFO Full and Empty Detection**

- FIFO Full: Prevents writing when the FIFO cannot accept additional data.
- FIFO Empty: Prevents reading when no valid data is available.

## 5. Working Principle

The asynchronous FIFO operates using two independent clocks.

1. Write clock controls incoming data and write pointer updates.
2. Read clock controls data retrieval and read pointer updates.
3. When write enable is active and FIFO is not full, input data is stored in FIFO memory.
4. The write binary pointer is converted into Gray Code.
5. The synchronized write pointer is transferred to the read clock domain.
6. Similarly, the read pointer is synchronized into the write clock domain.
7. Full and empty conditions are determined using synchronized pointer information.
8. Data is retrieved in the same order in which it was written.

## 6. RTL Design and Functional Verification

The FIFO design is developed using Verilog HDL and verified through a dedicated testbench.

### RTL Source Files

| File | Description |
|---|---|
| `fifo.v` | Asynchronous FIFO RTL design |
| `fifo_tb.v` | FIFO verification testbench |

### Verification Objectives

- Write operation verification.
- Read operation verification.
- FIFO full condition verification.
- FIFO empty condition verification.
- Data ordering verification.
- Independent write and read clock verification.
- FIFO operation under different clock frequencies.

### Simulation Tools

- Icarus Verilog
- GTKWave

### Simulation Waveform

![FIFO Simulation Results](Simulation/simulation_results.png)

The simulation waveform can be used to observe the write clock, read clock, reset, write enable, read enable, data input, data output, FIFO full and FIFO empty signals.

## 7. FPGA Implementation Using Xilinx Vivado

The asynchronous FIFO is targeted for FPGA implementation using Xilinx Vivado.

### Target Hardware

| Parameter | Details |
|---|---|
| FPGA Board | ZedBoard |
| FPGA Design Tool | Xilinx Vivado |
| HDL | Verilog |
| FPGA Data Width | 32 bits |
| FIFO Depth | 16 words |

### FPGA Implementation Flow

1. RTL design development.
2. RTL simulation and verification.
3. Vivado project creation.
4. Addition of Verilog source files.
5. XDC constraint configuration.
6. RTL synthesis.
7. Design implementation.
8. Bitstream generation.
9. FPGA hardware verification.

### Vivado RTL Schematic

![Vivado RTL Schematic](FPGA_Vivado/vivado_rtl_schematic.png)

### FPGA Implementation Results

![Vivado Implementation Results](FPGA_Vivado/vivado_implementation.png)

### XDC Constraints

The FPGA pin assignments and clock constraints are maintained in the Constraints directory.

[View FPGA Constraints](FPGA_Vivado/Constraints/)

## 8. ASIC Implementation Using Cadence EDA Tools

The asynchronous FIFO RTL design is also targeted for ASIC implementation.

### EDA Tools

| Tool | Purpose |
|---|---|
| Cadence Genus | RTL synthesis |
| Cadence Innovus | Physical design and implementation |

### ASIC Design Flow

1. RTL design preparation.
2. RTL synthesis using Cadence Genus.
3. Technology mapping.
4. Area analysis.
5. Timing analysis.
6. Physical design using Cadence Innovus.
7. Power estimation.
8. Analysis of implementation reports.

### 8.1 Genus Synthesis

Cadence Genus is used to synthesize the RTL design and generate the mapped netlist.

![Cadence Genus Area Report](ASIC_Cadence/power_report1.png)

[View Genus Area Report](ASIC_Cadence/genus_area.rpt)

### 8.2 Innovus Physical Design

Cadence Innovus is used for physical implementation of the synthesized design.

**Floorplan View**

![FIFO Floorplan](ASIC_Cadence/fifo_layout_floorplan.gif)

**Routed Layout View**

![FIFO Routed Layout](ASIC_Cadence/fifo_layout_routed.png)

### 8.3 ASIC Power Analysis

The power report is maintained as part of the ASIC implementation results.

[View ASIC Power Report](ASIC_Cadence/power_report.txt)

## 9. FPGA and ASIC Comparison

One of the main objectives of this project is to understand the differences between FPGA and ASIC implementations of the same FIFO design.

| Parameter | FPGA Implementation | ASIC Implementation |
|---|---|---|
| Platform | ZedBoard | Standard-cell ASIC flow |
| Design Tool | Xilinx Vivado | Cadence Genus |
| Physical Design | FPGA implementation | Cadence Innovus |
| Design Input | Verilog RTL | Verilog RTL |
| Constraints | XDC | Timing and technology constraints |
| Power Analysis | Vivado Power Analysis | Cadence Power Analysis |
| Area Analysis | FPGA resource utilization | Standard-cell area |
| Timing Analysis | Vivado timing reports | Cadence timing reports |

Actual power, area and timing values will be included after validating the corresponding implementation reports.

## 10. Project Repository Structure

```text
Asynchronous_gray_FIFO_Verilog/
│
├── RTL/
│   ├── fifo.v
│   └── README.md
│
├── Testbench/
│   ├── fifo_tb.v
│   └── README.md
│
├── FPGA_Vivado/
│   ├── Constraints/
│   │   ├── design.xdc
│   │   └── README.md
│   ├── vivado_rtl_schematic.png
│   ├── vivado_implementation.png
│   └── README.md
│
├── ASIC_Cadence/
│   ├── fifo_layout_floorplan.gif
│   ├── fifo_layout_routed.png
│   ├── genus_area.rpt
│   ├── netlist.v
│   ├── power_report.txt
│   └── README.md
│
├── Simulation/
│   ├── simulation_results.png
│   └── README.md
│
├── Images/
│   ├── fifo_architecture.png
│   └── README.md
│
├── Documentation/
│   ├── Project_Report.pdf
│   └── README.md
│
└── README.md
```

## 11. Technologies and Tools Used

**Hardware Description Language**
- Verilog HDL

**FPGA Design**
- Xilinx Vivado
- ZedBoard

**Simulation**
- Icarus Verilog
- GTKWave

**ASIC Design**
- Cadence Genus
- Cadence Innovus

**Version Control**
- GitHub

## 12. Project Report and Documentation

The complete project report contains the detailed explanation of the asynchronous FIFO architecture, RTL design, functional verification, FPGA implementation, ASIC synthesis and implementation methodology.

### Project Report

[📄 View Complete Project Report (PDF)](Documentation/Project_Report.pdf)

### Additional Documentation

- RTL design documentation
- FPGA implementation documentation
- ASIC synthesis and physical design documentation
- Simulation and verification results

## 13. Key Features

- 128-bit asynchronous Gray Code FIFO design.
- 16-word FIFO memory depth.
- Independent read and write clock domains.
- Binary and Gray Code pointer implementation.
- Clock domain crossing synchronization.
- FIFO full and empty detection.
- Verilog-based functional verification.
- FPGA implementation using Xilinx Vivado.
- ASIC synthesis using Cadence Gen
