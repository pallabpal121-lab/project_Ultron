# Thesis 16: 16-Sensor Reconfigurable Tactile Interface ASIC

End-to-end digital RTL-to-GDSII core implementation, pre-layout analog HSPICE characterization, and mixed-signal verification/integration flow for `asic` targeting the **SCL 180nm CMOS PDK** (`tsl18fs120` 1.8 V digital standard cells + 3.3 V HV `nhv`/`phv`/`res2t` analog front-end, 4M1L metal stack).

> [!IMPORTANT]
> **Signoff Scope & Current Blockers (Verified against current logs)**
> - **Digital Signoff (`digital/11_reports/final_summary.rpt`)**: Overall verdict is currently **FAIL / BLOCKED** because **VC SpyGlass RTL Lint (`02_lint_cdc`)** could not execute (`py_exec` helper binary missing in the host VC SpyGlass install; `RTLCheckerSummary` fatal). CDC (`0` errors, `1` clock domain), Synthesis, DFT, ATPG, PnR, StarRC, PrimeTime MCMM STA, ICV DRC/LVS, and VCS SDF GLS all passed on the `69`-pin `asic` digital core macro.
> - **Single-Rail Power Implementation**: The digital core is implemented as a single-rail `1.8 V` (`VDD`/`VSS`) block. `digital/00_config/asic.upf` is architectural intent only and is **not** loaded by Synthesis, DFT, PnR, STA, or GLS (`tsl18fs120` has `0` MV/power-management cells: no level shifters, isolation cells, power switches, or retention flops).
> - **Analog & Mixed-Signal Scope**: Analog HSPICE runs are pre-layout schematic simulations using behavioral `E_adc` voltage-source ADC equations (no analog layout/PEX). Behavioral UVM (`make uvm-afe`) and RTL (`make behavioral`) paths use a functional SV model (`afe_adc_behavioral_model.sv`), NOT simultaneous AMS/SPICE solving. `mixed_signal_top.gds` merges the routed `asic` GDS with an **abstract** `analog_afe` macro floorplan stub (ICV 45-rule DRC clean; no full-chip LVS or I/O pad ring).

---

## Architecture Overview

- **Reconfigurable Sensor Topologies (`digital/00_rtl/asic.v`)**:
  - **Mode 0 (`4x4`)**: 4 parallel lanes scanning 4 sensors each (`sensor_sel[15:0]` as four 4-bit one-hot groups), with both `U2` and `U1` analog channels active.
  - **Mode 1 (`2x8`)**: 2 parallel lanes scanning 8 sensors each onto `U2`, while shunting/isolating `U1` to ground (`<= 64 LSB` / `< 52 mV`).
- **Single-Clock Synchronous Design (`20 MHz` Crystal Oscillator)**:
  - **Root Clock `clk` (`20 MHz`, `50 ns` period)**: Single external clock feeds all digital flip-flops synchronously (`0` CDC crossings), driving `actuator_pwm_gen` directly (`78.125 kHz` PWM carrier) and prescaling (`20 MHz / 1000 = 20 kHz`) single-cycle `f_sel` enable pulses (`10`, `5`, `2.5`, `1.25 kHz`).
- **Planned Dual-Domain Floorplan (Not Yet MV-Implemented)**:
  - `asic` digital core (`274.72 x 270.80 um`, `1.8 V` `VDD`) + `analog_afe` abstract macro stub (`170.00 x 130.00 um`, `3.3 V` `VDDA`), separated by a `30.0 um` channel gap and N-Well guard ring in `mixed_signal_top.gds`.

---

## End-to-End Flow Architecture

The repository contains three distinct, explicitly bounded flows (plus supplemental behavioral simulation wrappers):

```mermaid
flowchart TB
    subgraph DIG["1. Digital RTL-to-GDSII Flow (digital/00..12, 1.8V Single-Rail Core Macro)"]
        direction TB
        RTL["00_rtl/asic.v + 00_constraints/asic.sdc"] --> SIM["01a/b: VCS Directed + Pure Digital UVM (top.sv + asic_if)"]
        RTL --> LINT["02: VC SpyGlass Lint (BLOCKED: py_exec missing) + CDC (PASS)"]
        RTL --> SYN["03: DC Synth Baseline -> asic_synth.v (743 cells)"]
        RTL --> DFT["04: TestMAX DFT compile -scan -> asic_scan.v (1 chain, 172 FFs)"]
        DFT --> ATPG["05: TestMAX ATPG + VCS Serial Sim (43 patterns, 99.94%)"]
        DFT --> PNR["06: ICC2 MCMM PnR (implements asic_scan.v + scandef)"]
        PNR --> EXT["07: StarRC 3D Coupled RC Extraction (SS & FF SPEF)"]
        EXT --> STA["08: PrimeTime OCV+SI MCMM STA + SDF v3.0"]
        PNR --> PV["09: ICV 45-Rule DRC + Transistor LVS (10876 devs, 69 ports)"]
        STA --> GLS["10: VCS SDF GLS (SS Max, FF Min, Post-PnR Scan 52 patterns)"]
        SIM --> SUM["11: Signoff Summary Dashboard -> final_summary.rpt (FAIL/BLOCKED)"]
        LINT --> SUM
        SYN --> SUM
        ATPG --> SUM
        PV --> SUM
        GLS --> SUM
    end

    subgraph ANA["2. Analog Pre-Layout HSPICE Flow (analog/00..06, 3.3V HV & 1.8V/3.3V Shifters)"]
        direction TB
        SPICE["01..03: Op-Amp AC / Temp / PVT (TT, SS, FF)"] --> AFE["04..05: Pressure (2x) & Temp MUX (10x) + E_adc VOL"]
        AFE --> LS["05b: 1.8V <-> 3.3V Boundary Level Shifters (n18/p18 + nhv/phv)"]
        LS --> ANRPT["06: HSPICE Parser -> analog_characterization_summary.rpt"]
    end

    subgraph MS["3. Mixed-Signal Flows (mixed_signal/ & Supplemental Behavioral)"]
        direction TB
        CTRL["01: VCS tb_control_capture -> 3.3V PWL files"] --> HS["02: HSPICE ms_afe_cosim.sp -> Python 12-bit adc_samples.mem"]
        HS --> PWM["03: VCS tb_pwm_from_adc -> pwm_output.csv"]
        PWM --> ANA_RPT["04: Telemetry Analysis -> analysis_report.md"]
        BEH["Behavioral Model (afe_adc_behavioral_model.sv)"] --> BEH_UVM["digital make uvm-afe (top_afe + UVM sequence injection)"]
        BEH --> BEH_RTL["mixed_signal make behavioral (tb_asic_behavioral_afe)"]
        PNR --> GDS["05: Merge asic.gds + Abstract analog_afe Stub -> ICV 45-Rule DRC"]
    end
```

---

## Repository Structure

```text
thesis_16/
├── Makefile                        # Top-level orchestrator (check, preflight, digital, analog, mixed-signal, verify)
├── README.md                       # Repository entry point, quick start, flow diagram, and scope
├── .gitignore                      # Ignores transient work/, logs/, tool DBs, waveforms, and crash dumps
├── docs/
│   └── architecture_and_signoff.md # Detailed stage inventory, UPF/DFT/PD audit, and migration plan
├── tests/
│   └── verify_repo_integrity.py    # Automated repo/path/summary-hardening verification tests
├── digital/                        # Numbered RTL-to-GDSII Digital Flow (00..12)
│   ├── Makefile                    # Digital flow orchestrator + uvm-afe target
│   ├── README.md                   # Digital flow stages, DFT/PnR hand-off, and simulation notes
│   ├── 00_config/                  # design_setup.tcl, power_plan.tcl, asic.upf (intent only)
│   ├── 00_constraints/             # asic.sdc (20 MHz / 50 ns single clock)
│   ├── 00_dv/                      # Directed testbenches, pure digital UVM (top.sv) & AFE wrapper (top_afe.sv)
│   ├── 00_lib/                     # SCL 180nm .db, Verilog models, and NDM libraries
│   ├── 00_rtl/                     # asic.v RTL source
│   ├── 01_simulation/              # VCS directed, pure digital UVM (uvm), and behavioral AFE UVM (uvm-afe)
│   ├── 02_lint_cdc/                # VC SpyGlass RTL Lint & CDC (scripts/run_lint_cdc.tcl)
│   ├── 03_synthesis/               # Design Compiler pre-DFT synthesis baseline
│   ├── 04_dft/                     # TestMAX DFT scan insertion (asic_scan.v -> feeds PnR & ATPG)
│   ├── 05_atpg/                    # TestMAX stuck-at ATPG + VCS serial scan verification
│   ├── 06_pnr/                     # IC Compiler II MCMM PnR + GDS/DEF export
│   ├── 07_extraction/              # StarRC StarXtract 3D coupled RC extraction (SS & FF SPEF)
│   ├── 08_sta/                     # PrimeTime multi-corner OCV+SI STA + SDF v3.0 export
│   ├── 09_physical_verification/   # IC Validator 45-rule DRC & 10876-device transistor LVS
│   ├── 10_gls/                     # VCS SDF GLS (SS Max, FF Min, Post-PnR Scan ATPG)
│   ├── 11_reports/                 # Consolidated per-stage reports & final_summary.rpt
│   └── 12_outputs/                 # Consolidated deliverables (asic.gds, asic.def, asic.v, asic.spef, ...)
├── analog/                         # Numbered Analog Front-End HSPICE Flow (00..06)
│   ├── Makefile                    # Analog HSPICE orchestrator
│   ├── README.md                   # Analog flow guide
│   ├── 00_schematics_ltspice/      # Reference LTspice schematics & behavioral flash_adc_12bit models
│   ├── 00_sensor_data/             # Pressure (p1..p8.txt) & temperature (t1..t8.txt) stimuli
│   ├── 01_opamp_ac/                # Op-amp nominal AC characterization (TT 3.3 V / 25 C)
│   ├── 02_opamp_temp_sweep/        # Temperature sweep (-40 C to +125 C)
│   ├── 03_opamp_pvt/               # Corner sweep (TT 3.3 V / SS 3.0 V / FF 3.6 V)
│   ├── 04_afe_pressure/            # Dual-channel Pressure AFE (2.0x gain + behavioral E_adc)
│   ├── 05_afe_temperature_mux/     # 8-to-2 MUX + Temp AFE (10.0x) + Mode 0/1 U1 isolation
│   ├── 05b_level_shifter_1v8_3v3/  # Custom SCL180 n18/p18 + nhv/phv 1.8 V <-> 3.3 V level shifters
│   └── 06_reports/                 # HSPICE parser & analog_characterization_summary.rpt
└── mixed_signal/                   # File-Based Co-Sim, Behavioral RTL Wrapper, & Chip GDS Merge (00..05)
    ├── Makefile                    # Mixed-signal orchestrator (sim, behavioral, check-chip-top, check-lp, gds)
    ├── README.md                   # Mixed-signal flow & behavioral abstraction notes
    ├── 00_scripts/                 # Decoupled VCS <-> HSPICE driver (run_mixed_signal_flow.py)
    ├── 00_rtl/                     # Synthesizable chip_top.v, cio250 chip_pad_top.v, analog_afe_bb.v, chip_top.upf
    ├── 00_testbenches/             # tb_control_capture.v, tb_pwm_from_adc.v, afe_adc_behavioral_model.sv, tb_asic_behavioral_afe.sv
    ├── 01_control_capture/         # VCS control trace & 3.3 V SPICE PWL stimuli
    ├── 02_adc_interface/           # Live HSPICE AFE co-sim & 12-bit quantized ADC vectors
    ├── 03_pwm_closed_loop/         # VCS closed-loop PWM simulation & behavioral_pwm.csv
    ├── 04_analysis/                # Telemetry metrics, mode isolation check & analysis_report.md
    └── 05_chip_gds_integration/    # mixed_signal_top.gds merge, ICV 45-rule DRC & Custom Compiler viewer
```

---

## Prerequisites & Setup

- **Tools**: Synopsys VCS (`vcs`, `urg`), VC SpyGlass (`vc_static_shell`), Design Compiler (`dc_shell`), TestMAX (`tmax`, `stil2verilog`), IC Compiler II (`icc2_shell`), StarRC (`StarXtract`, `grdgenxo`), PrimeTime (`pt_shell`), IC Validator (`icv`, `icv_nettran`), HSPICE (`hspice`), Custom Compiler (`custom_compiler`), and Python 3.6+.
- **PDK**: SCL 180nm (`tsl18fs120` digital stdcells, `SCL_4LM.tf` / `TLUPlus`, `ts18sl_scl.lib` HV analog).

Source the repository EDA environment script before running any Make target:

```bash
# From Playstation/thesis_16/
source ../../source_eda.sh

# Or from inside digital/, analog/, or mixed_signal/
source ../../../source_eda.sh
```

---

## Quick Start Commands

Run from `Playstation/thesis_16/` (after `source ../../source_eda.sh`):

```bash
make check         # Verify Synopsys EDA tools & Python availability across all domains
make preflight     # Validate SCL 180nm libraries, RTL, SDC, and configs
make verify        # Run repository integrity & summary-hardening self-tests

make uvm           # Pure digital UVM-1.2 regression + URG coverage (digital/01_simulation)
make uvm-afe       # Behavioral AFE/ADC UVM integration test (supplemental functional check)
make behavioral    # Standalone RTL + behavioral AFE/ADC sim (mixed_signal/)
make check-chip-top # Elaborate chip_top & SCL180 cio250 chip_pad_top (VCS)
make check-lp      # Validate UPF 2.1 & cio250 DB links (VCS -upf, VC LP, DC)

make digital       # Digital RTL-to-GDSII pipeline (stops on Stage 02 Lint block unless CONTINUE_ON_LINT_BLOCKED=1)
make analog        # Analog HSPICE suite (analog/01..06)
make mixed-signal  # Decoupled VCS<->HSPICE co-sim + abstract GDS merge + ICV DRC
make summary       # Regenerate digital/11_reports/final_summary.rpt

make clean         # Remove temporary work/ and logs/ (preserves reports and outputs)
make clean-all     # Remove temporary files AND generated reports/outputs
```

Inspect the merged chip floorplan (`asic` + abstract `analog_afe`) in Custom Compiler:

```bash
make -C mixed_signal view
```

---

## Primary Documentation & Signoff Deliverables

- **Detailed Architecture, UPF, DFT/PD Scope & Migration Plan**: [docs/architecture_and_signoff.md](docs/architecture_and_signoff.md)
- **Domain Guides**: [digital/README.md](digital/README.md), [analog/README.md](analog/README.md), [mixed_signal/README.md](mixed_signal/README.md)
- **Digital Signoff Summary**: [digital/11_reports/final_summary.rpt](digital/11_reports/final_summary.rpt)
- **Digital GDS/Netlist/Parasitics**: `digital/12_outputs/{asic.gds,asic.def,asic.v,asic_lvs.v,asic.sdc,asic.spef,asic_scan.v,asic_patterns.stil}`
- **Analog Characterization Summary**: [analog/06_reports/analog_characterization_summary.rpt](analog/06_reports/analog_characterization_summary.rpt)
- **Mixed-Signal Telemetry & GDS Summary**: [mixed_signal/04_analysis/analysis_report.md](mixed_signal/04_analysis/analysis_report.md), [mixed_signal/04_analysis/mixed_signal_summary.txt](mixed_signal/04_analysis/mixed_signal_summary.txt), and [mixed_signal/05_chip_gds_integration/gds_integration_summary.rpt](mixed_signal/05_chip_gds_integration/gds_integration_summary.rpt)
