# Asynchronous Gray Code FIFO Design Using Verilog

<p align="center">
  <h2 align="center">Asynchronous FIFO Design and Verification</h2>
  <p align="center">FPGA Implementation using Xilinx Vivado and ASIC Implementation using Cadence EDA Tools</p>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog-blue">
  <img src="https://img.shields.io/badge/FPGA-ZedBoard-orange">
  <img src="https://img.shields.io/badge/ASIC-Cadence-green">
  <img src="https://img.shields.io/badge/Design-Asynchronous%20FIFO-purple">
</p>

---

## 1. Project Overview

This project focuses on the design and verification of a **128-bit Asynchronous Gray Code FIFO (First-In First-Out)** using Verilog HDL.

An asynchronous FIFO is used to transfer data between two independent clock domains operating at different frequencies.

The design uses binary and Gray Code pointers for memory addressing and pointer synchronization. Gray Code synchronization helps reduce the risk of clock domain crossing errors.

The project explores RTL design, functional verification, FPGA implementation using Xilinx Vivado, and ASIC synthesis and physical design using Cadence EDA tools.

A 32-bit version is also used for FPGA implementation targeting the ZedBoard, considering its available physical I/O resources.

## 2. Project Objectives

- Design an asynchronous FIFO using Verilog HDL.
- Implement independent read and write clock domains.
- Implement binary and Gray Code pointers.
- Implement pointer synchronization between clock domains.
- Design FIFO full and empty detection logic.
- Verify functionality using a Verilog testbench.
- Perform FPGA implementation using Xilinx Vivado.
- Perform ASIC synthesis using Cadence Genus.
- Explore physical design using Cadence Innovus.
- Analyze implementation reports and power consumption.

## 3. Design Specifications

| Parameter | Specification |
|---|---|
| FIFO Type | Asynchronous FIFO |
| Original Data Width | 128 bits |
| FPGA Data Width | 32 bits |
| FIFO Depth | 16 words |
| Write Clock | Independent clock |
| Read Clock | Independent clock |
| Pointer Type | Binary and Gray Code |
| Synchronization | Gray Code pointer synchronization |
| HDL | Verilog |

## 4. FIFO Architecture and Working Principle

The asynchronous FIFO consists of two independent clock domains:

1. Write Clock Domain
2. Read Clock Domain

The FIFO uses memory storage, binary pointers, Gray Code conversion and synchronizer registers.

### Main Functional Blocks

- **FIFO Memory:** Stores incoming data.
- **Write Pointer:** Maintains the memory write address.
- **Read Pointer:** Maintains the memory read address.
- **Binary-to-Gray Conversion:** Converts binary pointers into Gray Code.
- **Synchronizers:** Transfer Gray Code pointer information between clock domains.
- **Full Detection:** Prevents writing when the FIFO is full.
- **Empty Detection:** Prevents reading when the FIFO is empty.

### Binary to Gray Code Conversion

\[
G = B \oplus (B >> 1)
\]

Where:

- G = Gray Code
- B = Binary Code
- XOR = Exclusive OR operation

## 5. RTL Design and Functional Verification

The RTL design is developed using Verilog HDL and verified using a separate testbench.

| File | Description |
|---|---|
| `fifo.v` | Asynchronous FIFO RTL design |
| `fifo_tb.v` | FIFO verification testbench |

### Verification Objectives

- Write operation verification.
- Read operation verification.
- FIFO full detection.
- FIFO empty detection.
- Data ordering verification.
- Independent read and write clock verification.

### Simulation Results

The following image shows the simulation results uploaded in the ASIC_Cadence folder.

![FIFO Simulation Results](ASIC_Cadence/simulation_results.png)

## 6. FPGA Implementation – Xilinx Vivado

The asynchronous FIFO design is targeted for FPGA implementation using Xilinx Vivado.

### Target Hardware

| Parameter | Details |
|---|---|
| FPGA Board | ZedBoard |
| Design Tool | Xilinx Vivado |
| HDL | Verilog |
| FPGA Data Width | 32 bits |
| FIFO Depth | 16 words |

### FPGA Implementation Results

![Vivado FPGA Results](FPGA_Vivado/results.jpeg)

### FPGA RTL Schematic

The Vivado schematic is available in PDF format.

[**View FPGA RTL Schematic (PDF)**](FPGA_Vivado/schematic.pdf)

### FPGA Block Diagram

[**View FPGA Block Diagram (PDF)**](FPGA_Vivado/block_diagram_using_vio%26ila.pdf)

### FPGA Constraints

The XDC constraints file is maintained in the FPGA_Vivado/Constraints directory.

[**View FPGA Constraints Folder**](FPGA_Vivado/Constraints/)

## 7. ASIC Implementation – Cadence EDA Tools

The asynchronous FIFO RTL design is also explored through an ASIC design flow.

### Tools Used

| Tool | Purpose |
|---|---|
| Cadence Genus | RTL Synthesis |
| Cadence Innovus | Physical Design |

### ASIC Synthesis – Area Analysis

The following report contains the synthesis area information.

[**View Genus Area Report**](ASIC_Cadence/genus_area.rpt)

### ASIC Power Analysis

![ASIC Power Report 1](ASIC_Cadence/power_report1.png)

![ASIC Power Report 2](ASIC_Cadence/power_report2.png)

[**View Power Report (Text)**](ASIC_Cadence/power_report.txt)

### ASIC Physical Design – Floorplan

The floorplan view of the FIFO implementation is shown below.

![FIFO Floorplan](ASIC_Cadence/fifo_layout_floorplan.gif)

### ASIC Physical Design – Routed Layout

The routed layout represents the physical implementation result.

![FIFO Routed Layout](ASIC_Cadence/fifo_layout_routed.png)

## 8. FPGA and ASIC Comparison

The project explores the differences between FPGA and ASIC implementation.

| Parameter | FPGA | ASIC |
|---|---|---|
| Platform | ZedBoard | Standard-cell ASIC |
| Design Tool | Vivado | Cadence Genus |
| Physical Implementation | FPGA implementation | Cadence Innovus |
| Input | Verilog RTL | Verilog RTL |
| Power Analysis | Vivado Power Analysis | Cadence Power Analysis |
| Area Analysis | FPGA resource utilization | Standard-cell area |
| Timing Analysis | Vivado timing reports | Cadence timing reports |

Actual power, area and timing values should be added from the corresponding validated reports.

## 9. Project Repository Structure

```text
Asynchronous_gray_FIFO_Verilog/
│
├── ASIC_Cadence/
│   ├── fifo_layout_floorplan.gif
│   ├── fifo_layout_routed.png
│   ├── genus_area.rpt
│   ├── netlist.v
│   ├── power_report.txt
│   ├── power_report1.png
│   ├── power_report2.png
│   ├── simulation_results.png
│   └── README.md
│
├── Documentation/
│   ├── Project Report
│   └── README.md
│
├── FPGA_Vivado/
│   ├── Constraints/
│   ├── results.jpeg
│   ├── schematic.pdf
│   ├── block_diagram_using_vio&ila.pdf
│   └── README.md
│
├── RTL/
│   ├── fifo.v
│   └── README.md
│
├── Testbench/
│   ├── fifo_tb.v
│   └── README.md
│
└── README.md
```

## 10. Technologies and Tools Used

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

## 11. Project Report and Documentation

The project documentation contains the design methodology, FIFO architecture, RTL implementation, simulation, FPGA implementation and ASIC design-flow information.

[**Open Project Documentation Folder**](Documentation/)

## 12. Conclusion

This project demonstrates the design and verification of an asynchronous FIFO using Verilog HDL and Gray Code pointer synchronization.

The design explores two implementation platforms: FPGA using Xilinx Vivado and ASIC using Cadence EDA tools.

It provides practical understanding of asynchronous FIFO architecture, clock domain crossing, RTL verification, FPGA implementation, ASIC synthesis, physical design and power analysis.

## 13. Author

**Vishal Goram**

GitHub Profile: [GoramVishal](https://github.com/GoramVishal)

Project Repository: [Asynchronous Gray FIFO Verilog](https://github.com/GoramVishal/Asynchronous_gray_FIFO_Verilog)

---

<p align="center">
  <b>As
