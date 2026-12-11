
# Performance Analysis of Different PPA Adders in 5-Stage Pipelined RISC-V Processor

## Project Overview

This project focuses on integrating and analyzing different adder architectures in a 5-stage pipelined RISC-V processor.

The main objective is to study how different adder architectures influence the Power, Performance, and Area (PPA) characteristics of the processor.

Different adder architectures will be implemented and evaluated to understand their impact on processor performance, hardware utilization, and power consumption.

## Project Objectives

- Design a 5-stage pipelined RISC-V processor.
- Implement different adder architectures.
- Integrate the selected adders into the processor.
- Analyze the effect of different adders on processor performance.
- Evaluate Power, Performance, and Area (PPA).
- Compare the results to identify a suitable adder architecture.

## Current Project Status

**Completed:**
- Initial single-stage RISC-V processor design.

**In Progress:**
- Development of the 5-stage pipelined RISC-V processor.
- Implementation of different adder architectures.

**Planned:**
- Integration of different adders into the 5-stage pipeline.
- Functional verification and simulation.
- Synthesis and PPA evaluation.
- Comparative analysis of the results.

*Note: The current implementation is a single-stage RISC-V processor. The 5-stage pipelined processor and adder integration are part of the ongoing development.*

## 5-Stage RISC-V Pipeline Architecture

The planned processor architecture consists of five stages:

1. **IF – Instruction Fetch:** Fetches instructions from instruction memory.
2. **ID – Instruction Decode:** Decodes instructions and reads register operands.
3. **EX – Execute:** Performs arithmetic and logical operations.
4. **MEM – Memory Access:** Handles data memory operations.
5. **WB – Write Back:** Writes the results back into the register file.

## Adder Architectures

Different adder architectures will be considered for implementation and comparison, such as:

- Ripple Carry Adder (RCA)
- Carry Lookahead Adder (CLA)
- Kogge-Stone Adder (KSA)
- Sklansky Adder

The final selection and integration will depend on the project implementation.

## Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- RISC-V Instruction Set Architecture
- Digital Design and Computer Architecture

## PPA Evaluation

The following parameters will be considered during the evaluation:

- **Power:** Estimated power consumption.
- **Performance:** Critical path delay and maximum operating frequency.
- **Area:** FPGA resource utilization, including LUTs and flip-flops.

Results will be documented after implementation and synthesis.

## Future Work

- Complete the 5-stage pipelined RISC-V processor.
- Implement and verify different adder architectures.
- Integrate the adders into the processor.
- Perform synthesis and PPA analysis using Vivado.
- Compare the results and document the findings.

## Project Status

This is an ongoing academic project. The initial single-stage RISC-V processor has been designed. Development of the 5-stage pipelined architecture, adder integration, and PPA evaluation will follow.

