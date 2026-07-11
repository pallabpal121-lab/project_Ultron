#!/usr/bin/env python3
import sys
import os
import numpy as np
from raw_parser import parse_raw
from spec_loader import load_specs

def verify_power_modes(raw_file):
    specs = load_specs()
    global_max_avg = specs['power']['max_average_power']
    global_max_peak = specs['power']['max_peak_power']
    
    mode_limits = {
        0: specs['power']['mode_limits']['mode_0']['max_avg_power'],
        1: specs['power']['mode_limits']['mode_1']['max_avg_power'],
        2: specs['power']['mode_limits']['mode_2']['max_avg_power'],
        3: specs['power']['mode_limits']['mode_3']['max_avg_power'],
    }
    
    data = parse_raw(raw_file)
    if data is None:
        return False, "Failed to parse raw file"
        
    time = data.get('time')
    if time is None:
        time = data[list(data.keys())[0]]
    time = np.abs(time)
    
    keys = list(data.keys())
    
    # Locate power signal
    p_keys = [k for k in keys if 'p_ana' in k or 'power' in k]
    if not p_keys:
        return False, "Analog power signal (p_ana) not found in raw file"
        
    p_ana_val = np.abs(data[p_keys[0]])
    
    # Locate mode signals
    mode_0 = data.get('mode_0')
    mode_1 = data.get('mode_1')
    if mode_0 is None or mode_1 is None:
        mode_0 = data.get('m0')
        mode_1 = data.get('m1')
        
    if mode_0 is None or mode_1 is None:
        # If no mode signals exist, we treat it as Mode 0 entirely (standalone case)
        mode_val = np.zeros_like(time)
    else:
        mode_val = np.where(mode_0 > 0.9, 1.0, 0.0) + 2.0 * np.where(mode_1 > 0.9, 1.0, 0.0)
        
    overall_pass = True
    report_lines = []
    
    mode_avg_powers = {}
    mode_peak_powers = {}
    
    # 1. Mode-wise Power Verification
    for mode in range(4):
        if mode == 0:
            cond = (mode_val < 0.5)
        elif mode == 1:
            cond = (mode_val > 0.5) & (mode_val < 1.5)
        elif mode == 2:
            cond = (mode_val > 1.5) & (mode_val < 2.5)
        else:
            cond = (mode_val > 2.5)
            
        indices = np.where(cond)[0]
        if len(indices) == 0:
            continue
            
        avg_p = np.mean(p_ana_val[indices])
        peak_p = np.max(p_ana_val[indices])
        
        mode_avg_powers[mode] = avg_p
        mode_peak_powers[mode] = peak_p
        
        limit = mode_limits[mode]
        # In standalone half-circuit mode, the expected power is halved
        is_combined = any(k.startswith('sensor_p_sel_') for k in keys)
        if not is_combined:
            limit = limit / 2.0
            
        mode_pass = (avg_p <= limit)
        if not mode_pass:
            overall_pass = False
            
        status_str = "PASS" if mode_pass else "FAIL"
        report_lines.append(f"Mode {mode} (avg: {avg_p*1e3:.4f} mW, peak: {peak_p*1e3:.4f} mW) against Limit: {limit*1e3:.2f} mW -> {status_str}")
        
    # 2. Check Power Reduction Trend (Scaling correctness)
    # Mode 0 should use more power than Mode 1, which uses more than Mode 2, which uses more than Mode 3
    trend_pass = True
    modes_run = sorted(list(mode_avg_powers.keys()))
    for idx in range(len(modes_run) - 1):
        m_curr = modes_run[idx]
        m_next = modes_run[idx + 1]
        if mode_avg_powers[m_curr] <= mode_avg_powers[m_next]:
            trend_pass = False
            overall_pass = False
            
    trend_status = "PASS" if trend_pass else "FAIL"
    report_lines.append(f"\nPower scaling trend (Mode 0 > Mode 1 > Mode 2 > Mode 3): {trend_status}")
    for idx in range(len(modes_run) - 1):
        m_curr = modes_run[idx]
        m_next = modes_run[idx + 1]
        report_lines.append(f"  Mode {m_curr} ({mode_avg_powers[m_curr]*1e3:.2f} mW) > Mode {m_next} ({mode_avg_powers[m_next]*1e3:.2f} mW): {str(mode_avg_powers[m_curr] > mode_avg_powers[m_next]).upper()}")
        
    # Generate report file
    report_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), "../reports"))
    os.makedirs(report_dir, exist_ok=True)
    report_file = os.path.join(report_dir, "verify_power_modes.rpt")
    
    with open(report_file, "w") as f:
        f.write("===========================================================================\n")
        f.write("                   VERIFICATION REPORT: POWER MODES CHECK\n")
        f.write("===========================================================================\n\n")
        f.write(f"Analyzed raw file: {raw_file}\n")
        f.write(f"Overall Status: {'PASS' if overall_pass else 'FAIL'}\n\n")
        f.write("\n".join(report_lines) + "\n")
        
    print(f"verify_power_modes: {'PASS' if overall_pass else 'FAIL'}")
    return overall_pass, "PASS" if overall_pass else "FAIL"

if __name__ == "__main__":
    raw_file = "asic_combined_mixed_256.raw"
    if len(sys.argv) > 1:
        raw_file = sys.argv[1]
    verify_power_modes(raw_file)
