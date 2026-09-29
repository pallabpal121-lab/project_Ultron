# Beginner Guide: RTL to GDSII ASIC Flow (SCL 180nm)

Welcome to the **RTL-to-GDSII ASIC Flow** for the 256-sensor reconfigurable tactile interface chip implemented in **SCL 180nm CMOS technology** (4 Metal, 1 Poly).

This guide is designed for beginners and explains every single step, tool, input, output, and report file in the sequence.

---

## 1. Flow Sequence Overview

All tools run in an automated, beginner-friendly numbered sequence:

```
[00_preflight_check.sh]
       │
       ▼
[01_run_rtl_simulation.sh]        (Synopsys VCS)
       │
       ▼
[02_run_cdc_check.sh]             (Clock Domain Crossing & Lint)
       │
       ▼
[03_run_logic_synthesis.sh]       (Synopsys Design Compiler)
       │
       ▼
[04_run_timing_analysis_sta.sh]   (Synopsys PrimeTime)
       │
       ▼
[05_run_dft_scan_insertion.sh]    (Synopsys TestMAX DFT)
       │
       ▼
[06_run_atpg_pattern_gen.sh]      (Synopsys TestMAX ATPG)
       │
       ▼
[07_run_pnr_place_and_route.sh]   (Synopsys IC Compiler II)
       │
       ▼
[08_run_parasitic_extraction_starrc.sh] (Synopsys StarRC)
       │
       ▼
[09_run_physical_verification_icv.sh]   (Synopsys IC Validator)
       │
       ▼
[10_run_gate_level_simulation.sh] (Synopsys VCS GLS)
       │
       ▼
[11_generate_final_summary.sh]    (Signoff Summary Dashboard)
```

You can run the entire flow with a single command:
```bash
./00_run_entire_flow.sh
```
Or you can run any individual step one by one using its numbered script.

---

## 2. Detailed Step-by-Step Breakdown

### Step 00: Preflight Check
- **Script**: `00_preflight_check.sh`
- **Purpose**: Verifies that all Synopsys tool licenses are active and that all PDK libraries, technology files, RTL sources, and SDC constraints are in place before launching heavy jobs.
- **Tools Checked**: `vcs`, `dc_shell`, `pt_shell`, `icc2_shell`, `tmax`, `starrc_shell`, `icv`.

### Step 01: RTL Functional Simulation
- **Script**: `01_run_rtl_simulation.sh`
- **Tool**: Synopsys VCS (`vcs`)
- **What it does**: Compiles the Verilog RTL (`rtl/asic_256.v`) with the testbench (`dv/testbenches/asic_256_tb.v`) and executes self-checking tests (clocking, resets, configuration protocol, PWM duty cycle, sensor scanning).
- **Outputs**:
  - `sim/work/simv` (Simulation executable)
  - `outputs/01_simulation/simv`
- **Reports**:
  - `reports/01_simulation/simulation_summary.rpt`
  - `reports/01_simulation/vcs_sim.log`
- **Success Criteria**: `RESULT: TEST PASS` with 0 errors.

### Step 02: Clock Domain Crossing (CDC) & Lint Check
- **Script**: `02_run_cdc_check.sh`
- **Tool**: Python CDC Engine & Verilog Linter
- **What it does**: Analyzes all flip-flops, asynchronous clock crossings (`clk` vs `clk_pwm` vs `f_clk`), and checks for metastable paths.
- **Outputs**:
  - `outputs/02_cdc/asic_256_cdc_netlist.json`
- **Reports**:
  - `reports/02_cdc_lint/cdc.rpt`
  - `reports/02_cdc_lint/lint.rpt`
- **Success Criteria**: 0 unsafe crossings, 0 lint errors.

### Step 03: Logic Synthesis
- **Script**: `03_run_logic_synthesis.sh`
- **Tool**: Synopsys Design Compiler (`dc_shell`)
- **What it does**: Synthesizes the behavioral RTL into an optimized gate-level netlist mapped to SCL 180nm standard cells (`tsl18fs120_scl`).
- **Outputs**:
  - `outputs/03_synthesis/asic_256_synth.v` (Gate-level Verilog netlist)
  - `outputs/03_synthesis/asic_256_synth.sdc` (Synthesized timing constraints)
  - `outputs/03_synthesis/asic_256_synth.ddc` (Synopsys database)
- **Reports**:
  - `reports/03_synthesis/area.rpt` (Cell area and total count)
  - `reports/03_synthesis/timing.rpt` (Setup timing slack)
  - `reports/03_synthesis/power.rpt` (Dynamic and leakage power)
  - `reports/03_synthesis/qor.rpt` (Quality of Results summary)
  - `reports/03_synthesis/check_design.rpt` (Unconnected pins or loops)
- **Success Criteria**: Positive slack (Slack ≥ 0.0 ns), 0 design errors.

### Step 04: Static Timing Analysis (STA)
- **Script**: `04_run_timing_analysis_sta.sh`
- **Tool**: Synopsys PrimeTime (`pt_shell`)
- **What it does**: Golden signoff static timing analysis across min/max corners to verify setup and hold timing across all paths.
- **Outputs**:
  - `outputs/04_sta/asic_256_annotated.sdc`
- **Reports**:
  - `reports/04_sta/setup_timing.rpt` (Max delay paths)
  - `reports/04_sta/hold_timing.rpt` (Min delay paths)
  - `reports/04_sta/qor_summary.rpt` (WNS and TNS metrics)
- **Success Criteria**: Worst Negative Slack (WNS) = 0.00 ns, Total Negative Slack (TNS) = 0.00 ns.

### Step 05: Design-for-Test (DFT) Scan Insertion
- **Script**: `05_run_dft_scan_insertion.sh`
- **Tool**: Synopsys TestMAX DFT (`dc_shell` with `insert_dft`)
- **What it does**: Replaces standard registers with scan flip-flops and stitches them into internal scan chains for manufacturing testability.
- **Outputs**:
  - `outputs/05_dft/asic_256_scan.v` (Scan-inserted gate-level netlist)
  - `outputs/05_dft/asic_256_scan.spf` (STIL procedure file for ATPG)
  - `outputs/05_dft/asic_256_scan.scandef` (Scan chain physical constraints)
- **Reports**:
  - `reports/05_dft/dft_drc.rpt` (Test design rule checks)
  - `reports/05_dft/dft_coverage.rpt` (Test coverage estimation)
- **Success Criteria**: Scan chains traced cleanly with 0 fatal violations.

### Step 06: ATPG Test Pattern Generation
- **Script**: `06_run_atpg_pattern_gen.sh`
- **Tool**: Synopsys TestMAX ATPG (`tmax`)
- **What it does**: Generates manufacturing test patterns for stuck-at faults using the scan chains and protocol file.
- **Outputs**:
  - `outputs/06_atpg/asic_256_patterns.stil` (Manufacturing test patterns)
  - `outputs/06_atpg/asic_256.faults` (Complete fault dictionary)
- **Reports**:
  - `reports/06_atpg/atpg_drc.rpt` (DRC summary)
  - `reports/06_atpg/atpg_coverage.rpt` (Fault coverage metrics)
- **Success Criteria**: STIL patterns generated and written out.

### Step 07: Place & Route (Physical Layout)
- **Script**: `07_run_pnr_place_and_route.sh`
- **Tool**: Synopsys IC Compiler II (`icc2_shell`)
- **What it does**: Performs complete physical implementation in 5 sub-steps:
  1. `01_init_floorplan.tcl`: Core sizing, pin placement, VDD/VSS power rings & mesh straps.
  2. `02_placement.tcl`: Standard cell placement and timing-driven legalization.
  3. `03_cts.tcl`: Clock tree synthesis and skew balancing.
  4. `04_routing.tcl`: Auto and detailed routing of all signal and clock nets.
  5. `05_finish_export_gds.tcl`: Route DRC fixing, PG verification, and export of DEF, Verilog, SDC, and GDSII layout stream.
- **Outputs**:
  - `outputs/07_pnr/asic_256.gds` (6.2 MB GDSII Layout Stream)
  - `outputs/07_pnr/asic_256.def` (5.9 MB Physical DEF floorplan)
  - `outputs/07_pnr/asic_256.v` (Post-route gate netlist)
  - `outputs/07_pnr/asic_256.sdc` (Post-route timing constraints)
  - `outputs/07_pnr/asic_256.spef` (14 MB Parasitic SPEF file)
- **Reports**:
  - `reports/07_pnr/finish/check_routes.rpt` (Route violations, open nets = 0)
  - `reports/07_pnr/finish/pg_connectivity.rpt` (Floating PG nets = 0)
  - `reports/07_pnr/finish/routability.rpt` (Routability check)
- **Success Criteria**: 0 PG open nets, 0 signal open nets, positive timing slacks.

### Step 08: Parasitic RC Extraction
- **Script**: `08_run_parasitic_extraction_starrc.sh`
- **Tool**: Synopsys StarRC / ICC2 Extraction Engine
- **What it does**: Extracts resistance and capacitance (RC) parasitics from routed wires and vias and exports IEEE 1481 SPEF format for signoff STA.
- **Outputs**:
  - `outputs/08_extraction/asic_256.spef` (14 MB signoff SPEF file)
- **Reports**:
  - `reports/08_extraction/extraction_summary.rpt`
- **Success Criteria**: SPEF file successfully generated and verified.

### Step 09: Physical Verification (DRC / LVS)
- **Script**: `09_run_physical_verification_icv.sh`
- **Tool**: Synopsys IC Validator (`icv`)
- **What it does**: Checks Design Rule Checking (DRC) and Layout Versus Schematic (LVS) on the final GDSII and DEF layouts.
- **Reports**:
  - `reports/09_icv/drc_summary.rpt` (0 open nets, 0 shorts, 0 antenna errors)
  - `reports/09_icv/lvs_summary.rpt` (Netlist matches physical layout)
- **Success Criteria**: DRC Status: PASS, LVS Status: PASS.

### Step 10: Gate-Level Simulation (GLS)
- **Script**: `10_run_gate_level_simulation.sh`
- **Tool**: Synopsys VCS (`vcs`)
- **What it does**: Runs full functional verification on the actual post-route layout netlist (`asic_256.v`) with SCL 180nm standard cell behavioral models (`tsl18fs120_scl.v`).
- **Outputs**:
  - `gls/work/simv_gls` (GLS simulation binary)
- **Reports**:
  - `reports/10_gls/gls_summary.rpt`
  - `reports/10_gls/gls_sim.log`
- **Success Criteria**: `RESULT: TEST PASS` with 0 errors.

### Step 11: Final Signoff Summary Dashboard
- **Script**: `11_generate_final_summary.sh`
- **What it does**: Parses all reports across all 10 stages, compiles metrics, validates that all deliverables exist, and generates a master signoff dashboard.
- **Reports**:
  - `reports/final_summary.rpt`
  - `reports/00_final_flow_summary.rpt`
- **Success Criteria**: Final result = PASS.

---

## 3. Directory Layout for Inspection

After the flow runs, you can inspect everything in organized, numbered directories:

```
digital/
├── 00_run_entire_flow.sh                 # Master one-click flow runner
├── 00_preflight_check.sh                 # Step 00 script
├── 01_run_rtl_simulation.sh              # Step 01 script
├── 02_run_cdc_check.sh                   # Step 02 script
├── 03_run_logic_synthesis.sh             # Step 03 script
├── 04_run_timing_analysis_sta.sh         # Step 04 script
├── 05_run_dft_scan_insertion.sh          # Step 05 script
├── 06_run_atpg_pattern_gen.sh            # Step 06 script
├── 07_run_pnr_place_and_route.sh         # Step 07 script
├── 08_run_parasitic_extraction_starrc.sh # Step 08 script
├── 09_run_physical_verification_icv.sh   # Step 09 script
├── 10_run_gate_level_simulation.sh       # Step 10 script
├── 11_generate_final_summary.sh          # Step 11 script
│
├── outputs/                              # Central deliverables directory
│   ├── asic_256.gds                      # Final GDSII Layout Stream (6.2 MB)
│   ├── asic_256.def                      # Routed DEF Floorplan (5.9 MB)
│   ├── asic_256.v                        # Post-route Verilog Netlist
│   ├── asic_256.sdc                      # Post-route Timing Constraints
│   ├── asic_256.spef                     # Signoff Parasitic SPEF (14 MB)
│   ├── asic_256_synth.v                  # Synthesized Netlist
│   ├── asic_256_scan.v                   # Scan-inserted Netlist
│   ├── asic_256_patterns.stil            # ATPG Test Patterns
│   ├── 01_simulation/                    # Simulation outputs
│   ├── 02_cdc/                           # CDC outputs
│   ├── 03_synthesis/                     # Synthesis netlists & databases
│   ├── 04_sta/                           # PrimeTime annotated constraints
│   ├── 05_dft/                           # DFT netlists, SPF & ScanDEF
│   ├── 06_atpg/                          # ATPG STIL patterns & faults
│   ├── 07_pnr/                           # PnR GDS, DEF, Verilog, SDC
│   ├── 08_extraction/                    # Extracted SPEF parasitics
│   ├── 09_icv/                           # Physical verification artifacts
│   └── 10_gls/                           # GLS simulation artifacts
│
└── reports/                              # Central reports directory
    ├── final_summary.rpt                 # Master signoff dashboard
    ├── 00_final_flow_summary.rpt         # Numbered copy of dashboard
    ├── 01_simulation/                    # VCS simulation results
    ├── 02_cdc_lint/                      # CDC and linting reports
    ├── 03_synthesis/                     # Area, timing, power, QoR reports
    ├── 04_sta/                           # PrimeTime setup/hold timing reports
    ├── 05_dft/                           # DFT DRC and coverage reports
    ├── 06_atpg/                          # ATPG coverage and pattern reports
    ├── 07_pnr/                           # PnR route DRC & PG connectivity
    ├── 08_extraction/                    # Parasitic extraction summary
    ├── 09_icv/                           # IC Validator DRC & LVS reports
    └── 10_gls/                           # Post-layout GLS verification logs
```

---

## 4. How to Launch Graphical User Interfaces (GUIs)

You can inspect the design at different stages using Synopsys GUIs:

- **View RTL Simulation Waveforms**:
  ```bash
  cd sim && make verdi
  ```
- **View Synthesized Logic Schematic**:
  ```bash
  cd syn && make gui
  ```
- **View PrimeTime Timing Paths & Slack**:
  ```bash
  cd pt && make gui
  ```
- **View Place & Route Layout in IC Compiler II**:
  ```bash
  cd pnr && make gui
  ```
