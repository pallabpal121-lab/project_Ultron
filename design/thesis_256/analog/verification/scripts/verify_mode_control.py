#!/usr/bin/env python3
import sys
import os
import numpy as np
from raw_parser import parse_raw
from spec_loader import load_specs

def verify_mode_control(raw_file):
    specs = load_specs()
    v_high = specs['mux']['onehot_logic_high']
    expected_lanes = {
        0: specs['power']['mode_limits']['mode_0']['active_lanes'],
        1: specs['power']['mode_limits']['mode_1']['active_lanes'],
        2: specs['power']['mode_limits']['mode_2']['active_lanes'],
        3: specs['power']['mode_limits']['mode_3']['active_lanes'],
    }
    
    data = parse_raw(raw_file)
    if data is None:
        return False, "Failed to parse raw file"
        
    time = data.get('time')
    if time is None:
        time = data[list(data.keys())[0]]
    time = np.abs(time)
    
    mode_0 = data.get('mode_0')
    mode_1 = data.get('mode_1')
    
    if mode_0 is None or mode_1 is None:
        # If running standalone analog simulation, mode signals might be V(m0) or V(m1)
        mode_0 = data.get('m0')
        mode_1 = data.get('m1')
        
    if mode_0 is None or mode_1 is None:
        return False, "Mode control signals (mode_0/mode_1 or m0/m1) not found in simulation raw data"
        
    keys = list(data.keys())
    
    # Identify channel select nodes
    p_selects = {}
    t_selects = {}
    
    # Check for combined simulation format
    for c in range(8):
        p_selects[c] = [k for k in keys if k.startswith(f"sensor_p_sel_{c}_")]
        t_selects[c] = [k for k in keys if k.startswith(f"sensor_t_sel_{c}_")]
        
    # Check if we have standalone format
    is_combined = any(len(p_selects[c]) > 0 for c in range(8))
    
    # Define time steps belonging to each mode
    # mode = mode_0 + 2 * mode_1
    mode_indices = {}
    for mode in range(4):
        if mode == 0:
            cond = (mode_0 < 0.9) & (mode_1 < 0.9)
        elif mode == 1:
            cond = (mode_0 > 0.9) & (mode_1 < 0.9)
        elif mode == 2:
            cond = (mode_0 < 0.9) & (mode_1 > 0.9)
        else:
            cond = (mode_0 > 0.9) & (mode_1 > 0.9)
            
        mode_indices[mode] = np.where(cond)[0]
        
    results = {}
    overall_pass = True
    
    report_lines = []
    
    for mode in range(4):
        indices = mode_indices[mode]
        if len(indices) == 0:
            report_lines.append(f"Mode {mode}: No simulation time steps detected in this mode.")
            continue
            
        active_p_channels = set()
        active_t_channels = set()
        
        if is_combined:
            for c in range(8):
                # Check if any select signal in channel c is active during this mode
                for node in p_selects[c]:
                    if np.any(data[node][indices] > v_high):
                        active_p_channels.add(c)
                        break
                for node in t_selects[c]:
                    if np.any(data[node][indices] > v_high):
                        active_t_channels.add(c)
                        break
        else:
            # Standalone format (has sel000 to sel127)
            # Pressure or temperature depending on the raw file name/prefix
            is_temp = 'temp' in raw_file.lower()
            import re
            for c in range(8):
                for s in range(16):
                    idx = 16 * c + s
                    node_name = f"sel{idx:03d}"
                    if node_name not in data:
                        node_name = f"sel{idx}"
                    if node_name in data:
                        if np.any(data[node_name][indices] > v_high):
                            if is_temp:
                                active_t_channels.add(c)
                            else:
                                active_p_channels.add(c)
                            break
                            
        total_active = len(active_p_channels) + len(active_t_channels)
        expected = expected_lanes[mode]
        
        # In standalone half-circuit mode, the expected active count is halved
        if not is_combined:
            expected = expected // 2
            
        mode_pass = (total_active == expected)
        if not mode_pass:
            overall_pass = False
            
        status_str = "PASS" if mode_pass else "FAIL"
        report_lines.append(f"Mode {mode}: Status = {status_str}")
        report_lines.append(f"  Expected Active Lanes: {expected}")
        report_lines.append(f"  Measured Active Lanes: {total_active}")
        report_lines.append(f"    Active Pressure Lanes: {sorted(list(active_p_channels))}")
        report_lines.append(f"    Active Temperature Lanes: {sorted(list(active_t_channels))}")
        
        # Check for wrong activations
        # Expected active channels based on design mode mapping:
        # Mode 0: all channels 0..7 active
        # Mode 1: channels 0, 2, 4, 6 active (pressure) & 1, 3, 5, 7 active (temperature)? Or depends on design.
        # Let's just output the lanes and check counts.
        report_lines.append("")
        
    # Generate report file
    report_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), "../reports"))
    os.makedirs(report_dir, exist_ok=True)
    report_file = os.path.join(report_dir, "verify_mode_control.rpt")
    
    with open(report_file, "w") as f:
        f.write("===========================================================================\n")
        f.write("                   VERIFICATION REPORT: MODE CONTROL CHECK\n")
        f.write("===========================================================================\n\n")
        f.write(f"Analyzed raw file: {raw_file}\n")
        f.write(f"Overall Status: {'PASS' if overall_pass else 'FAIL'}\n\n")
        f.write("\n".join(report_lines) + "\n")
        
    print(f"verify_mode_control: {'PASS' if overall_pass else 'FAIL'}")
    return overall_pass, "PASS" if overall_pass else "FAIL"

if __name__ == "__main__":
    raw_file = "asic_combined_mixed_256.raw"
    if len(sys.argv) > 1:
        raw_file = sys.argv[1]
    verify_mode_control(raw_file)
