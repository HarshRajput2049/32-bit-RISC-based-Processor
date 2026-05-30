# 32-bit Pipelined RISC Processor

## Overview

This project implements a 32-bit RISC processor in Verilog based on a 5-stage pipelined architecture. The processor supports a custom instruction set comprising R-, I-, and J-type instructions and is designed to demonstrate core computer architecture concepts such as pipelining, hazard handling, and control-unit design.

## Features

* 5-stage pipeline: IF, ID, EX, MEM, WB
* Custom RISC instruction set with arithmetic, logical, memory, and branch operations
* Harvard architecture with separate instruction and data memories
* Hazard mitigation through pipeline control logic
* Modular datapath and control-unit design
* Simulation-based functional verification

## Architecture

The processor is organized into the following stages:

1. Instruction Fetch (IF)
2. Instruction Decode (ID)
3. Execute (EX)
4. Memory Access (MEM)
5. Write Back (WB)

Key modules include:

* ALU
* Register File
* Control Unit
* Instruction Memory
* Data Memory
* Pipeline Registers
* Hazard Management Logic

## Tools Used

* Verilog HDL
* Xilinx Vivado

## Verification

The design was validated through simulation in Xilinx Vivado to verify instruction execution, control flow, and pipeline behavior across all stages.

