# 8-Bit Arithmetic Logic Unit (ALU) Using Verilog HDL

## Project Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs eight arithmetic and logical operations based on a 3-bit opcode. The design was simulated using Icarus Verilog, its waveforms were inspected using GTKWave, and logic synthesis was performed using Yosys.

## Features

- 8-bit input operands (A and B)
- 3-bit operation selector (opcode)
- 8-bit result output
- Zero flag
- Eight arithmetic and logical operations

## Operation Table

| Opcode | Operation | Description |
|:---:|---|---|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | Bitwise AND |
| 011 | OR | Bitwise OR |
| 100 | XOR | Bitwise XOR |
| 101 | NOT | Bitwise NOT of A |
| 110 | NAND | Bitwise NAND |
| 111 | NOR | Bitwise NOR |

## Architecture

The ALU accepts two 8-bit operands and a 3-bit opcode. Based on the selected opcode, the corresponding arithmetic or logical operation is performed. The result is provided through an 8-bit output, along with a zero flag.

![ALU Architecture](<ALU architecture.jpg>)

## ALU Operation Diagram

![ALU Operation Diagram](<ALU Ip Op Reg diagram.jpg>)

## Verilog Implementation

The design uses:

- `always @(*)` for combinational logic.
- `case` statements for opcode selection.
- Bitwise operators for logical operations.
- Arithmetic operators for addition and subtraction.

## Simulation and Verification

**Simulation tools:**
- Icarus Verilog
- GTKWave

All eight operations were tested using a Verilog testbench.

### Simulation Waveform

![ALU Waveform](<ALU waveform.png>)

## Synthesis

The design was synthesized using Yosys.

**Synthesis statistics:**

| Logic Cell | Count |
|---|---:|
| AND | 30 |
| NAND | 71 |
| OR | 37 |
| XOR | 9 |
| XNOR | 9 |
| MUX | 7 |
| ANDNOT | 7 |
| NOR | 5 |
| NOT | 2 |
| ORNOT | 3 |
| **Total** | **180** |

These are generic logic-cell statistics from Yosys synthesis, not physical chip measurements.

### Synthesized Circuit

![Synthesized ALU Circuit](alu_circuit.png)

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Verilog HDL | Hardware description |
| VS Code | Code editing |
| Icarus Verilog | Simulation |
| GTKWave | Waveform analysis |
| Yosys | Logic synthesis |
| Graphviz | Schematic image generation |

## Project Files

| File | Description |
|---|---|
| `alu.v` | Main ALU Verilog design |
| `alu_tb.v` | Testbench |
| `alu_synth.v` | Synthesized Verilog netlist |
| `alu_circuit.png` | Yosys synthesized schematic |
| `ALU architecture.jpg` | ALU architecture reference |
| `ALU Ip Op Reg diagram.jpg` | ALU operation reference diagram |
| `ALU waveform.png` | GTKWave simulation screenshot |

## Learning Outcomes

- Designed an 8-bit combinational ALU.
- Practiced Verilog behavioural modelling.
- Created and executed a testbench.
- Verified digital operations through waveform analysis.
- Performed RTL synthesis using Yosys.
- Examined the synthesized logic schematic.

---

**Project Type:** Digital Design / VLSI  
**Language:** Verilog HDL  
**Status:** Completed
