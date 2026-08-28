#!/usr/bin/env python3
"""
Step 1: Physical 256-Sensor ASIC Netlist Generator
File: sensors/integration_pipeline/step1_generate_physical_netlist.py

Description:
  Generates a full transistor/subcircuit-level SPICE netlist integrating:
    1. 128 MEMS Piezoresistive Pressure Sensor Bridges (P000 to P127)
    2. 128 CMOS Substrate PNP PTAT Temperature Sensors (T000 to T127)
    3. 16-Lane CMOS Transmission-Gate Analog Multiplexer Matrix
    4. 16 Analog Front-End Op-Amp Lanes (8 Pressure @ 2.0x, 8 Temp @ 5.0x)
    5. 16 Parallel 12-Bit SAR ADCs
    6. Digital Mode Control (Mode 0: 16x16, Mode 1: 8x32, Mode 2: 4x64, Mode 3: 2x128)
"""

import os
import sys

def build_integrated_netlist(output_path="sensors/integration_pipeline/integrated_asic_256.cir"):
    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    out = []

    out.append("* ==============================================================================")
    out.append("* Top-Level 256-Sensor Integrated Physical ASIC Simulation Netlist")
    out.append("* 128 Pressure (Piezoresistive) + 128 Temperature (PTAT) + 16 AFE Lanes + 16 ADCs")
    out.append("* ==============================================================================")
    out.append("")
    out.append(".INCLUDE \"../mems_pressure/mems_piezoresistive_bridge.sub\"")
    out.append(".INCLUDE \"../mems_temperature/ptat_bjt_temp_sensor.sub\"")
    out.append(".INCLUDE \"../../analog/models/UniversalOpAmp1.lib\"")
    out.append(".INCLUDE \"../../analog/models/flash_adc_12bit.sub\"")
    out.append("")

    # Switch Models
    out.append("* CMOS Transmission Gate Switch Models")
    out.append(".model SW_MUX SW(Ron=15 Roff=1G Vt=0.9 Vh=0.1)")
    out.append(".model SW_MODE SW(Ron=1  Roff=1G Vt=0.9 Vh=0.1)")
    out.append("")

    # Global Power Supplies & References
    out.append("* ------------------------------------------------------------------------------")
    out.append("* Power Supplies & Master Bias")
    out.append("* ------------------------------------------------------------------------------")
    out.append("V_VDD VDD 0 DC 1.8")
    out.append("V_VSS VSS 0 DC 0.0")
    out.append("V_VREF VREF 0 DC 1.8")
    out.append("")

    # Dynamic Pressure and Temperature Physical Stimuli
    out.append("* ------------------------------------------------------------------------------")
    out.append("* Physical Stimulus: Applied Pressure (0-500 kPa) & Temperature (-40°C to +125°C)")
    out.append("* ------------------------------------------------------------------------------")
    out.append("V_P_ENV P_GLOBAL 0 PULSE(50.0 450.0 0.0 50u 50u 10u 120u)")
    out.append("V_T_ENV T_GLOBAL 0 PULSE(10.0 85.0  0.0 60u 60u 10u 140u)")
    out.append("")

    # 128 Pressure Sensors & 128 Temperature Sensors
    out.append("* ------------------------------------------------------------------------------")
    out.append("* 1. 128 Physical MEMS Pressure Sensor Bridges")
    out.append("* ------------------------------------------------------------------------------")
    for i in range(128):
        # Slightly staggered stimulus per channel to simulate spatial gradient
        scale_p = 0.85 + 0.30 * ((i % 16) / 15.0)
        out.append(f"E_P_{i:03d} P_IN_{i:03d} 0 P_GLOBAL 0 {scale_p:.4f}")
        out.append(f"E_TP_{i:03d} TP_IN_{i:03d} 0 T_GLOBAL 0 1.0")
        out.append(f"X_P_{i:03d} VDD VSS P_IN_{i:03d} TP_IN_{i:03d} VOUT_P_P{i:03d} VOUT_P_N{i:03d} SEN_P_{i:03d} "
                   f"mems_piezoresistive_bridge R0=5000.0 S0=0.00012")
    out.append("")

    out.append("* ------------------------------------------------------------------------------")
    out.append("* 2. 128 Physical CMOS PTAT Temperature Sensors")
    out.append("* ------------------------------------------------------------------------------")
    for i in range(128):
        scale_t = 0.90 + 0.20 * ((i % 16) / 15.0)
        out.append(f"E_T_{i:03d} T_IN_{i:03d} 0 T_GLOBAL 0 {scale_t:.4f}")
        out.append(f"X_T_{i:03d} VDD VSS T_IN_{i:03d} SEN_T_{i:03d} VPTAT_RAW_{i:03d} "
                   f"ptat_bjt_temp_sensor GAIN_STAGE=3.8 V_OFFSET=0.035")
    out.append("")

    # Digital Mode Control Stimuli
    out.append("* ------------------------------------------------------------------------------")
    out.append("* 3. Digital Mode Control Signals (Host Interface)")
    out.append("*    Transitions: Mode 0 (0-40us) -> Mode 1 (40-80us) -> Mode 2 (80-120us) -> Mode 3 (120-160us)")
    out.append("* ------------------------------------------------------------------------------")
    out.append("V_MODE0 MODE_0 0 PWL(0u 0.0  39u 0.0  40u 1.8  79u 1.8  80u 0.0  119u 0.0  120u 1.8  160u 1.8)")
    out.append("V_MODE1 MODE_1 0 PWL(0u 0.0  79u 0.0  80u 1.8  160u 1.8)")
    out.append("")

    # Scan Clock & One-Hot Select Logic
    out.append("* ------------------------------------------------------------------------------")
    out.append("* 4. 16-Lane Analog Multiplexer Matrix & Select Drivers")
    out.append("* ------------------------------------------------------------------------------")
    out.append("E_SCAN_IDX SCAN_IDX 0 VALUE = {floor(time / 2.5u)}")
    out.append("E_SCAN_CNT SCAN_CNT 0 VALUE = {v(SCAN_IDX) - 16 * floor(v(SCAN_IDX) / 16)}")
    out.append("")

    # 16-Lane MUX Network: 8 Pressure Lanes (0..7) + 8 Temperature Lanes (8..15)
    for lane in range(8):
        out.append(f"* --- Pressure Lane {lane} (Muxes SEN_P_{lane*16:03d} .. SEN_P_{lane*16+15:03d}) ---")
        for s in range(16):
            sens_idx = lane * 16 + s
            sel_node = f"SEL_P_{lane}_{s}"
            out.append(f"E_SELP_{lane}_{s} {sel_node} 0 VALUE = {{1.8 * (abs(v(SCAN_CNT) - {s}) < 0.1)}}")
            out.append(f"S_P_{lane}_{s} SEN_P_{sens_idx:03d} AFE_IN_P_{lane} {sel_node} 0 SW_MUX")
        out.append("")

    for lane in range(8):
        out.append(f"* --- Temperature Lane {lane} (Muxes SEN_T_{lane*16:03d} .. SEN_T_{lane*16+15:03d}) ---")
        for s in range(16):
            sens_idx = lane * 16 + s
            sel_node = f"SEL_T_{lane}_{s}"
            out.append(f"E_SELT_{lane}_{s} {sel_node} 0 VALUE = {{1.8 * (abs(v(SCAN_CNT) - {s}) < 0.1)}}")
            out.append(f"S_T_{lane}_{s} SEN_T_{sens_idx:03d} AFE_IN_T_{lane} {sel_node} 0 SW_MUX")
        out.append("")

    # 16 Analog Front-End (AFE) Op-Amp Stages
    out.append("* ------------------------------------------------------------------------------")
    out.append("* 5. 16 Analog Front-End (AFE) Op-Amp Lanes")
    out.append("*    8 Pressure Lanes (Gain = 2.0x) + 8 Temperature Lanes (Gain = 5.0x)")
    out.append("* ------------------------------------------------------------------------------")
    # Pressure AFEs (Non-inverting Gain = 1 + Rfb/Rin = 1 + 10k/10k = 2.00 V/V)
    for p in range(8):
        out.append(f"* Pressure AFE Lane {p}")
        out.append(f"X_OP_P_{p} AFE_IN_P_{p} FB_P_{p} VDD VSS AFE_OUT_P_{p} level1")
        out.append(f"R_FB_P_{p} AFE_OUT_P_{p} FB_P_{p} 10.0k")
        out.append(f"R_IN_P_{p} FB_P_{p} VSS 10.0k")
        out.append(f"C_COMP_P_{p} AFE_OUT_P_{p} FB_P_{p} 2.0p")
        out.append("")

    # Temperature AFEs (Non-inverting Gain = 1 + Rfb/Rin = 1 + 40k/10k = 5.00 V/V)
    for t in range(8):
        out.append(f"* Temperature AFE Lane {t}")
        out.append(f"X_OP_T_{t} AFE_IN_T_{t} FB_T_{t} VDD VSS AFE_OUT_T_{t} level1")
        out.append(f"R_FB_T_{t} AFE_OUT_T_{t} FB_T_{t} 40.0k")
        out.append(f"R_IN_T_{t} FB_T_{t} VSS 10.0k")
        out.append(f"C_COMP_T_{t} AFE_OUT_T_{t} FB_T_{t} 2.0p")
        out.append("")

    # 16 Parallel 12-Bit SAR ADCs
    out.append("* ------------------------------------------------------------------------------")
    out.append("* 6. 16 Parallel 12-Bit Flash / SAR ADC Converters")
    out.append("* ------------------------------------------------------------------------------")
    for p in range(8):
        out.append(f"X_ADC_P_{p} AFE_OUT_P_{p} VSS ADC_CODE_P_{p} "
                   f"DP_{p}_11 DP_{p}_10 DP_{p}_9 DP_{p}_8 DP_{p}_7 DP_{p}_6 DP_{p}_5 DP_{p}_4 DP_{p}_3 DP_{p}_2 DP_{p}_1 DP_{p}_0 "
                   f"flash_adc_12bit")

    for t in range(8):
        out.append(f"X_ADC_T_{t} AFE_OUT_T_{t} VSS ADC_CODE_T_{t} "
                   f"DT_{t}_11 DT_{t}_10 DT_{t}_9 DT_{t}_8 DT_{t}_7 DT_{t}_6 DT_{t}_5 DT_{t}_4 DT_{t}_3 DT_{t}_2 DT_{t}_1 DT_{t}_0 "
                   f"flash_adc_12bit")
    out.append("")

    # Simulation Controls
    out.append("* ------------------------------------------------------------------------------")
    out.append("* 7. Simulation Directives")
    out.append("* ------------------------------------------------------------------------------")
    out.append(".TRAN 0.05u 80.0u 0 0.05u")
    out.append(".PRINT TRAN V(P_GLOBAL) V(T_GLOBAL) V(AFE_IN_P_0) V(AFE_OUT_P_0) V(ADC_CODE_P_0) V(AFE_IN_T_0) V(AFE_OUT_T_0) V(ADC_CODE_T_0)")
    out.append(".END")

    with open(output_path, "w") as f:
        f.write("\n".join(out) + "\n")

    print(f"[SUCCESS] Generated integrated physical ASIC netlist: {output_path}")
    print(f"[INFO] Netlist incorporates all 128 pressure bridges, 128 PTAT thermal diodes, 16 AFE lanes, and 16 ADCs.")

if __name__ == "__main__":
    build_integrated_netlist()
