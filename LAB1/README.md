# Lab 1: 1-Bit Full Adder (Structural Design)

## Overview
A synthesizable 1-bit Full Adder implemented structurally in Verilog HDL by instantiating two Half Adder modules (`HA1`, `HA2`) and an OR gate for the carry-out logic.

* **RTL Design:** `Asg1_FullAdder_1bit.v`
* **Testbench:** `Asg1_Fulladder_1bit_tb.v`
* **Simulation Tool:** ModelSim

---

## Truth Table

| `a_in` | `b_in` | `c_in` | `sum_out` | `carry_out` |
| :---: | :---: | :---: | :---: | :---: |
| `0` | `0` | `0` | `0` | `0` |
| `0` | `0` | `1` | `1` | `0` |
| `0` | `1` | `0` | `1` | `0` |
| `0` | `1` | `1` | `0` | `1` |
| `1` | `0` | `0` | `1` | `0` |
| `1` | `0` | `1` | `0` | `1` |
| `1` | `1` | `0` | `0` | `1` |
| `1` | `1` | `1` | `1` | `1` |

---

## Simulation Waveform
![1-Bit Full Adder Simulation Waveform](waveform.png)
