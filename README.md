# APB_Protocol
# APB Master/Slave Verification using UVM

A SystemVerilog APB master and memory-mapped slave with a UVM testbench for driving transfers and checking read/write behavior. The project includes reusable sequence helpers, a bus monitor, a reference-model scoreboard, and directed and randomized testcases.

## Overview

This project implements a single APB master connected to one APB slave. The master converts requests from a simple request interface into APB setup and access phases. The slave provides a memory array and completes transfers without wait states. Address and data widths are parameterized in the RTL and testbench; the supplied testbench uses 8-bit addresses and 8-bit data.

The UVM environment drives requests through a sequence, observes completed APB access phases, and checks read data against values previously written to the reference model. The slave memory is not reset, so reset tests also exercise behavior when stored data is retained.

## Key Features

- **Parameterized APB RTL** — configurable address and data widths for the APB master, slave, and top-level design.
- **APB master state machine** — generates `PSEL`, `PENABLE`, address, write data, and read/write control for setup and access phases.
- **UVM testbench** — includes a sequence item, sequencer, driver, monitor, environment, and scoreboard connected through an analysis port.
- **Reference-model checking** — tracks writes and compares completed read transfers against the expected memory contents; reports mismatches and reads from uninitialized addresses.
- **Directed and randomized scenarios** — reset, full-address-space readback, boundary values, randomized write/readback, reset recovery, and idle-cycle tests.
- **Selectable tests** — run a single testcase with `+SEQ=tc_<id>` or the complete suite with `+SEQ=tc_all`.

## Repository Structure

```text
apb/
├── rtl/          # APB master, slave, and top-level RTL
├── tb/           # UVM interface, sequence item, driver, monitor, env, scoreboard
├── tc/           # Directed and randomized testcase sequences and test selector
├── sim/          # Questa simulation logs and working files
├── compile.f     # Questa source file list
└── README.md
```

## Testcases

| Selection | Scenario |
| --- | --- |
| `tc_01` | Reset between write transfers |
| `tc_02` | Random writes across the address space |
| `tc_03` | Initialize and read back every address |
| `tc_04` | Repeated write/read pairs |
| `tc_05` | Lowest and highest addresses with boundary data values |
| `tc_06` | Randomized write/readback pairs |
| `tc_07` | Reset recovery and checking retained memory contents |
| `tc_08` | Idle cycles around valid transfers |
| `tc_all` | Run all testcases in sequence |

## Getting Started

Compile from the `sim` directory. Adjust the UVM include path if your Questa installation uses a different location.

```bash
cd sim
vlog -sv -L uvm \
  +incdir+/usr/local/questasim/verilog_src/uvm-1.2/src \
  +incdir+../rtl +incdir+../tb +incdir+../tc \
  -f ../compile.f
```

Run one testcase or the full suite:

```bash
vsim -c -L uvm tb_top +SEQ=tc_07 -do 'run -all; quit'
vsim -c -L uvm tb_top +SEQ=tc_all -do 'run -all; quit'
```

## Tools

- SystemVerilog
- UVM
- QuestaSim
