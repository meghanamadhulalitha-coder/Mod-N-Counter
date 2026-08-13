# Asynchronous MOD-N Counter using Verilog

## Description

This project implements an Asynchronous MOD-N Counter using Verilog HDL.

A MOD-N counter counts from 0 to N-1 and then returns to 0.

For example, a MOD-10 counter produces the sequence:

0 → 1 → 2 → 3 → 4 → 5 → 6 → 7 → 8 → 9 → 0

## Features

- Designed using Verilog HDL
- Parameterized MOD-N counter
- Reset functionality
- Automatic rollover from N-1 to 0
- Includes a testbench
- Can be simulated using Icarus Verilog, ModelSim, Vivado, or other simulators

## Files

- `mod_n_counter.v` - Main Verilog design
- `mod_n_counter_tb.v` - Testbench
- `README.md` - Project documentation
- `mod_n_counter.vcd` - Waveform file generated during simulation

## Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| N | Counter modulus | 10 |
| WIDTH | Number of counter bits | 4 |

## Counter Sequence

For N = 10:

```text
0 → 1 → 2 → 3 → 4 → 5 → 6 → 7 → 8 → 9 → 0