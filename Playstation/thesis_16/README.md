# Thesis 16: 16-Sensor Reconfigurable Tactile Interface ASIC

End-to-end IC design, verification, physical implementation, analog characterization, and mixed-signal co-simulation flow for `asic` targeting the **SCL 180nm CMOS PDK** (`tsl18fs120` 1.8 V digital standard cells + 3.3 V HV `nhv`/`phv` analog front-end, 4M1L metal stack).

Every domain uses numbered directories and numbered execution wrappers so the engineering progression from setup through signoff is clear and reproducible.

## Architecture Overview

- **Reconfigurable Sensor Topologies**:
  - **Mode 0 (`4x4`)**: 4 parallel lanes scanning 4 sensors each (`sensor_sel[15:0]` as four 4-bit one-hot groups), with both `U2` and `U1` analog channels active.
  - **Mode 1 (`2x8`)**: 2 parallel lanes scanning 8 sensors each onto `U2`, while clamping/isolating `U1` to the ground floor (`<= 64 LSB` / `< 52 mV`).
- **Single-Clock Synchronous Design (`20 MHz` Crystal Oscillator)**:
  - **Root Clock `clk` (`20 MHz`, `50 ns` period)**: Single external clock feeds the entire digital core synchronously (zero CDC crossings).
  - **PWM Actuators**: Driven directly at `20 MHz` (`20 MHz / 256 = 78.125 kHz` carrier).
  - **Sensor Scanning (`f_sel`)**: `clk` is synchronously prescaled (`20 MHz / 1000 = 20 kHz` base tick) and divided via single-cycle clock-enable pulses (`10 kHz`, `5 kHz`, `2.5 kHz`, `1.25 kHz`).
- **Dual Power Domains**: `VDD = 1.8 V` (digital core `asic`, `274.72 x 270.80 um`) and `VDDA = 3.3 V` (analog front-end `analog_afe`, `170.00 x 130.00 um`), placed in `mixed_signal_top` with a `30.0 um` channel gap and N-well substrate guard ring.

## Repository Structure

```text
thesis_16/
├── Makefile                        # Master build orchestrator (digital + analog + mixed-signal)
├── README.md                       # Repository overview & quick-start guide
├── .gitignore                      # Excludes transient EDA work/, logs/, simv*, and tool dumps
├── digital/                        # Numbered RTL-to-GDSII Digital Flow (00..12)
│   ├── 00_config/                  # design_setup.tcl, power_plan.tcl, asic.upf
│   ├── 00_constraints/             # asic.sdc (20 MHz / 50 ns single clock)
│   ├── 00_dv/                      # Directed testbenches + UVM-1.2 verification environment
│   ├── 00_lib/                     # SCL 180nm .db, Verilog models, and NDM libraries
│   ├── 00_rtl/                     # asic.v RTL source
│   ├── 01_simulation/              # Directed VCS sim + UVM-1.2 + URG coverage
│   ├── 02_lint_cdc/                # VC SpyGlass RTL Lint & CDC checks
│   ├── 03_synthesis/               # Design Compiler logic synthesis
│   ├── 04_dft/                     # TestMAX DFT scan insertion (1 chain, 172 cells)
│   ├── 05_atpg/                    # TestMAX stuck-at ATPG + VCS serial scan verification
│   ├── 06_pnr/                     # IC Compiler II MCMM PnR + GDS/DEF export
│   ├── 07_extraction/              # StarRC StarXtract 3D coupled RC extraction (SS & FF SPEF)
│   ├── 08_sta/                     # PrimeTime multi-corner OCV+SI STA + SDF v3.0 export
│   ├── 09_physical_verification/   # IC Validator 45-rule DRC & 10876-device transistor LVS
│   ├── 10_gls/                     # VCS SDF GLS (SS Max, FF Min, Post-PnR Scan ATPG)
│   ├── 11_reports/                 # Per-stage reports & master final_summary.rpt
│   └── 12_outputs/                 # Signoff GDSII, DEF, netlists, SDC, SPEF, SDF
├── analog/                         # Numbered Analog Front-End HSPICE Flow (00..06)
│   ├── 00_schematics_ltspice/      # System-level LTspice schematics & ADC macro models
│   ├── 00_sensor_data/             # Pressure (p1..p8.txt) & temperature (t1..t8.txt) stimuli
│   ├── 01_opamp_ac/                # Op-amp nominal AC characterization (TT 3.3 V / 25 C)
│   ├── 02_opamp_temp_sweep/        # Temperature sweep (-40 C to +125 C)
│   ├── 03_opamp_pvt/               # Corner sweep (TT 3.3 V / SS 3.0 V / FF 3.6 V)
│   ├── 04_afe_pressure/            # Dual-channel Pressure AFE (2.0x gain, 12-bit ADC)
│   ├── 05_afe_temperature_mux/     # 8-to-2 MUX + Temp AFE + Mode 0/1 U1 isolation
│   └── 06_reports/                 # HSPICE parser & analog_characterization_summary.rpt
└── mixed_signal/                   # Closed-Loop Co-Sim & Full-Chip GDS Integration (00..05)
    ├── 00_scripts/                 # Live VCS <-> HSPICE mixed-signal co-simulation driver
    ├── 00_testbenches/             # tb_control_capture.v & tb_pwm_from_adc.v
    ├── 01_control_capture/         # VCS control trace & 3.3 V SPICE PWL stimuli
    ├── 02_adc_interface/           # Live HSPICE co-sim & 12-bit ADC sample/memory generation
    ├── 03_pwm_closed_loop/         # VCS closed-loop PWM simulation driven by ADC vectors
    ├── 04_analysis/                # Telemetry metrics, mode isolation check & analysis_report.md
    └── 05_chip_gds_integration/    # Non-overlapping mixed_signal_top.gds merge, ICV DRC & viewer
```

## Quick Start

Source the Synopsys EDA environment before running any flow:

```bash
source ../../source_eda.sh
```

Run the entire multi-domain flow or individual domains from the repository root:

```bash
make check         # Verify Synopsys EDA & Python toolchain
make preflight     # Validate SCL 180nm libraries, RTL, SDC, and configs
make all           # Run Digital -> Analog -> Mixed-Signal end-to-end
make digital       # Digital RTL-to-GDSII signoff flow only
make analog        # Analog HSPICE suite only
make mixed-signal  # Closed-loop VCS+HSPICE co-sim + full-chip GDS merge + ICV DRC
make clean-all     # Remove intermediate logs, work DBs, and generated deliverables
```

To inspect both digital (`asic`) and analog (`analog_afe`) blocks together in Synopsys Custom Compiler:

```bash
cd mixed_signal && make view
```

## Primary Signoff Deliverables & Scope

- **Digital Core Summary**: `digital/11_reports/final_summary.rpt`
- **Digital Deliverables**: `digital/12_outputs/asic.gds`, `digital/12_outputs/asic.def`, `digital/12_outputs/asic.v`, `digital/12_outputs/asic.spef`
- **Analog Summary**: `analog/06_reports/analog_characterization_summary.rpt`
- **Mixed-Signal Summary**: `mixed_signal/04_analysis/analysis_report.md` and `mixed_signal/04_analysis/mixed_signal_summary.txt`
- **Merged Chip GDSII**: `mixed_signal/05_chip_gds_integration/mixed_signal_top.gds` (`gds_integration_summary.rpt`)
- **Scope Notes**: Digital verification covers the `69`-pin `asic` core macro (without external I/O pads/ESD ring); `analog_afe` SPICE metrics are pre-layout schematic without analog PEX and its GDS cell uses an abstract macro floorplan envelope; `digital/00_config/asic.upf` captures architectural multi-voltage intent (`tsl18fs120` has `0` MV/UPF cells).
