# 💻 Verilog Digital Design & RTL Verification Labs

## 📌 Overview
This repository implements foundational **Digital Electronics and RTL Design modules** in synthesizable Verilog HDL.

The designs progress systematically from basic combinational gates and arithmetic circuits to sequential counters, synchronous/asynchronous memory blocks, and finite state machines (FSMs), paired with self-checking testbenches.

---

## 🚀 Key Highlights
* **Synthesizable Verilog-2001 RTL** covering structural, dataflow, and behavioral modeling styles
* **Modular & Hierarchical Design** demonstrated through multi-level instantiations (e.g., Full Adder from Half Adders, 4:1 MUX from 2:1 MUXes, T Flip-Flop from D Flip-Flop)
* **Complete Sequential & Memory Coverage** including latches, edge-triggered flip-flops, Mod-N/Up-Down counters, Dual-Port RAM, and 16x8 Synchronous FIFO
* **Finite State Machine (FSM) Implementations** for sequence detection and vending machine control logic
* **Structured Verification** using task-based testbenches, exhaustive truth-table sweeps, and `$monitor` console logging

---

## 🧱 Lab Modules & Assignments

### 🔹 [LAB 1: Combinational Logic & Structural Hierarchy](./LAB1)
* **Main Lab:** 1-Bit Full Adder (`full_adder.v`, `half_adder.v`)
* **Assignments:**
  * **ASG 1.1:** 1-Bit Full Adder (Hierarchical Structural)
  * **ASG 1.2:** 2x4 Decoder with Active-High Enable
  * **ASG 1.3:** 8x3 Priority Encoder (Structural)
  * **ASG 1.4:** 4-Bit Ripple Carry Adder
  * **ASG 1.5:** 4:1 MUX using 2:1 MUX Hierarchy
  * **ASG 1.6:** 4:1 MUX using Decoder & Tri-State Buffers
  * **ASG 1.7:** Bidirectional Buffer (`inout` control)

### 🔹 [LAB 2: Arithmetic & Logic Unit (ALU)](./LAB2)
* **Main Lab:** 8-Bit ALU supporting 16 arithmetic, logical, bitwise, and shift operations (`alu.v`)
* **Verification:** Tri-state output buffering (`16'hzzzz`), nested-loop exhaustive stimulus, and ASCII command monitoring

### 🔹 [LAB 3: Behavioral Combinational Circuits](./LAB3)
* **Main Lab:** 4:1 Multiplexer (`mux4_1.v`)
* **Assignments:**
  * **ASG 3.1:** 3x8 Decoder (Behavioral)
  * **ASG 3.2:** 8x3 Priority Encoder (Behavioral)

### 🔹 [LAB 4: Sequential Logic, Flip-Flops & Counters](./LAB4)
* **Main Lab:** Edge-Triggered D Flip-Flop (`dflipflop.v`)
* **Assignments:**
  * **ASG 4.1:** SR Latch
  * **ASG 4.2:** JK Flip-Flop
  * **ASG 4.3:** T Flip-Flop (built using D Flip-Flop)
  * **ASG 4.4:** Synchronous Up Counter
  * **ASG 4.5:** Mod-12 Counter
  * **ASG 4.6:** Synchronous Up/Down Counter

### 🔹 [LAB 5: Memory Architectures & Shift Registers](./LAB5)
* **Main Lab:** Single-Port RAM (`ram.v`)
* **Assignments:**
  * **ASG 5.1:** Synchronous Dual-Port RAM
  * **ASG 5.2:** Asynchronous Dual-Port RAM
  * **ASG 5.3:** 4-Bit SISO Shift Register
  * **ASG 5.4:** Clock Buffer (`clock_buffer.v`)
  * **ASG 5.5:** Synchronous FIFO (`16x8`)

### 🔹 [LAB 6: Finite State Machines (FSM)](./LAB6)
* **Main Lab:** Sequence Detector FSM (`seq_det.v`)
* **Assignments:**
  * **ASG 6.1:** Vending Machine Controller FSM (`vending_machine.v`)


---

## 🧪 Verification & Simulation Tools
* **Simulation Environment:** ModelSim (Intel FPGA Starter Edition)
* **Testbench Techniques:** Task-based stimulus generation, exhaustive input sweeps, high-impedance (`Z`) bus checks, reset verification, and multi-bit waveform analysis.

---

## 📂 Repository Structure
```text
Verilog-Digital-Design-Labs/
├── LAB1/         # 1-Bit Full Adder + 7 Combinational Assignments (Decoders, MUX, Encoders, Buffers)
├── LAB2/         # 16-Operation 8-Bit ALU & Exhaustive Testbench
├── LAB3/         # 4:1 Multiplexer + Behavioral Decoder & Priority Encoder Assignments
├── LAB4/         # D Flip-Flop + Latches, Flip-Flops & Counter Assignments
├── LAB5/         # Single-Port RAM + Dual-Port RAM, Shift Register & 16x8 FIFO Assignments
├── LAB6/         # Sequence Detector FSM + Vending Machine FSM Assignment
└── README.md     # Repository documentation
```
