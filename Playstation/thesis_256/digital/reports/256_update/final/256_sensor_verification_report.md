# 256-Sensor Verification Report

This report presents the functional simulation verification evidence for the proposed 256-sensor reconfigurable artificial skin controller configurations.

## Project Environment & Metadata

- **Project Path:** `/home/pallab-pal/eda/design/thesis_256/digital`
- **Git Commit:** `e934707fcddc65033aa9a8f0aa1fb64b9e709404`
- **Git Status:**
```text
M ../analog/schematics/asic_128_generated_base.asc
 M ../analog/schematics/asic_128_pressure_half.asc
 M ../analog/schematics/asic_128_temperature_half.asc
 M ../analog/scripts/build_128_base_schematic.py
 M ../analog/scripts/verify_128_select_control.py
 M ../analog/verification/scripts/raw_parser.py
 M ../analog/verification/scripts/verify_afe_gain_settling.py
 M ../analog/verification/scripts/verify_mux_output.py
 M ../analog/verification/scripts/verify_power_modes.py
 M ../analog/verification/specs/analog_specs.yaml
 M Makefile
 M README.md
 M dv/agent/asic_config_agent/asic_config_monitor.sv
 M dv/agent/asic_config_agent/asic_config_seq.sv
 M dv/agent/asic_config_agent/asic_config_seq_item.sv
 M dv/agent/asic_data_agent/asic_data_monitor.sv
 M dv/agent/asic_data_agent/asic_data_seq.sv
 M dv/agent/asic_data_agent/asic_data_seq_item.sv
 M dv/env/asic_scoreboard.sv
 M dv/seq/asic_virtual_seq.sv
 M dv/testbenches/asic_256_tb.v
RM rtl/env.sh -> env.sh
R  rtl/design/asic_256.v -> rtl/asic_256.v
 D rtl/cdc_netlist.json
R  rtl/analyze_vcd_power.py -> scripts/analyze_vcd_power.py
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel016.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel017.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel018.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel019.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel020.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel021.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel022.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel023.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel024.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel025.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel026.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel027.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel028.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel029.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel030.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel031.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel032.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel033.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel034.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel035.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel036.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel037.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel038.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel039.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel040.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel041.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel042.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel043.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel044.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel045.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel046.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel047.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel048.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel049.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel050.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel051.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel052.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel053.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel054.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel055.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel056.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel057.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel058.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel059.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel060.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel061.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel062.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel063.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel064.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel065.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel066.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel067.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel068.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel069.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel070.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel071.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel072.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel073.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel074.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel075.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel076.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel077.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel078.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel079.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel080.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel081.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel082.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel083.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel084.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel085.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel086.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel087.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel088.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel089.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel090.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel091.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel092.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel093.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel094.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel095.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel096.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel097.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel098.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel099.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel100.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel101.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel102.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel103.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel104.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel105.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel106.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel107.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel108.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel109.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel110.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel111.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel112.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel113.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel114.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel115.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel116.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel117.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel118.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel119.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel120.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel121.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel122.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel123.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel124.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel125.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel126.txt
 M ../mixed_signal/mixed_signal_flow/generated/control_128_mode/sel127.txt
 M ../mixed_signal/simulation_archive/UniversalOpAmp1.lib
 M ../mixed_signal/simulation_archive/asic_combined_mixed_256.cir
 M ../mixed_signal/simulation_archive/gen_final_256.py
 M ../../../documents/final_documents/IEEE_Research_Paper.pdf
 M ../../../documents/final_documents/my_thesis.pdf
 M ../../../documents/final_documents/thesis_ppt.pdf
 M ../../../documents/latex_source_and_build/IEEE_Research_Paper.pdf
 M ../../../documents/latex_source_and_build/my_thesis_build.tex
 M ../../../documents/latex_source_and_build/thesis_latex_code.txt
?? scripts/generate_256_report.py
```

## Tool Versions (Linux Open-Source Flow)

- **Icarus Verilog:** `Icarus Verilog version 12.0 (stable) ()`
- **vvp (Verilog Runtime):** `Icarus Verilog runtime version 12.0 (stable) ()`
- **Yosys (Synthesis Check):** `Yosys 0.52 (git sha1 fee39a3284c90249e1d9684cf6944ffbbcbb8f90)`
- **GTKWave (Waveform Viewer):** `GTKWave Analyzer v3.3.126 (w)1999-2026 BSI`

## Verification Configuration

- **RTL Files Used:** `rtl/asic_256.v`
- **Testbench File Used:** `dv/testbenches/asic_256_tb.v`
- **Simulation Waveform Path:** `reports/256_update/final/256_wave.vcd`
- **Verification Commands Executed:**
  1. `make lint-256`
  2. `make sim-256`

## Verification Summary

- **Total Assertions Checked:** `1486`
- **Failed Checks:** `0`
- **Overall Result:** **`PASS`**

### Mode-Wise Verification Table

| Configuration | Description | Active Channels | Active Sensors/Channel | Observed Coverage | Status |
|---|---|---|---|---|---|
| **M0** | 16 Channels × 16 Sensors | 16 | 16 | `256/256 (100.00%)` | PASS |
| **M1** | 8 Channels × 32 Sensors | 8 | 32 | `256/256 (100.00%)` | PASS |
| **M2** | 4 Channels × 64 Sensors | 4 | 64 | `256/256 (100.00%)` | PASS |
| **M3** | 2 Channels × 128 Sensors | 2 | 128 | `256/256 (100.00%)` | PASS |

## Distinct Scope Boundaries (Important for Thesis)

- **16-Sensor System:** Previously fully validated through physical FPGA layout and Vivado/XSim simulation, including hardware measurement logs.
- **256-Sensor System:** Evaluated solely via the **open-source Linux-based RTL functional simulation flow** presented here. This validates the logical architecture, parameterized divider counters, active channel multiplexing, and masking. No physical layout synthesis, routed timing, or FPGA gate-level deployment has been performed for the 256-sensor system.

## Known Limitations

1. **Gate-Level/Physical Timing:** The 256-sensor verification is restricted to register-transfer-level (RTL) functional simulation. Physical placement, routing delay, and layout power consumption comparison using real switching activity remain future extensions.
2. **Clock Multipliers:** The design uses clock division from a master 20 kHz clock to drive lane-specific scanning rates. Clock multiplication was not synthesized or physically mapped.

## Honest Conclusion

The parameterized 256-sensor controller architecture is logically complete and functionally correct at the RTL level. All four configurations (16x16, 8x32, 4x64, 2x128) successfully scan the entire 256-sensor matrix with zero protocol violations, correct active/inactive channel masking, and reset-safe execution.
