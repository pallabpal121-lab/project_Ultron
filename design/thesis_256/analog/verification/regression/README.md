# Analog Front-End Regression Automation Flow
**Location**: `analog/verification/regression/`

This flow automates AFE schematic updates, SPICE runs, and checks against specs.

---

## 1. Quick Start

To run the entire verification regression (compiles, runs LTspice standalone models, runs ngspice mixed-signal models, runs all Python checkers):

```bash
cd ~/eda/design/thesis_256/analog/verification/regression
./run_all.sh
```

---

## 2. Generated Outputs

All PASS/FAIL checkers write formal spec reports under:
`analog/verification/reports/`

* **[analog_regression_summary.txt](file:///home/pallab-pal/eda/design/thesis_256/analog/verification/reports/analog_regression_summary.txt)** — Final test suite report card.
* **[verify_onehot_select.rpt](file:///home/pallab-pal/eda/design/thesis_256/analog/verification/reports/verify_onehot_select.rpt)** — Mux selector one-hot overlap report.
* **[verify_mode_control.rpt](file:///home/pallab-pal/eda/design/thesis_256/analog/verification/reports/verify_mode_control.rpt)** — Lane activation mode report.
* **[verify_mux_output.rpt](file:///home/pallab-pal/eda/design/thesis_256/analog/verification/reports/verify_mux_output.rpt)** — Mux signal tracking report.
* **[verify_afe_gain_settling.rpt](file:///home/pallab-pal/eda/design/thesis_256/analog/verification/reports/verify_afe_gain_settling.rpt)** — Op-amp gain, settling, and stability report.
* **[verify_adc_codes.rpt](file:///home/pallab-pal/eda/design/thesis_256/analog/verification/reports/verify_adc_codes.rpt)** — Quantization error report.
* **[verify_power_modes.rpt](file:///home/pallab-pal/eda/design/thesis_256/analog/verification/reports/verify_power_modes.rpt)** — Power budget report.

---

## 3. Failure Interpretation & Debugging

When a verification checker fails:

1. **Check the Detailed Report**:
   Open the corresponding `.rpt` file in `verification/reports/` to read the failing signal names, time stamps, measured values, and expected spec thresholds.
   
2. **Examine the Waveforms**:
   - For standalone models: open `analog/asic_128_pressure_half.raw` or `analog/asic_128_temperature_half.raw` in LTspice to check waveforms at the failing timestamps.
   - For mixed-signal models: check `mixed_signal/simulation_archive/asic_combined_mixed_256.raw` using ngspice or Python plotting scripts (`plot_waveforms.py`).

3. **Debugging Mux Overlap**:
   If `verify_onehot_select` fails, it indicates the gate select counter logic or switch thresholds are causing multiple path switches to be ON simultaneously, leading to cross-conduction. Confirm threshold parameter `Vt` in switch models.
