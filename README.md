# Asynchronous Gray Code FIFO Design Using Verilog HDL

## 1. Project Overview

This project implements a **128-bit Asynchronous FIFO (First-In First-Out) using Gray Code pointers** in Verilog HDL.

An asynchronous FIFO is a memory buffer used to transfer data between two independent clock domains. It allows data to be written using one clock and read using another clock, even when the two clocks operate at different frequencies.

The design uses Gray Code pointers and synchronizer circuits to safely transfer pointer information between the write and read clock domains.

The project explores both FPGA and ASIC implementation approaches:

- **FPGA Implementation:** Xilinx Vivado using the ZedBoard.
- **ASIC Implementation:** Cadence Genus synthesis and Innovus physical design.
- **Functional Verification:** Icarus Verilog and GTKWave.

The original design uses a 128-bit data width. A 32-bit version is also used for the ZedBoard implementation to accommodate the available physical I/O resources.

## 2. Project Objectives

- Design a 128-bit asynchronous FIFO using Verilog HDL.
- Implement independent write and read clock domains.
- Use Gray Code pointers for safe clock-domain crossing.
- Design full and empty detection logic.
- Verify FIFO functionality using a Verilog testbench.
- Implement and observe the design using Xilinx Vivado.
- Perform ASIC synthesis and physical design using Cadence tools.
- Study and compare FPGA and ASIC implementation results.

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
| Clock Domain Crossing | Two-stage synchronizer |
| Full Detection | Gray Code pointer comparison |
| Empty Detection | Gray Code pointer comparison |
| HDL | Verilog |
| FPGA Tool | Xilinx Vivado |
| ASIC Tools | Cadence Genus and Innovus |

## 4. FIFO Architecture

The asynchronous FIFO consists of the following main blocks:

1. FIFO memory
2. Write pointer logic
3. Read pointer logic
4. Binary-to-Gray Code conversion
5. Gray-to-binary pointer handling, where required
6. Write-domain synchronizer
7. Read-domain synchronizer
8. FIFO full and empty detection logic

### 4.1 Write Operation

- Data is written into FIFO memory using the write clock.
- The write pointer is updated when write enable is active and the FIFO is not full.
- The binary write pointer is converted into Gray Code.
- The Gray Code pointer is synchronized into the read clock domain.

### 4.2 Read Operation

- Data is read from FIFO memory using the read clock.
- The read pointer is updated when read enable is active and the FIFO is not empty.
- The binary read pointer is converted into Gray Code.
- The Gray Code pointer is synchronized into the write clock domain.

### 4.3 Gray Code Conversion

Gray Code is used because only one bit changes between consecutive Gray Code values. This helps reduce the risk of incorrect pointer sampling during clock-domain crossing.

The binary-to-Gray conversion equation is:

\[
G = B \oplus (B >> 1)
\]

Where:

- \(G\) = Gray Code value
- \(B\) = Binary value
- \(\oplus\) = XOR operation
- \(>>\) = Right shift operation

### 4.4 FIFO Full and Empty Detection

The FIFO uses synchronized Gray Code pointers to determine its status.

- **FIFO Full:** Prevents additional write operations when the FIFO is full.
- **FIFO Empty:** Prevents read operations when no data is available.

These conditions help prevent data overflow and underflow.

## 5. RTL Design and Functional Verification

The FIFO RTL is written in Verilog HDL.

The design includes:

- FIFO memory
- Binary write and read pointers
- Gray Code pointer generation
- Pointer synchronizer circuits
- Full and empty detection
- Independent write and read clock domains

### Simulation Tools

- Icarus Verilog
- GTKWave

### Simulation Procedure

1. Compile the RTL and testbench files.
2. Run the simulation.
3. Generate the VCD waveform file.
4. Open the waveform using GTKWave.
5. Observe write and read operations.
6. Verify the FIFO full and empty conditions.

### Simulation Commands

```bash
iverilog -o fifo_tb.vvp fifo.v fifo_tb.v
vvp fifo_tb.vvp
gtkwave fifo.vcd
```

## 6. FPGA Implementation Using Xilinx Vivado

The asynchronous FIFO is implemented on the Xilinx ZedBoard using Xilinx Vivado.

The FPGA implementation uses a 32-bit data width to accommodate the available physical I/O resources of the board.

### 6.1 FPGA Implementation Steps

1. Create a Vivado project.
2. Add the FIFO Verilog RTL.
3. Add the required constraints file (XDC).
4. Configure the FPGA design.
5. Implement the design.
6. Generate the required bitstream.
7. Program the ZedBoard.
8. Observe the FIFO operation using VIO and ILA.

### 6.2 Vivado RTL Schematic

The following schematic illustrates the RTL design of the asynchronous FIFO.

![Vivado RTL Schematic](./FPGA_Vivado/schematic.png)

### 6.3 FPGA Block Diagram Using VIO and ILA

The following block diagram illustrates the FPGA implementation using Virtual Input/Output (VIO) and Integrated Logic Analyzer (ILA).

![FPGA Block Diagram Using VIO and ILA](./FPGA_Vivado/block_diagram_vio%26ila.png)

[View Original FPGA Block Diagram PDF](./FPGA_Vivado/block_diagram_using_vio%26ila.pdf)

### 6.4 FPGA Implementation Results

![Vivado FPGA Results](./FPGA_Vivado/results.jpeg)

### 6.5 FPGA Power Reports

**Power Report 1**

![FPGA Power Report 1](./FPGA_Vivado/power_report1.png)

**Power Report 2**

![FPGA Power Report 2](./FPGA_Vivado/power_report2.png)

### 6.6 FPGA Constraints

The XDC constraints file is available in the `FPGA_Vivado/Constraints/` directory.

## 7. ASIC Implementation Using Cadence Tools

The same FIFO design is also considered for ASIC implementation using Cadence tools.

### 7.1 ASIC Design Flow

**RTL Design → Synthesis → Floorplanning → Placement → Clock Tree Synthesis → Routing**

### 7.2 Tools Used

- **Cadence Genus:** RTL synthesis.
- **Cadence Innovus:** Physical design.

### 7.3 ASIC Design Results

**Genus Area Report**

[View Genus Area Report](./ASIC_Cadence/genus_area.rpt)

**Synthesized Netlist**

[View Synthesized Netlist](./ASIC_Cadence/netlist.v)

**Power Report**

[View ASIC Power Report](./ASIC_Cadence/power_report.txt)

**Floorplan Result**

![FIFO Floorplan](./ASIC_Cadence/fifo_layout_floorplan.gif)

**Routed Layout Result**

![FIFO Routed Layout](./ASIC_Cadence/fifo_layout_routed.png)

**Simulation Result**

![ASIC Simulation Results](./ASIC_Cadence/simulation_results.png)

## 8. FPGA and ASIC Comparison

The project explores the implementation of the asynchronous FIFO in both FPGA and ASIC design environments.

| Feature | FPGA | ASIC |
|---|---|---|
| Design Tool | Xilinx Vivado | Cadence Genus |
| Hardware Platform | ZedBoard | ASIC design flow |
| Physical Design | FPGA implementation | Cadence Innovus |
| Verification | Simulation and hardware observation | RTL simulation and implementation reports |
| Main Purpose | Functional implementation | Synthesis and physical design analysis |

The implementation reports can be used to study area, power, and timing characteristics.

Actual numerical comparisons should be added after confirming the corresponding report values and ensuring that the measurement conditions are comparable.

## 9. Project Documentation

The complete project report contains detailed information about the asynchronous FIFO architecture, Verilog RTL design, simulation results, FPGA implementation, and ASIC implementation.

**Complete Project Report**

[📄 Open Project Documentation Folder](./Documentation/)

## 10. Repository Structure

```text
Asynchronous_gray_FIFO_Verilog/
│
├── ASIC_Cadence/
│   ├── README.md
│   ├── fifo_layout_floorplan.gif
│   ├── fifo_layout_routed.png
│   ├── genus_area.rpt
│   ├── netlist.v
│   ├── power_report.txt
│   └── simulation_results.png
│
├── Documentation/
│   ├── Async_Gray_Code_FIFO_Project_Report.pdf
│   └── README.md
│
├── FPGA_Vivado/
│   ├── Constraints/
│   ├── README.md
│   ├── block_diagram_using_vio&ila.pdf
│   ├── block_diagram_vio&ila.png
│   ├── schematic.png
│   ├── power_report1.png
│   ├── power_report2.png
│   └── results.jpeg
│
├── RTL/
│   ├── README.md
│   └── fifo.v
│
├── Testbench/
│   ├── README.md
│   └── fifo_tb.v
│
└── README.md
```

## 11. Technologies Used

| Technology | Purpose |
|---|---|
| Verilog HDL | RTL design |
| Icarus Verilog | Functional simulation |
| GTKWave | Waveform analysis |
| Xilinx Vivado | FPGA design and implementation |
| ZedBoard | FPGA hardware platform |
| VIO | Virtual Input/Output |
| ILA | Integrated Logic Analyzer |
| Cadence Genus | ASIC synthesis |
| Cadence Innovus | ASIC physical design |
| GitHub | Project documentation and version control |

## 12. Applications of Asynchronous FIFO

Asynchronous FIFOs are commonly used in:

- Clock domain crossing circuits
- Digital communication systems
- Data buffering systems
- FPGA-based signal processing
- Network interface designs
- SoC and ASIC architectures

## 13. Conclusion

This project demonstrates the design and implementation of an asynchronous FIFO using Gray Code pointers in Verilog HDL.

The design supports independent write and read clock domains and uses pointer synchronization to support safe data transfer across clock domains.

The project also explores FPGA implementation using Xilinx Vivado and ASIC synthesis and physical design using Cadence Genus and Innovus.

Through simulation, FPGA implementation, and ASIC design analysis, the project provides practical experience with asynchronous FIFO architecture, clock-domain crossing, Verilog RTL design, and digital VLSI implementation.

## 14. Author

**Vishal Goram**

GitHub Profile: [GoramVishal](https://github.com/GoramVishal)

Project Repository: [Asynchronous Gray Code FIFO Using Verilog](https://github.com/GoramVishal/Asynchronous_gray_FIFO_Verilog)
