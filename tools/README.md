# Commercial Industry-Standard EDA Tools & References Suite

This directory contains production-grade environments, execution scripts, runsets, and templates for **Cadence** and **Synopsys** commercial EDA suites, alongside the **IEEE Verilog-AMS** standard macro library for mixed-signal IC development on **SCL 180nm CMOS**.

---

## 1. Directory Structure

```text
tools/
├── README.md                 # Master tools documentation (this file)
├── cadence/                  # Cadence Commercial EDA Tool Suite
│   ├── virtuoso/             # Virtuoso IC618 (Schematic, ADE Explorer, Layout)
│   ├── spectre/              # Spectre 21.1 (SPICE, Monte Carlo, Corner analysis)
│   ├── incisive_ams/         # Incisive 15.2 (irun / ncsim 64-bit Verilog-AMS)
│   ├── pvs_drc_lvs/          # PVS 22.2 (Physical Verification DRC/LVS)
│   └── quantus_qrc/          # Quantus QRC 21.2 (Parasitic RC Extraction)
├── synopsys/                 # Synopsys Commercial EDA Tool Suite
│   ├── vcs_verdi/            # VCS W-2024.09 & Verdi W-2024.09-1 (RTL/GLS Simulation & Debug)
│   ├── design_compiler/      # Design Compiler W-2024.09-SP1 (Logic Synthesis on SCL 180nm)
│   ├── icc2_pnr/             # IC Compiler II W-2024.09-SP1 (Place & Route / Physical Design)
│   ├── primetime_sta/        # PrimeTime W-2024.09-SP1 (Signoff Static Timing Analysis)
│   ├── testmax_dft/          # TestMAX W-2024.09-SP1 (Scan Insertion & ATPG Pattern Gen)
│   ├── starrc/               # StarRC W-2024.09-SP1 (Golden Parasitic RC Extraction)
│   ├── icv_verification/     # IC Validator W-2024.09-3 (Full-chip Physical DRC/LVS)
│   └── primesim_hspice/      # PrimeSim & HSPICE W-2024.09-2 (Precision Circuit Simulation)
├── verilog_ams/              # IEEE Verilog-AMS Reusable Macro Library & Standards
│   ├── include/              # Standard disciplines.vams and constants.vams headers
│   ├── connect_rules.vams    # 1.8V domain E2L and L2E connect rules
│   ├── mems_pressure_sensor.va # 4-arm piezoresistive pressure transducer model
│   ├── mems_temperature_sensor.va # PTAT thermal sensor model
│   ├── afe_opamp.va          # Parametric AFE instrumentation amplifier
│   ├── analog_mux_16to1.va   # 16:1 analog transmission gate multiplexer
│   ├── sar_adc_12bit.va      # 12-bit SAR ADC mixed-signal model
│   └── dac_12bit.va          # 12-bit DAC model
├── editor_settings/          # VS Code and editor workspace configurations
└── helper_scripts/           # Build automation and helper scripts
```

---

## 2. Supported Tool Suites & Launch Commands

Ensure your environment is loaded first:
```bash
source /home/user17/project_Ultron/source_eda.sh
```

### Cadence Tool Workflows
| Task | Tool | Script / Launcher |
| :--- | :--- | :--- |
| Schematic & Layout | Virtuoso IC618 | `tools/cadence/virtuoso/setup_virtuoso.sh` |
| SPICE & Verilog-A Sim | Spectre 21.1 | `tools/cadence/spectre/run_spectre.sh <tb.scs>` |
| Mixed-Signal Simulation | Incisive AMS 15.2 | `tools/cadence/incisive_ams/run_ams.sh <top>` |
| DRC & LVS Signoff | PVS 22.2 | `tools/cadence/pvs_drc_lvs/run_pvs_drc.sh <gds> <cell>` |
| Parasitic Extraction | Quantus QRC 21.2 | `tools/cadence/quantus_qrc/run_qrc.sh <gds> <cell>` |

### Synopsys Tool Workflows
| Task | Tool | Script / Launcher |
| :--- | :--- | :--- |
| Digital RTL / GLS | VCS W-2024.09 | `tools/synopsys/vcs_verdi/run_vcs.sh` |
| Waveform & FSM Debug | Verdi W-2024.09-1 | `tools/synopsys/vcs_verdi/run_verdi.sh` |
| Logic Synthesis | Design Compiler W-2024.09-SP1 | `tools/synopsys/design_compiler/run_dc.sh` |
| Place & Route (PnR) | IC Compiler II W-2024.09-SP1 | `tools/synopsys/icc2_pnr/run_icc2.sh` |
| Static Timing Analysis | PrimeTime W-2024.09-SP1 | `tools/synopsys/primetime_sta/run_pt.sh` |
| Scan & Test Generation | TestMAX DFT / ATPG | `tools/synopsys/testmax_dft/run_dft.sh` |
| Parasitic Extraction | StarRC W-2024.09-SP1 | `tools/synopsys/starrc/run_starrc.sh` |
| Physical Verification | IC Validator W-2024.09-3 | `tools/synopsys/icv_verification/run_icv.sh` |
| Precision SPICE Sim | HSPICE / PrimeSim W-2024.09-2 | `tools/synopsys/primesim_hspice/run_hspice.sh` |

---

## 3. Verilog-AMS Modeling Standards

All mixed-signal analog models adhere to IEEE 1800-AMS and are compatible with both Cadence Spectre/Incisive and Synopsys VCS-AMS/PrimeSim.
Connect rules `connect_rules.vams` translate logic nets to 1.8V analog nets with transition times of 150 ps, matching SCL 180nm CMOS standard cell drive strengths.
