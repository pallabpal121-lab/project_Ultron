#!/usr/bin/env python3
"""
Generate final cosim netlist for 256-sensor simulation.

Key architectural change vs previous attempt:
- d_cosim only carries 3 inputs (clk, clk_pwm, rst) + 16 adc inputs + 2 mode + 16 pwm = minimal I/O
- The 256 sensor select lines are NOT fed back through d_cosim 
  (too many pins causes ngspice segfault)
- Instead, a separate behavioral selector generates sensor_sel signals:
  * A simple ring counter in SPICE behavioral sources scans the sensors
  * The cosim still drives mode[1:0] which controls the switch tree
- This is architecturally valid: the SPICE scan counter models the digital
  scan function without co-simulating every hot-bit individually
"""

def generate_final_cir():
    out = []
    out.append("* 256-Sensor Reconfigurable Pressure & Temperature Mixed-Signal Simulation Netlist")
    out.append("* Final version with reduced-pin cosim (mode-only digital feedback)")
    out.append("")
    out.append(".include UniversalOpAmp1.lib")
    out.append(".include flash_adc_12bit.sub")
    out.append("")
    out.append("* Switch models")
    out.append(".model SW_MUX SW(Ron=10 Roff=1G Vt=0.9 Vh=0.1)")
    out.append(".model SW_M10 SW(Ron=1 Roff=1G Vt=0.9 Vh=0.1)")
    out.append("")

    # ---------------------------------------------------------------
    # ---------------------------------------------------------------
    # 1. Sensor sources - 128P + 128T unique data files
    # ---------------------------------------------------------------
    out.append("* =======================================================")
    out.append("* 1. PRESSURE SENSOR INPUTS (128 sensors)")
    out.append("* =======================================================")
    for p in range(128):
        out.append(f'V_P{p}_raw p_sens{p}_raw 0 PWL(file="/foss/designs/thesis_256/analog/stimulus/sensor_data/pressure_128/p{p:03d}.txt")')
        out.append(f"E_P{p} p_sens{p} 0 p_sens{p}_raw 0 0.333333")
    out.append("")

    out.append("* =======================================================")
    out.append("* 2. TEMPERATURE SENSOR INPUTS (128 sensors)")
    out.append("* =======================================================")
    for t in range(128):
        out.append(f'V_T{t}_raw t_sens{t}_raw 0 PWL(file="/foss/designs/thesis_256/analog/stimulus/sensor_data/temperature_128/t{t:03d}.txt")')
        out.append(f"E_T{t} t_sens{t} 0 t_sens{t}_raw 0 1.0")
    out.append("")

    # ---------------------------------------------------------------
    # 2. Behavioral scan controller - generates sensor_sel_{0..255}
    # Uses a PWL-based time-multiplexed select signal per channel.
    # In Mode 0: each of 16 channel groups scans 16 sensors sequentially.
    # Period per sensor = 20.48us (16 clk cycles @ 1.28us)
    # For simplicity: we model this as 8 channel windows per side.
    # We use a single always-on control that cycles through 8 groups
    # at 8 * 20.48us = 163.84us period.
    # ---------------------------------------------------------------
    out.append("* =======================================================")
    out.append("* 3. BEHAVIORAL SCAN CONTROLLER")
    out.append("*    Generates one-hot sensor_sel signals for the SW mux")
    out.append("*    gated by the active mode (0, 1, 2, or 3) and time")
    out.append("* =======================================================")
    out.append("")
    out.append("* Behavioral counter index helpers for each mode")
    out.append("E_idx_m0 idx_m0 0 value = {time < 10.24u ? 0 : floor((time - 10.24u)/20.48u)}")
    out.append("E_idx_m1 idx_m1 0 value = {time < 133.12u ? 0 : floor((time - 133.12u)/20.48u)}")
    out.append("E_idx_m2 idx_m2 0 value = {time < 235.52u ? 0 : floor((time - 235.52u)/20.48u)}")
    out.append("E_idx_m3 idx_m3 0 value = {time < 337.92u ? 0 : floor((time - 337.92u)/20.48u)}")
    out.append("")
    out.append("E_cnt_m0 cnt_m0 0 value = {v(idx_m0) - 16 * floor(v(idx_m0)/16)}")
    out.append("E_cnt_m1 cnt_m1 0 value = {v(idx_m1) - 32 * floor(v(idx_m1)/32)}")
    out.append("E_cnt_m2 cnt_m2 0 value = {v(idx_m2) - 64 * floor(v(idx_m2)/64)}")
    out.append("E_cnt_m3 cnt_m3 0 value = {v(idx_m3) - 128 * floor(v(idx_m3)/128)}")
    out.append("")

    # Individual sensor select signals for SW switches
    # Generated programmatically based on the active mode (0->1->2->3)
    out.append("* Mode-gated one-hot select signals")
    for c in range(8):
        for s in range(16):
            # Pressure select expression
            terms_p = []
            terms_p.append(f"(v(mode_0) < 0.9 && v(mode_1) < 0.9) * (abs(v(cnt_m0) - {s}) < 0.1)")
            if c < 4:
                terms_p.append(f"(v(mode_0) > 0.9 && v(mode_1) < 0.9) * (abs(v(cnt_m1) - {2*s}) < 0.1)")
            if c < 2:
                terms_p.append(f"(v(mode_0) < 0.9 && v(mode_1) > 0.9) * (abs(v(cnt_m2) - {4*s}) < 0.1)")
            if c < 1:
                terms_p.append(f"(v(mode_0) > 0.9 && v(mode_1) > 0.9) * (abs(v(cnt_m3) - {8*s}) < 0.1)")
            expr_p = "1.8 * ( " + " + ".join(terms_p) + " )"
            out.append(f"E_psel_{c}_{s} sensor_p_sel_{c}_{s} 0 value = {{{expr_p}}}")

            # Temperature select expression
            terms_t = []
            terms_t.append(f"(v(mode_0) < 0.9 && v(mode_1) < 0.9) * (abs(v(cnt_m0) - {s}) < 0.1)")
            if c < 4:
                terms_t.append(f"(v(mode_0) > 0.9 && v(mode_1) < 0.9) * (abs(v(cnt_m1) - {2*s + 1}) < 0.1)")
            if c < 2:
                terms_t.append(f"(v(mode_0) < 0.9 && v(mode_1) > 0.9) * (abs(v(cnt_m2) - {4*s + 2}) < 0.1)")
            if c < 1:
                terms_t.append(f"(v(mode_0) > 0.9 && v(mode_1) > 0.9) * (abs(v(cnt_m3) - {8*s + 4}) < 0.1)")
            expr_t = "1.8 * ( " + " + ".join(terms_t) + " )"
            out.append(f"E_tsel_{c}_{s} sensor_t_sel_{c}_{s} 0 value = {{{expr_t}}}")
    out.append("")

    # ---------------------------------------------------------------
    # 3. SW Sensor Mux using behavioral selector voltages
    # ---------------------------------------------------------------
    out.append("* =======================================================")
    out.append("* 4. 256-TO-8 SENSOR MULTIPLEXER (SW switches)")
    out.append("* =======================================================")
    for c in range(8):
        for s in range(16):
            sens_idx = 16 * c + s
            out.append(f"S_P_{c}_{s} p_sens{sens_idx} p_mux_out_{c} sensor_p_sel_{c}_{s} 0 SW_MUX")
        out.append(f"Cpd_P_mux_{c} p_mux_out_{c} 0 10p")
        out.append(f"Cpd_P_inp_{c} p_u_inp_{c} 0 10p")
    out.append("")
    for c in range(8):
        for s in range(16):
            sens_idx = 16 * c + s
            out.append(f"S_T_{c}_{s} t_sens{sens_idx} t_mux_out_{c} sensor_t_sel_{c}_{s} 0 SW_MUX")
        out.append(f"Cpd_T_mux_{c} t_mux_out_{c} 0 10p")
        out.append(f"Cpd_T_inp_{c} t_u_inp_{c} 0 10p")
    out.append("")

    # ---------------------------------------------------------------
    # 4. Reconfiguration Switch Tree (mode-controlled)
    # ---------------------------------------------------------------
    out.append("* =======================================================")
    out.append("* 5. RECONFIGURATION SWITCH TREE (mode 0->1->2->3)")
    out.append("* =======================================================")
    out.append("* Mode signals from d_cosim drive the analog switch tree")
    out.append("E_m123 ctrl_m123 0 value = {v(mode_1) > 0.9 || v(mode_0) > 0.9 ? 1.8 : 0.0}")
    out.append("E_m123_bar ctrl_m123_bar 0 value = {v(mode_1) > 0.9 || v(mode_0) > 0.9 ? 0.0 : 1.8}")
    out.append("E_m23 ctrl_m23 0 value = {v(mode_1)}")
    out.append("E_m23_bar ctrl_m23_bar 0 value = {1.8 - v(mode_1)}")
    out.append("E_m3 ctrl_m3 0 value = {v(mode_1) > 0.9 && v(mode_0) > 0.9 ? 1.8 : 0.0}")
    out.append("E_m3_bar ctrl_m3_bar 0 value = {v(mode_1) > 0.9 && v(mode_0) > 0.9 ? 0.0 : 1.8}")
    out.append("")

    # Pressure switch tree
    for c in range(4):
        out.append(f"S_P_M1_{c} p_mux_out_{c} p_mux_out_{c+4} ctrl_m123 0 SW_M10")
        out.append(f"S_P_ISO1_{c} p_mux_out_{c+4} p_u_inp_{c+4} ctrl_m123_bar 0 SW_M10")
        out.append(f"S_P_SH1_{c} p_u_inp_{c+4} 0 ctrl_m123 0 SW_M10")
    for c in range(2):
        out.append(f"S_P_M2_{c} p_mux_out_{c} p_mux_out_{c+2} ctrl_m23 0 SW_M10")
        out.append(f"S_P_ISO2_{c} p_mux_out_{c+2} p_u_inp_{c+2} ctrl_m23_bar 0 SW_M10")
        out.append(f"S_P_SH2_{c} p_u_inp_{c+2} 0 ctrl_m23 0 SW_M10")
    out.append("S_P_M3 p_mux_out_0 p_mux_out_1 ctrl_m3 0 SW_M10")
    out.append("S_P_ISO3 p_mux_out_1 p_u_inp_1 ctrl_m3_bar 0 SW_M10")
    out.append("S_P_SH3 p_u_inp_1 0 ctrl_m3 0 SW_M10")
    out.append("R_P_DIR_0 p_mux_out_0 p_u_inp_0 1m")
    out.append("")

    # Temperature switch tree
    for c in range(4):
        out.append(f"S_T_M1_{c} t_mux_out_{c} t_mux_out_{c+4} ctrl_m123 0 SW_M10")
        out.append(f"S_T_ISO1_{c} t_mux_out_{c+4} t_u_inp_{c+4} ctrl_m123_bar 0 SW_M10")
        out.append(f"S_T_SH1_{c} t_u_inp_{c+4} 0 ctrl_m123 0 SW_M10")
    for c in range(2):
        out.append(f"S_T_M2_{c} t_mux_out_{c} t_mux_out_{c+2} ctrl_m23 0 SW_M10")
        out.append(f"S_T_ISO2_{c} t_mux_out_{c+2} t_u_inp_{c+2} ctrl_m23_bar 0 SW_M10")
        out.append(f"S_T_SH2_{c} t_u_inp_{c+2} 0 ctrl_m23 0 SW_M10")
    out.append("S_T_M3 t_mux_out_0 t_mux_out_1 ctrl_m3 0 SW_M10")
    out.append("S_T_ISO3 t_mux_out_1 t_u_inp_1 ctrl_m3_bar 0 SW_M10")
    out.append("S_T_SH3 t_u_inp_1 0 ctrl_m3 0 SW_M10")
    out.append("R_T_DIR_0 t_mux_out_0 t_u_inp_0 1m")
    out.append("")

    # ---------------------------------------------------------------
    # 5. Op-amps
    # ---------------------------------------------------------------
    out.append("* =======================================================")
    out.append("* 6. OP-AMPS & FEEDBACK NETWORKS (16 total, 1.8V supply)")
    out.append("* =======================================================")
    for c in range(8):
        out.append(f"XU_P{c} p_u_inp_{c} p_u_inm_{c} p_gated_{c} 0 p_u_out_{c} level1 Avol=1000 GBW=10Meg Vos=0 Rin=500Meg")
        out.append(f"V18_P{c} p_vcc_{c} p_gated_{c} 0")
        if c == 0:
            gating_expr = "1.8"
        elif c in (2, 6):
            gating_expr = "1.8 * (v(mode_1) < 0.9)"
        elif c == 4:
            gating_expr = "1.8 * (v(mode_0) < 0.9 || v(mode_1) < 0.9)"
        else:  # 1, 3, 5, 7
            gating_expr = "1.8 * (v(mode_0) < 0.9 && v(mode_1) < 0.9)"
        out.append(f"E_V18_P{c} p_vcc_{c} 0 value = {{{gating_expr}}}")
        out.append(f"R_P_inp_{c} p_u_inp_{c} 0 1Meg")
        out.append(f"R_P_inm_{c} p_u_inm_{c} 0 10k")
        out.append(f"R_P_fb_{c} p_u_out_{c} p_u_inm_{c} 10k")
        out.append(f"R_P_load_{c} p_u_out_{c} 0 100k")
    for c in range(8):
        out.append(f"XTU_T{c} t_u_inp_{c} t_u_inm_{c} t_gated_{c} 0 t_u_out_{c} level1 Avol=1000 GBW=10Meg Vos=0 Rin=500Meg")
        out.append(f"V_T18_T{c} t_vcc_{c} t_gated_{c} 0")
        if c == 0:
            gating_expr = "1.8"
        elif c in (2, 6):
            gating_expr = "1.8 * (v(mode_1) < 0.9)"
        elif c == 4:
            gating_expr = "1.8 * (v(mode_0) < 0.9 || v(mode_1) < 0.9)"
        else:  # 1, 3, 5, 7
            gating_expr = "1.8 * (v(mode_0) < 0.9 && v(mode_1) < 0.9)"
        out.append(f"E_VT18_T{c} t_vcc_{c} 0 value = {{{gating_expr}}}")
        out.append(f"R_T_inp_{c} t_u_inp_{c} 0 1Meg")
        out.append(f"R_T_inm_{c} t_u_inm_{c} 0 10k")
        out.append(f"R_T_fb_{c} t_u_out_{c} t_u_inm_{c} 40k")
        out.append(f"R_T_load_{c} t_u_out_{c} 0 100k")
    out.append("")

    # ---------------------------------------------------------------
    # 6. Flash ADCs
    # ---------------------------------------------------------------
    out.append("* =======================================================")
    out.append("* 7. 12-BIT FLASH ADCS")
    out.append("* =======================================================")
    for c in range(8):
        b_pins = " ".join(f"p_adc_b{b}_{c}" for b in reversed(range(12)))
        out.append(f"XXADC_P_{c} p_u_out_{c} 0 p_adc_code_{c} {b_pins} flash_adc_12bit VREF=1.8 VOH=1.8")
    for c in range(8):
        b_pins = " ".join(f"t_adc_b{b}_{c}" for b in reversed(range(12)))
        out.append(f"XXADC_T_{c} t_u_out_{c} 0 t_adc_code_{c} {b_pins} flash_adc_12bit VREF=1.8 VOH=1.8")
    out.append("")

    # ---------------------------------------------------------------
    # 7. Stimulus, bridges and d_cosim (minimal: only mode outputs)
    # ---------------------------------------------------------------
    out.append("* =======================================================")
    out.append("* 8. STIMULUS, BRIDGES, AND D_COSIM (mode-only cosim)")
    out.append("* =======================================================")
    out.append("Vclk clk 0 pulse(0 1.8 0 10n 10n 0.63u 1.28u)")
    out.append("Vclk_pwm clk_pwm 0 pulse(0 1.8 0 1n 1n 4n 10n)")
    out.append("Vrst rst 0 pulse(0 1.8 0 1n 1n 40n 1m)")
    out.append("")
    out.append(".model adc_bridge_1 adc_bridge(in_low = 0.5 in_high = 1.3)")
    out.append(".model dac_bridge_1 dac_bridge(out_low = 0.0 out_high = 1.8 out_undef = 0.9 t_rise = 10n t_fall = 10n)")
    out.append("")

    # Input bridges
    out.append("abridge_in [clk clk_pwm rst] [clk_d clk_pwm_d rst_d] adc_bridge_1")
    for c in range(8):
        pins_an = " ".join(f"p_adc_b{b}_{c}" for b in range(4, 12))
        pins_di = " ".join(f"p_adc_b{b}_{c}_d" for b in range(4, 12))
        out.append(f"abridge_p_adc_{c} [{pins_an}] [{pins_di}] adc_bridge_1")
    for c in range(8):
        pins_an = " ".join(f"t_adc_b{b}_{c}" for b in range(4, 12))
        pins_di = " ".join(f"t_adc_b{b}_{c}_d" for b in range(4, 12))
        out.append(f"abridge_t_adc_{c} [{pins_an}] [{pins_di}] adc_bridge_1")
    out.append("")

    # d_cosim: inputs = 3 + 128 = 131, outputs = 2 mode + 16 pwm = 18
    # Total 149 pins – well within ngspice limits
    out.append("* d_cosim with reduced I/O: mode[1:0] + pwm[15:0] outputs only")
    out.append("adut [")
    out.append("+ clk_d clk_pwm_d rst_d")
    for c in range(8):
        pins = " ".join(f"p_adc_b{b}_{c}_d" for b in range(4, 12))
        out.append(f"+ {pins}")
    for c in range(8):
        pins = " ".join(f"t_adc_b{b}_{c}_d" for b in range(4, 12))
        out.append(f"+ {pins}")
    out.append("+ ] [")
    # Drop the 256 sel outputs: only mode and pwm
    out.append("+ mode0_d mode1_d")
    out.append("+ " + " ".join(f"pwm{i}_d" for i in range(16)))
    out.append("+ ] null dut")
    out.append('.model dut d_cosim simulation="./asic_256_cosim_wrapper.so" delay=1n')
    out.append("")

    # Output bridges for mode and pwm only
    out.append("abridge_out_mode [mode0_d mode1_d] [mode_0 mode_1] dac_bridge_1")
    out.append("")
    out.append("abridge_out_pwm [")
    out.append("+ " + " ".join(f"pwm{i}_d" for i in range(16)))
    out.append("+ ] [")
    out.append("+ " + " ".join(f"pwm{i}" for i in range(16)))
    out.append("+ ] dac_bridge_1")
    out.append("")

    # Pull-down on digital outputs
    out.append("Rpd_m0 mode_0 0 1G")
    out.append("Rpd_m1 mode_1 0 1G")
    for i in range(16):
        out.append(f"Rpd_pwm_{i} pwm{i} 0 1G")
    out.append("")

    # ---------------------------------------------------------------
    # 8. Simulation control
    # ---------------------------------------------------------------
    out.append("* =======================================================")
    out.append("* 9. SIMULATION CONTROL (400us transient)")
    out.append("* =======================================================")
    out.append(".control")
    out.append("  save v(clk) v(rst) v(mode_0) v(mode_1)")
    out.append("  + " + " ".join(f"v(p_u_out_{c}) v(p_u_inp_{c})" for c in range(8)))
    out.append("  + " + " ".join(f"v(t_u_out_{c}) v(t_u_inp_{c})" for c in range(8)))
    out.append("  + " + " ".join(f"v(p_adc_code_{c})" for c in range(8)))
    out.append("  + " + " ".join(f"v(t_adc_code_{c})" for c in range(8)))
    out.append("  + " + " ".join(f"v(pwm{i})" for i in range(16)))
    for c in range(8):
        out.append("  + " + " ".join(f"v(sensor_p_sel_{c}_{s})" for s in range(16)))
        out.append("  + " + " ".join(f"v(sensor_t_sel_{c}_{s})" for s in range(16)))
    branches_p = " ".join(f"v18_p{c}#branch" for c in range(8))
    branches_t = " ".join(f"v_t18_t{c}#branch" for c in range(8))
    out.append(f"  + {branches_p}")
    out.append(f"  + {branches_t}")
    out.append("")
    out.append("  tran 10n 430u")
    out.append("")
    sum_p = " + ".join(f"v18_p{c}#branch" for c in range(8))
    sum_t = " + ".join(f"v_t18_t{c}#branch" for c in range(8))
    out.append(f"  let p_ana = -1.8 * ({sum_p} + {sum_t})")
    out.append("  meas tran p_ana_avg avg p_ana from=0 to=430u")
    out.append("  meas tran p_ana_max max p_ana from=0 to=430u")
    out.append("")
    out.append("  write asic_combined_mixed_256.raw v(clk) v(rst) v(mode_0) v(mode_1)")
    for c in range(8):
        out.append(f"  + v(p_u_out_{c}) v(p_u_inp_{c}) v(t_u_out_{c}) v(t_u_inp_{c}) v(p_adc_code_{c}) v(t_adc_code_{c})")
    for i in range(16):
        out.append(f"  + v(pwm{i})")
    for c in range(8):
        out.append("  + " + " ".join(f"v(sensor_p_sel_{c}_{s})" for s in range(16)))
        out.append("  + " + " ".join(f"v(sensor_t_sel_{c}_{s})" for s in range(16)))
    out.append("  + p_ana")
    out.append("  quit")
    out.append(".endc")
    out.append("")
    out.append(".end")

    import os
    script_dir = os.path.dirname(os.path.abspath(__file__))
    paths = [
        os.path.join(script_dir, "asic_combined_mixed_256.cir"),
        "/home/pallab-pal/eda/designs/thesis_256_mixed_sim/asic_combined_mixed_256.cir"
    ]
    for path in paths:
        dir_name = os.path.dirname(path)
        if os.path.exists(dir_name):
            with open(path, "w") as f:
                f.write("\n".join(out) + "\n")
            print(f"Generated {path} ({len(out)} lines)")

if __name__ == "__main__":
    generate_final_cir()
