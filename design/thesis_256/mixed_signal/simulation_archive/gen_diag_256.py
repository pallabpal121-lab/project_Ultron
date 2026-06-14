#!/usr/bin/env python3
"""
Generate a standalone analog-only diagnostic netlist for 256-sensor simulation.
Replaces NMOS transistors with SW switches for the sensor mux.
Uses fixed mode signals (no cosim) for a quick analog check.
"""

out = []
out.append("* 256-Sensor Analog-Only Diagnostic Netlist (no cosim, SW-based mux)")
out.append("")
out.append(".include UniversalOpAmp1.lib")
out.append(".include flash_adc_12bit.sub")
out.append("")

# Sensor sources - unique data files
out.append("* =======================================================")
out.append("* 1. PRESSURE SENSOR INPUTS (SW-based mux, 128 sensors)")
out.append("* =======================================================")
for p in range(128):
    out.append(f"V_P{p}_raw p_sens{p}_raw 0 PWL(file=\"/foss/designs/thesis_256/analog/sensor_data/pressure_128/p{p:03d}.txt\")")
    out.append(f"E_P{p} p_sens{p} 0 p_sens{p}_raw 0 0.333333")
out.append("")

out.append("* =======================================================")
out.append("* 2. TEMPERATURE SENSOR INPUTS (128 sensors)")
out.append("* =======================================================")
for t in range(128):
    out.append(f"V_T{t}_raw t_sens{t}_raw 0 PWL(file=\"/foss/designs/thesis_256/analog/sensor_data/temperature_128/t{t:03d}.txt\")")
    out.append(f"E_T{t} t_sens{t} 0 t_sens{t}_raw 0 1.0")
out.append("")

out.append("* =======================================================")
out.append("* 3. 256-TO-8 SENSOR MUX (SW switches, not MOSFET)")
out.append("* =======================================================")
out.append("* One switch per sensor. ctrl_all is pulsed to simulate scanning.")
out.append("* For analog test: all switches are closed via ctrl_all = 1.8V")
out.append("Vctrl_all ctrl_all 0 1.8")
out.append("")
out.append(".model SW_MUX SW(Ron=10 Roff=1G Vt=0.9 Vh=0.1)")
out.append("")

# SW-based mux: 8 pressure channels, 16 sensors each
for c in range(8):
    for s in range(16):
        sens_idx = 16 * c + s
        out.append(f"S_P_{c}_{s} p_sens{sens_idx} p_mux_out_{c} ctrl_all 0 SW_MUX")
    out.append(f"Cpd_P_mux_{c} p_mux_out_{c} 0 10p")
    out.append(f"Cpd_P_inp_{c} p_u_inp_{c} 0 10p")
    out.append("")

# SW-based mux: 8 temperature channels, 16 sensors each
for c in range(8):
    for s in range(16):
        sens_idx = 16 * c + s
        out.append(f"S_T_{c}_{s} t_sens{sens_idx} t_mux_out_{c} ctrl_all 0 SW_MUX")
    out.append(f"Cpd_T_mux_{c} t_mux_out_{c} 0 10p")
    out.append(f"Cpd_T_inp_{c} t_u_inp_{c} 0 10p")
    out.append("")

out.append("* =======================================================")
out.append("* 4. SIMPLE SWITCH TREE (Mode 0 only for diagnostic)")
out.append("* =======================================================")
out.append("* Direct connections from mux outputs to opamp inputs")
for c in range(8):
    out.append(f"R_P_DIR_{c} p_mux_out_{c} p_u_inp_{c} 1m")
    out.append(f"R_T_DIR_{c} t_mux_out_{c} t_u_inp_{c} 1m")
out.append("")

out.append("* =======================================================")
out.append("* 5. OP-AMPS & FEEDBACK NETWORKS")
out.append("* =======================================================")
for c in range(8):
    out.append(f"XU_P{c} p_u_inp_{c} p_u_inm_{c} p_vcc_{c} 0 p_u_out_{c} level1 Avol=1000 GBW=10Meg Vos=0 Rin=500Meg")
    out.append(f"V18_P{c} p_vcc_{c} 0 1.8")
    out.append(f"R_P_inp_{c} p_u_inp_{c} 0 1Meg")
    out.append(f"R_P_inm_{c} p_u_inm_{c} 0 10k")
    out.append(f"R_P_fb_{c} p_u_out_{c} p_u_inm_{c} 10k")
    out.append(f"R_P_load_{c} p_u_out_{c} 0 100k")

for c in range(8):
    out.append(f"XTU_T{c} t_u_inp_{c} t_u_inm_{c} t_vcc_{c} 0 t_u_out_{c} level1 Avol=1000 GBW=10Meg Vos=0 Rin=500Meg")
    out.append(f"V_T18_T{c} t_vcc_{c} 0 1.8")
    out.append(f"R_T_inp_{c} t_u_inp_{c} 0 1Meg")
    out.append(f"R_T_inm_{c} t_u_inm_{c} 0 10k")
    out.append(f"R_T_fb_{c} t_u_out_{c} t_u_inm_{c} 40k")
    out.append(f"R_T_load_{c} t_u_out_{c} 0 100k")
out.append("")

out.append("* =======================================================")
out.append("* 6. 12-BIT FLASH ADCS")
out.append("* =======================================================")
for c in range(8):
    b_pins = " ".join(f"p_adc_b{b}_{c}" for b in reversed(range(12)))
    out.append(f"XXADC_P_{c} p_u_out_{c} 0 p_adc_code_{c} {b_pins} flash_adc_12bit VREF=1.8 VOH=1.8")
for c in range(8):
    b_pins = " ".join(f"t_adc_b{b}_{c}" for b in reversed(range(12)))
    out.append(f"XXADC_T_{c} t_u_out_{c} 0 t_adc_code_{c} {b_pins} flash_adc_12bit VREF=1.8 VOH=1.8")
out.append("")

out.append("* =======================================================")
out.append("* 7. SIMULATION CONTROL")
out.append("* =======================================================")
out.append(".control")
out.append("  save v(p_u_out_0) v(p_u_out_1) v(p_u_out_2) v(p_u_out_3)")
out.append("  + v(p_u_out_4) v(p_u_out_5) v(p_u_out_6) v(p_u_out_7)")
out.append("  + v(t_u_out_0) v(t_u_out_1) v(t_u_out_2) v(t_u_out_3)")
out.append("  + v(t_u_out_4) v(t_u_out_5) v(t_u_out_6) v(t_u_out_7)")
out.append("  + v(p_adc_code_0) v(t_adc_code_0)")

branches_p = " ".join(f"v18_p{c}#branch" for c in range(8))
branches_t = " ".join(f"v_t18_t{c}#branch" for c in range(8))
out.append(f"  + {branches_p}")
out.append(f"  + {branches_t}")
out.append("")
out.append("  tran 100n 100u")
out.append("")
out.append(f"  let p_ana = -1.8 * ({' + '.join(f'v18_p{c}#branch' for c in range(8))} + {' + '.join(f'v_t18_t{c}#branch' for c in range(8))})")
out.append("  meas tran p_ana_avg avg p_ana from=0 to=100u")
out.append("  meas tran p_ana_max max p_ana from=0 to=100u")
out.append("  echo Average analog power:")
out.append("  print p_ana_avg")
out.append("  echo Peak analog power:")
out.append("  print p_ana_max")
out.append("  write analog_diag_256.raw v(p_u_out_0) v(t_u_out_0) v(p_adc_code_0) v(t_adc_code_0) p_ana")
out.append("  quit")
out.append(".endc")
out.append("")
out.append(".end")

import os
script_dir = os.path.dirname(os.path.abspath(__file__))
paths = [
    os.path.join(script_dir, "analog_diag_256.cir"),
    "/home/pallab-pal/eda/designs/thesis_256_mixed_sim/analog_diag_256.cir"
]
for path in paths:
    dir_name = os.path.dirname(path)
    if os.path.exists(dir_name):
        with open(path, "w") as f:
            f.write("\n".join(out) + "\n")
        print(f"Generated {path} ({len(out)} lines)")
