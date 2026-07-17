# UVM Verification of Parameterized Synchronous FIFO

## Project Overview

This project implements a complete Universal Verification Methodology (UVM) based verification environment for a parameterized synchronous FIFO written in SystemVerilog.

The objective of this project is to verify the functionality of the FIFO using reusable UVM components such as driver, monitor, sequencer, agent, environment, scoreboard, and multiple test scenarios.

---

## Features

- Parameterized Synchronous FIFO RTL
- SystemVerilog + UVM 1.2
- Transaction-level verification
- Driver, Monitor, Sequencer
- UVM Agent and Environment
- Reference-model-based Scoreboard
- Multiple reusable sequences
- Factory-based object creation
- Config DB based virtual interface connection

---

## Verification Architecture

                    +------------------+
                    |       TEST       |
                    +--------+---------+
                             |
                    +--------v---------+
                    |       ENV        |
                    +--------+---------+
                             |
           +-----------------+-----------------+
           |                                   |
   +-------v--------+                  +-------v--------+
   |     AGENT      |                  |   SCOREBOARD   |
   +-------+--------+                  +----------------+
           |
   +-------+--------+
   |                |
+--v---+       +----v----+
|SEQ   |------>| DRIVER  |
+------+       +----+----+
                    |
                    |
              Virtual Interface
                    |
              +-----v-----+
              | FIFO DUT  |
              +-----+-----+
                    |
              +-----v-----+
              |  MONITOR  |
              +-----+-----+
                    |
             Analysis Port
                    |
             +------v------+
             | SCOREBOARD  |
             +-------------+

---

## Directory Structure

```
uvm-fifo-verification
│
├── RTL/
│   └── fifo_sync.sv
│
├── tb/
│   ├── interface.sv
│   ├── sequence_item.sv
│   ├── sequence.sv
│   ├── sequencer.sv
│   ├── driver.sv
│   ├── monitor.sv
│   ├── scoreboard.sv
│   ├── agent.sv
│   ├── env.sv
│   ├── test.sv
│   └── testbench.sv
│
├── tests/
│   ├── wr_test.sv
│   ├── wr_rd_test.sv
│   └── wr_then_rd_test.sv
│
├── docs/
│
└── README.md
```

---

## Testcases

The verification environment currently supports:

- Write Test
- Read Test
- Write then Read Test
- Random Transaction Test

---

## Verification Components

| Component | Description |
|----------|-------------|
| Driver | Drives sequence items to the DUT through the virtual interface. |
| Monitor | Samples DUT interface signals and converts them into transactions. |
| Sequencer | Generates and supplies sequence items to the driver. |
| Agent | Encapsulates the driver, sequencer, and monitor into a reusable verification component. |
| Environment | Instantiates and connects the verification components to build the complete verification environment. |
| Scoreboard | Implements a reference model and compares expected and actual DUT outputs. |

---
## Development Environment

- SystemVerilog
- UVM 1.2
- EDA Playground
- Cadence Xcelium (Simulation)
- Git
- GitHub

---

## Future Improvements

- Functional Coverage
- SystemVerilog Assertions (SVA)
- Overflow Testcases
- Underflow Testcases
- Simultaneous Read/Write Verification
- Coverage Report

---

## Author

**Bhavesh Singh Solanki**

Electronics and Communication Engineering

MANIT Bhopal