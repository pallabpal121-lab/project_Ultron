# Thesis 256 Mixed-Signal & Digital ASIC Project

This repository contains the architecture, analog front-ends, digital control logic, physical layout, and mixed-signal cosimulation environments for the **256-sensor reconfigurable tactile sensor interface ASIC** implemented on **SCL 180nm CMOS technology**.

---

## 1. Project Organization

```
thesis_256/
├── digital/                     # Complete Synopsys Commercial Digital ASIC Flow (SCL 180nm)
│   ├── config/                  # Master design setup and power planning scripts
│   ├── rtl/                     # Parameterized RTL sources (asic_256.v)
│   ├── sta/                     # Timing constraints (asic_256.sdc)
│   ├── dv/                      # VCS self-checking & UVM verification suites
│   ├── lib/                     # SCL 180nm .db/.ndm/.v technology reference libraries
│   ├── scripts/                 # Modular flow scripts for DC, PT, DFT, ATPG, ICC2, StarRC, ICV
│   ├── outputs/                 # Final routed deliverables (DEF, Verilog, SDC, DDC, SPEF)
│   ├── reports/                 # Comprehensive QoR, timing, area, power, and DRC reports
│   └── Makefile                 # Master ASIC Flow Makefile
├── analog/                      # Analog Frontend Schematics, Models & Verification
│   ├── models/                  # SPICE transistor and behavioral sensor models
│   ├── schematics/              # Transistor-level schematic netlists for 128/256 sensors
│   ├── stimulus/                # Input pressure and temperature test waveforms
│   └── verification/            # AC, DC, transient, and corner verification decks
└── mixed_signal/                # Mixed-Signal Co-Simulation & Verilog-AMS
    └── verilog_ams/             # Production Verilog-AMS, RNM, and closed-loop testbenches
        ├── models/              # AFE opamps, analog muxes, SAR ADCs, sensor models
        ├── top/                 # Closed-loop mixed-signal top-level integration
        ├── testbench/           # Multi-modal stimulus and verification testbenches
        └── sim/                 # Makefiles and runners for Cadence & Synopsys
```

---

## 2. Technology & Tool Environment

- **Foundry / Process Node**: SCL 180nm CMOS (4 Metal, 1 Poly)
- **Central EDA License Server**: `27020@14.139.1.126`, `5280@14.139.1.126`
- **Supported Tool Suites**:
  - **Cadence Tools**: Virtuoso (`virtuoso`), Spectre (`spectre`), Incisive AMS (`irun -64bit -ams`), PVS (`pvs`), Quantus QRC (`qrc`), Assura (`assura`)
  - **Synopsys Simulation**: Synopsys VCS (`vcs`, `simv`, `verdi`) & PrimeSim / HSPICE (`primesim`, `hspice`)
  - **Logic Synthesis**: Synopsys Design Compiler (`dc_shell`, `design_vision`)
  - **Static Timing Analysis**: Synopsys PrimeTime (`pt_shell`)
  - **Design-for-Test**: Synopsys TestMAX DFT (`dft_drc`, `insert_dft`) & TestMAX ATPG (`tmax`)
  - **Place & Route**: Synopsys IC Compiler II (`icc2_shell`, `icc2_gui`)
  - **Extraction & Verification**: Synopsys StarRC (`starrc_shell`) & IC Validator (`icv`)

---

## 3. Quick Start

### A. Run Mixed-Signal Closed-Loop Simulation
```bash
# 1. Source workspace environment
source /home/user17/project_Ultron/source_eda.sh

# 2. Enter mixed-signal simulation directory
cd /home/user17/project_Ultron/Playstation/thesis_256/mixed_signal/verilog_ams/sim

# 3. Check tools and run simulation
make check
make sim-mixed       # Full 256-sensor closed-loop simulation with VCS
make cadence-ams     # Cadence Incisive AMS simulation
```

### B. Run Complete Synopsys Digital Flow
```bash
# 1. Source workspace environment
source /home/user17/project_Ultron/source_eda.sh

# 2. Enter digital flow directory
cd /home/user17/project_Ultron/Playstation/thesis_256/digital

# 3. Validate environment & run flow
make preflight
make sim
make synth
make sta
make pnr
make gls
```
