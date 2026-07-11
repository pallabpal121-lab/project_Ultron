# Thesis 256 Digital Design & Verification

This directory contains the reconfigurable 256-sensor digital ASIC design, timing constraints, UVM verification suite, and physical design files.

---

## Directory Structure

A clean, modular organization of the digital subproject:

| Directory | Description |
| :--- | :--- |
| [`rtl/`](file:///home/pallab-pal/eda/design/thesis_256/digital/rtl) | Master RTL source code (`asic_256.v`). |
| [`dv/`](file:///home/pallab-pal/eda/design/thesis_256/digital/dv) | SystemVerilog & UVM verification environment, testbenches, and tests. |
| [`pd/`](file:///home/pallab-pal/eda/design/thesis_256/digital/pd) | Physical design layout configurations (pin placements, LibreLane run files). |
| [`sta/`](file:///home/pallab-pal/eda/design/thesis_256/digital/sta) | Timing constraints (`asic_256.sdc`) and OpenSTA power estimation scripts. |
| [`cdc/`](file:///home/pallab-pal/eda/design/thesis_256/digital/cdc) | Yosys Clock Domain Crossing (CDC) netlist generation and validation. |
| [`synth/`](file:///home/pallab-pal/eda/design/thesis_256/digital/synth) | Yosys synthesis scripts and gate-level netlists. |
| [`lint/`](file:///home/pallab-pal/eda/design/thesis_256/digital/lint) | Verilog linting checks (using `verible-verilog-lint` / `sak-vlint.sh`). |
| [`scripts/`](file:///home/pallab-pal/eda/design/thesis_256/digital/scripts) | Utility scripts including final report generation and VCD power parser. |
| [`reports/`](file:///home/pallab-pal/eda/design/thesis_256/digital/reports) | ASIC flow report outputs and summary files. |

---

## Getting Started

### 1. Set Up Environment
Before running any flow tools, source the environment configuration script at the root of the `digital/` directory:
```bash
source env.sh
```
This script checks the Docker container (`iic-osic-tools`) status and exports shell wrappers for all key EDA tools (`iverilog`, `vvp`, `verilator`, `slang`, `yosys`, `sta`, `librelane`).

### 2. Available Flow Targets

Run the flow using `make` commands:

| Command | Stage | Description |
| :--- | :--- | :--- |
| `make lint` | RTL Check | Runs Verilog linters on the RTL source. |
| `make sim` | RTL Check | Runs early RTL functional simulation with `iverilog`. |
| `make cdc` | RTL Check | Performs Clock Domain Crossing checks on the design. |
| `make rtl-check` | RTL Gate | Runs `lint`, `sim`, `cdc`, and compiles an early summary report. |
| `make synth` | Synthesis | Synthesizes RTL to a gate-level netlist using Yosys. |
| `make sta` | Timing | Runs Static Timing Analysis with OpenSTA on the synthesized netlist. |
| `make power-compare` | Power | Evaluates static power across modes (Mode 0-3 & Freeze) in OpenSTA. |
| `make layout` | Layout | Runs physical design layout flow via LibreLane. |
| `make gls` | Simulation | Runs post-layout Gate-Level Simulation (GLS) using standard cell models. |
| `make power-vcd-compare` | Power | Runs GLS on all modes to capture switching activity (VCD) for STA power. |
| `make summary` | Reports | Compiles timing, power, lint, and layout summary files into the final report. |
| `make all` | Full Flow | Runs the complete ASIC flow sequentially. |

### 3. UVM Verification

Run SystemVerilog / UVM verification tests:
* **Elaborate & Lint SV/UVM:**
  ```bash
  make uvm-lint
  ```
* **Run UVM Simulation (default test):**
  ```bash
  make uvm-sim
  ```
* **Run specific UVM tests:**
  ```bash
  make uvm-sim UVM_TESTNAME=asic_default_test SIM=verilator
  ```
  *(Supported simulators: `slang`, `verilator`, `questa`, `vcs`, `xcelium`)*
