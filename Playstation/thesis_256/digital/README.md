# Thesis 256 Digital ASIC Flow (SCL 180nm)

This directory contains the production-grade digital ASIC design, timing constraints, verification testbenches, and modular commercial Synopsys EDA workspaces for the 256-sensor reconfigurable tactile sensor interface chip implemented in **SCL 180nm** CMOS technology.

---

## 1. Directory Structure

Every EDA tool stage is structured as an **independent, self-contained workspace** containing its own `Makefile`, `config/`, `scripts/`, `reports/`, `outputs/`, `logs/`, and `work/` directory:

```
digital/
├── rtl/                         # Verilog/SystemVerilog RTL Sources (asic_256.v)
├── sta/constraints/             # SDC Timing Constraints (asic_256.sdc)
├── dv/                          # Verification Testbenches & UVM Environment
├── lib/                         # SCL 180nm PDK Technology & Reference Libraries
│
├── sim/                         # VCS RTL Simulation Workspace
│   ├── Makefile                 # 'make sim', 'make sim-mode', 'make verdi', 'make clean'
│   ├── logs/                    # VCS compile and simulation logs
│   ├── reports/                 # Simulation coverage & summary reports
│   └── work/                    # VCS compile artifacts & waveform databases
│
├── syn/                         # Synopsys Design Compiler (Synthesis) Workspace
│   ├── Makefile                 # 'make synth', 'make elaborate', 'make compile', 'make gui'
│   ├── config/                  # Design setup configuration
│   ├── scripts/                 # DC TCL stage scripts
│   ├── reports/                 # Area, timing, power, QoR, check_design reports
│   ├── outputs/                 # asic_256_synth.v, asic_256_synth.sdc, asic_256_synth.ddc
│   └── logs/                    # DC execution logs
│
├── pt/                          # Synopsys PrimeTime (Signoff STA) Workspace
│   ├── Makefile                 # 'make sta', 'make pt', 'make gui', 'make clean'
│   ├── config/                  # Design setup configuration
│   ├── scripts/                 # PrimeTime STA TCL scripts
│   ├── reports/                 # Setup, hold, slack, and constraint violation reports
│   ├── outputs/                 # Annotated SDC deliverables
│   └── logs/                    # PrimeTime logs
│
├── dft/                         # Synopsys TestMAX DFT (Scan Insertion) Workspace
│   ├── Makefile                 # 'make dft', 'make clean'
│   ├── config/                  # Design setup configuration
│   ├── scripts/                 # Scan chain insertion TCL scripts
│   ├── reports/                 # Pre/post-DFT DRC and coverage estimation reports
│   ├── outputs/                 # asic_256_scan.v, asic_256_scan.spf, asic_256_scan.scandef
│   └── logs/                    # DFT execution logs
│
├── atpg/                        # Synopsys TestMAX ATPG (Pattern Gen) Workspace
│   ├── Makefile                 # 'make atpg', 'make build', 'make drc', 'make clean'
│   ├── config/                  # Design setup configuration
│   ├── scripts/                 # ATPG execution scripts
│   ├── reports/                 # Fault coverage and pattern generation reports
│   ├── outputs/                 # asic_256_patterns.stil, asic_256.faults
│   └── logs/                    # ATPG logs
│
├── pnr/                         # Synopsys IC Compiler II (Place & Route) Workspace
│   ├── Makefile                 # 'make init', 'make place', 'make cts', 'make route', 'make finish', 'make pnr', 'make gui'
│   ├── config/                  # Floorplan & power plan configuration (VDD/VSS rings & rails)
│   ├── scripts/                 # ICC2 pipeline TCL scripts
│   ├── reports/                 # Categorized reports for each stage (init/, place/, cts/, route/, finish/)
│   ├── outputs/                 # asic_256.def (6.1 MB layout), asic_256.v, asic_256.sdc
│   ├── work/                    # asic_256.nlib physical database
│   └── logs/                    # ICC2 execution logs
│
├── gls/                         # Post-Layout Gate-Level Simulation Workspace
│   ├── Makefile                 # 'make gls', 'make clean'
│   ├── logs/                    # GLS compilation and run logs
│   ├── reports/                 # GLS verification results
│   └── work/                    # GLS simulation artifacts
│
├── starrc/                      # Synopsys StarRC (Parasitic Extraction) Workspace
│   ├── Makefile                 # 'make starrc', 'make clean'
│   ├── config/                  # StarRC setup configuration
│   ├── scripts/                 # Extraction scripts
│   ├── reports/                 # RC extraction summary reports
│   ├── outputs/                 # asic_256.spef
│   └── logs/                    # StarRC logs
│
├── icv/                         # Synopsys IC Validator (Physical Verification) Workspace
│   ├── Makefile                 # 'make icv', 'make drc', 'make lvs', 'make clean'
│   ├── config/                  # ICV rule setup configuration
│   ├── scripts/                 # DRC/LVS scripts
│   ├── reports/                 # DRC and LVS reports
│   └── logs/                    # ICV logs
│
└── Makefile                     # Master Orchestrator Makefile
```

---

## 2. Execution Methods

### Sourcing Environment
Always ensure the EDA environment is active:
```bash
source /home/user17/project_Ultron/source_eda.sh
```

### Option A: Running Individual Tools (Inside their Folders)

You can navigate directly to any tool folder and execute `make`:

```bash
# 1. RTL Simulation
cd /home/user17/project_Ultron/Playstation/thesis_256/digital/sim
make

# 2. Design Compiler Logic Synthesis
cd /home/user17/project_Ultron/Playstation/thesis_256/digital/syn
make synth
make gui           # Open Design Vision GUI

# 3. PrimeTime Static Timing Analysis
cd /home/user17/project_Ultron/Playstation/thesis_256/digital/pt
make sta
make gui           # Open PrimeTime GUI

# 4. TestMAX DFT Scan Insertion
cd /home/user17/project_Ultron/Playstation/thesis_256/digital/dft
make dft

# 5. TestMAX ATPG Pattern Generation
cd /home/user17/project_Ultron/Playstation/thesis_256/digital/atpg
make atpg

# 6. IC Compiler II Place & Route
cd /home/user17/project_Ultron/Playstation/thesis_256/digital/pnr
make pnr           # Runs init -> place -> cts -> route -> finish
make gui           # Open ICC2 Layout GUI

# 7. Post-Layout Gate-Level Simulation (GLS)
cd /home/user17/project_Ultron/Playstation/thesis_256/digital/gls
make gls

# 8. StarRC Parasitic Extraction
cd /home/user17/project_Ultron/Playstation/thesis_256/digital/starrc
make starrc

# 9. IC Validator DRC/LVS
cd /home/user17/project_Ultron/Playstation/thesis_256/digital/icv
make icv
```

### Option B: Master Top Makefile Orchestrator

From `/home/user17/project_Ultron/Playstation/thesis_256/digital`:

```bash
make preflight     # Validate libraries and paths
make sim           # Run simulation in sim/
make synth         # Run synthesis in syn/
make sta           # Run STA in pt/
make dft           # Run DFT in dft/
make atpg          # Run ATPG in atpg/
make pnr           # Run P&R in pnr/
make gls           # Run GLS in gls/
make starrc        # Run extraction in starrc/
make icv           # Run DRC/LVS in icv/
make all           # Run complete end-to-end pipeline
make clean         # Clean all submodules
```
