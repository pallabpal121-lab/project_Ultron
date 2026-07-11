#!/usr/bin/env python3
import sys
import os
import re
import numpy as np
from raw_parser import parse_raw
from spec_loader import load_specs

def verify_onehot(raw_file):
    specs = load_specs()
    v_high = specs['mux']['onehot_logic_high']
    
    data = parse_raw(raw_file)
    if data is None:
        return False, "Failed to parse raw file"
        
    time = data.get('time')
    if time is None:
        time = data[list(data.keys())[0]]
    time = np.abs(time)
    
    # Identify variables matching select patterns
    # Format 1: sensor_p_sel_{c}_{s} / sensor_t_sel_{c}_{s} (combined 256-sensor)
    # Format 2: sel{0..127} (standalone 128-sensor)
    keys = list(data.keys())
    
    format_type = None
    if any(k.startswith('sensor_p_sel_') or k.startswith('sensor_t_sel_') for k in keys):
        format_type = 'combined'
    elif any(re.match(r'^sel\d{3}$', k) for k in keys if isinstance(k, str)):
        format_type = 'standalone'
    else:
        # Fallback to checking keys with regex
        if any(re.match(r'^sel\d+$', k) for k in keys):
            format_type = 'standalone'
            
    if format_type is None:
        # See if there are other select signals
        select_keys = [k for k in keys if 'sel' in k]
        if not select_keys:
            return False, "No select signals found in raw file"
        # Guess based on patterns
        if any('_' in k for k in select_keys):
            format_type = 'combined'
        else:
            format_type = 'standalone'
            
    print(f"Detected select signal format: {format_type}")
    
    violations = []
    
    if format_type == 'combined':
        # Combined 256-sensor mux (8 pressure channels + 8 temperature channels, each with 16 sensors)
        # Channels are 0 to 7
        for prefix, name_label in [('sensor_p_sel', 'Pressure'), ('sensor_t_sel', 'Temperature')]:
            for c in range(8):
                # Get signals for this channel
                ch_sigs = []
                ch_names = []
                for s in range(16):
                    node_name = f"{prefix}_{c}_{s}"
                    if node_name in data:
                        ch_sigs.append(data[node_name])
                        ch_names.append(node_name)
                
                if not ch_sigs:
                    continue
                
                # Reshape to time-step array
                ch_array = np.column_stack(ch_sigs) # (num_points, num_sensors_in_channel)
                active_counts = np.sum(ch_array > v_high, axis=1)
                
                violating_indices = np.where(active_counts > 1)[0]
                for idx in violating_indices:
                    t_val = time[idx]
                    active_sigs = [ch_names[s_idx] for s_idx in range(len(ch_names)) if ch_array[idx, s_idx] > v_high]
                    violations.append({
                        'type': name_label,
                        'channel': c,
                        'time': t_val,
                        'count': active_counts[idx],
                        'signals': active_sigs
                    })
                    
    else:
        # 128 select lines (sel000 to sel127) divided into 8 channels of 16 sensors each
        all_sels = sorted([k for k in keys if re.match(r'^sel\d+$', k)])
        if not all_sels:
            # try with zero pad
            all_sels = sorted([k for k in keys if re.match(r'^sel\d{3}$', k)])
            
        for c in range(8):
            ch_sigs = []
            ch_names = []
            for s in range(16):
                idx = 16 * c + s
                node_name = f"sel{idx:03d}"
                if node_name not in data:
                    node_name = f"sel{idx}"
                if node_name in data:
                    ch_sigs.append(data[node_name])
                    ch_names.append(node_name)
            
            if not ch_sigs:
                continue
                
            ch_array = np.column_stack(ch_sigs)
            active_counts = np.sum(ch_array > v_high, axis=1)
            
            violating_indices = np.where(active_counts > 1)[0]
            for idx in violating_indices:
                t_val = time[idx]
                active_sigs = [ch_names[s_idx] for s_idx in range(len(ch_names)) if ch_array[idx, s_idx] > v_high]
                violations.append({
                    'type': 'Channel',
                    'channel': c,
                    'time': t_val,
                    'count': active_counts[idx],
                    'signals': active_sigs
                })
                
    # Generate report file
    report_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), "../reports"))
    os.makedirs(report_dir, exist_ok=True)
    report_file = os.path.join(report_dir, "verify_onehot_select.rpt")
    
    with open(report_file, "w") as f:
        f.write("===========================================================================\n")
        f.write("                   VERIFICATION REPORT: ONE-HOT SELECT CHECK\n")
        f.write("===========================================================================\n\n")
        f.write(f"Analyzed raw file: {raw_file}\n")
        f.write(f"Logic high threshold: {v_high} V\n")
        f.write(f"Total time steps analyzed: {len(time)}\n\n")
        
        if not violations:
            f.write("STATUS: PASS\n")
            f.write("No one-hot selection violations detected. At all time steps, at most one\n")
            f.write("switch was active (closed) per multiplexer channel.\n")
            print("verify_onehot_select: PASS")
            return True, "PASS"
        else:
            f.write("STATUS: FAIL\n")
            f.write(f"Detected {len(violations)} one-hot violations.\n\n")
            f.write("Detail of Violations:\n")
            f.write(f"{'Time (us)':<12} | {'Channel':<10} | {'Type':<12} | {'Active Count':<12} | {'Active Signals'}\n")
            f.write("-" * 80 + "\n")
            # Limit printed violations to first 50 to avoid bloated report files
            for v in violations[:50]:
                f.write(f"{v['time'] * 1e6:<12.3f} | {v['channel']:<10} | {v['type']:<12} | {v['count']:<12} | {', '.join(v['signals'])}\n")
            if len(violations) > 50:
                f.write(f"... and {len(violations) - 50} more violations truncated.\n")
            print(f"verify_onehot_select: FAIL ({len(violations)} violations)")
            return False, f"FAIL: {len(violations)} one-hot violations"

if __name__ == "__main__":
    raw_file = "asic_combined_mixed_256.raw"
    if len(sys.argv) > 1:
        raw_file = sys.argv[1]
    verify_onehot(raw_file)
