# 5-bit Arithmetic Logic Unit (ALU) — Verilog

A synchronous 5-bit ALU implemented in Verilog HDL, supporting addition, subtraction, and multiplication with registered inputs and FSM-based operation control. Built and synthesized in Intel Quartus (Cyclone V), verified with a ModelSim testbench.

## Table of Contents

* [Overview](#overview)
* [Features](#features)
* [Architecture](#architecture)
* [Module Reference](#module-reference)
* [Opcode Table](#opcode-table)
* [Timing](#timing)
* [Repository Structure](#repository-structure)
* [Requirements](#requirements)
* [Getting Started](#getting-started)
* [Testbench](#testbench)
* [Design Notes](#design-notes)
* [Roadmap](#roadmap)

## Overview

This project implements a 5-bit ALU as part of a digital system that performs core arithmetic operations — addition, subtraction, and multiplication — with registered inputs to guarantee synchronous, glitch-free operation. The design follows a modular architecture, cleanly separating registers, arithmetic units, and top-level control logic so each block can be tested, reused, or extended independently.

## Features

* 5-bit input operands (`A`, `B`) with synchronous registration
* Three supported operations, opcode-selected:

  * Addition
  * Subtraction (2's complement method)
  * Multiplication (shift-and-add method)
* FSM-driven operation control
* Fully synthesizable Verilog, targeted at Cyclone V (Quartus project included)
* Self-checking-ready testbench with clock generation and edge-case coverage

## Architecture

```
                ┌────────────┐
   A ─────────► │ d\_register │──┐
                └────────────┘  │
                                 ▼
                          ┌─────────────┐
                          │             │──► adder ───────────┐
                          │             │                     │
   B ─────────► d\_register│  alu\_top   │──► subtractor ───────┼──► Result (mux'd by FSM)
                          │  (FSM +    │                     │
   opcode ───────────────►│  control)  │──► shift\_add\_       │
                          │             │    multiplier ──────┘
                          └─────────────┘
```

Inputs `A` and `B` are captured in `d\_register` on the clock edge. All three arithmetic units compute in parallel from the registered operands; the FSM in `alu\_top` selects which result is driven to the output based on `opcode`.

## Module Reference

### `d\_register`

Parameterized D flip-flop register.

* **Purpose:** synchronizes `A` and `B` inputs, provides synchronous reset
* **I/O:** `clk`, `rst`, `d\[4:0]` → `q\[4:0]`

### `adder`

5-bit binary adder.

* **Outputs:** 5-bit sum, carry-out

### `subtractor`

Subtraction via 2's complement (computes `\~B + 1`, adds to `A`).

* **Outputs:** 5-bit difference, carry-out

### `shift\_add\_multiplier`

Shift-and-add multiplier.

* Generates partial products from each bit of `B`
* Shifts and accumulates partial products
* **Output:** 10-bit product

### `alu\_top`

Top-level integration module. Registers inputs, drives all arithmetic units in parallel, and uses an FSM to select the active result based on `opcode`.

### `alu\_tb`

Testbench for functional simulation — see [Testbench](#testbench).

## Opcode Table

|Opcode|Operation|
|:-:|-|
|`00`|Addition|
|`01`|Subtraction|
|`10`|Multiplication|
|`11`|Default (0)|

**Data flow per clock cycle:**

1. `A` and `B` are latched into registers
2. All arithmetic units compute in parallel (combinational)
3. FSM selects the result matching `opcode`
4. Selected result is driven to the output

## Timing

* Registered inputs introduce **1 clock cycle of latency** before an operation begins
* Output validity depends on FSM state transitions — the result is available **after** the state updates, not on the same cycle as the input capture
* Testbench clock: 10 ns period

## Repository Structure

```
ALU-Verilog/
├── src/
│   ├── d\_register.v
│   ├── adder.v
│   ├── subtractor.v
│   ├── shift\_add\_multiplier.v
│   └── alu\_top.v
├── tb/
│   └── alu\_tb.v
├── sim/
│   └── run.do
├── ALU.qpf
├── alu\_top.qsf
└── README.md
```

> Quartus build artifacts (`db/`, `incremental\_db/`, `work/`, `output\_files/`) are intentionally excluded via `.gitignore` — they're regenerated locally on compile and add no value in version control.

## Requirements

* A Verilog HDL simulator: ModelSim, QuestaSim, or equivalent
* Intel Quartus Prime (for synthesis/FPGA targeting, Cyclone V family)
* Basic familiarity with digital logic design

## Getting Started

**Simulation (ModelSim/QuestaSim):**

```bash
vlib work
vlog src/\*.v tb/alu\_tb.v
vsim -do sim/run.do alu\_tb
```

Set `alu\_tb` as the top-level module, run the simulation, and inspect the waveform for opcode-based operation selection and correct output after each clock edge.

**Synthesis (Quartus):**

1. Open `ALU.qpf` in Quartus Prime
2. Set `alu\_top` as the top-level entity
3. Run Analysis \& Synthesis → Fitter → Assembler
4. Program the target device using the generated `.sof`

## Testbench

`alu\_tb` drives the design through:

* Addition: `5 + 3`
* Subtraction: `10 - 4`
* Multiplication: `4 × 3`
* Edge cases: zero operands and maximum (all-ones) operands
* A 10 ns-period clock for synchronous stimulus

## Design Notes

* Fully synchronous design, clock-edge triggered throughout
* Modular architecture for clarity, reuse, and independent verification of each unit
* Arithmetic units are purely combinational; only the FSM and input registers are sequential
* Subtraction avoids a dedicated subtractor datapath duplication by reusing 2's complement + add

## Roadmap

Planned extensions for a more complete ALU:

* \[ ] Bitwise logic operations (AND, OR, XOR, NOT)
* \[ ] Shift operations (logical/arithmetic, left/right)
* \[ ] Flag outputs (zero, overflow, sign)
* \[ ] Parameterizable bit-width (currently fixed at 5 bits)

\---

**Author's note:** This design targets FPGA implementation and is intended as a foundation — the modular structure makes it straightforward to bolt on additional operations without touching the existing arithmetic units.

