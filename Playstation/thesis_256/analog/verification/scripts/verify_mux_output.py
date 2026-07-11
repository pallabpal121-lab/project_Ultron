#!/usr/bin/env python3
import sys
import os
import numpy as np
from raw_parser import parse_raw
from spec_loader import load_specs

def verify_mux_output(raw_file):
    specs = load_specs()
    v_high = specs['mux']['onehot_logic_high']
    tolerance = specs['mux']['output_tolerance']
    
    data = parse_raw(raw_file)
    if data is None:
        return False, "Failed to parse raw file"
        
    time = data.get('time')
    if time is None:
        time = data[list(data.keys())[0]]
    time = np.abs(time)
    
    keys = list(data.keys())
    
    # Identify format
    is_combined = any(k.startswith('sensor_p_sel_') for k in keys)
    is_temp = 'temp' in raw_file.lower()
    
    violations = []
    checked_count = 0
    
    if is_combined:
        # Combined 256-sensor simulation
        # Mux output nodes: p_mux_out_{c}, t_mux_out_{c}
        # Sensor nodes: p_sens{idx}, t_sens{idx}
        # Select nodes: sensor_p_sel_{c}_{s}, sensor_t_sel_{c}_{s}
        for prefix, sens_prefix, mux_prefix, name_label in [
            ('sensor_p_sel', 'p_sens', 'p_mux_out', 'Pressure'),
            ('sensor_t_sel', 't_sens', 't_mux_out', 'Temperature')
        ]:
            for c in range(8):
                mux_node = f"{mux_prefix}_{c}"
                if mux_node not in data:
                    continue
                v_mux = data[mux_node]
                
                # Check each sensor switch
                for s in range(16):
                    sel_node = f"{prefix}_{c}_{s}"
                    sens_idx = 16 * c + s
                    sens_node = f"{sens_prefix}{sens_idx}"
                    
                    if sel_node not in data or sens_node not in data:
                        continue
                        
                    v_sel = data[sel_node]
                    v_sens = data[sens_node]
                    
                    # Find time steps where this sensor is selected
                    selected_indices = np.where(v_sel > v_high)[0]
                    # Transition edge blanking: skip first 15% and last 15% of slot (2.048us) and startup before 10.24us
                    slot_w = 20.48e-6
                    t_start_offset = 10.24e-6
                    times = time[selected_indices]
                    rel_times = (times - t_start_offset) % slot_w
                    keep = (times >= t_start_offset) & (rel_times > (0.15 * slot_w)) & (rel_times < (0.85 * slot_w))
                    selected_indices = selected_indices[keep]
                    if len(selected_indices) == 0:
                        continue
                        
                    checked_count += len(selected_indices)
                    errors = np.abs(v_mux[selected_indices] - v_sens[selected_indices])
                    violating_indices = np.where(errors >= tolerance)[0]
                    
                    for idx in violating_indices:
                        orig_idx = selected_indices[idx]
                        violations.append({
                            'time': time[orig_idx],
                            'type': name_label,
                            'channel': c,
                            'sensor': s,
                            'sens_idx': sens_idx,
                            'v_sens': v_sens[orig_idx],
                            'v_mux': v_mux[orig_idx],
                            'error': errors[idx]
                        })
    else:
        # Standalone 128-sensor simulation
        # Mux output nodes: mux_l00 to mux_l07
        # Sensor nodes: in000 to in127
        # Select nodes: sel000 to sel127
        import re
        mux_prefix = 'mux_l'
        for c in range(8):
            mux_node = f"{mux_prefix}{c:02d}"
            if mux_node not in data:
                mux_node = f"{mux_prefix}{c}"
            if mux_node not in data:
                # Try uppercase
                mux_node = mux_node.upper()
            if mux_node not in data:
                continue
                
            v_mux = data[mux_node]
            
            for s in range(16):
                sens_idx = 16 * c + s
                sel_node = f"sel{sens_idx:03d}"
                if sel_node not in data:
                    sel_node = f"sel{sens_idx}"
                sens_node = f"in{sens_idx:03d}"
                if sens_node not in data:
                    sens_node = f"in{sens_idx}"
                if sens_node not in data:
                    # Try uppercase
                    sens_node = sens_node.upper()
                    
                if sel_node not in data or sens_node not in data:
                    continue
                    
                v_sel = data[sel_node]
                v_sens = data[sens_node]
                
                selected_indices = np.where(v_sel > v_high)[0]
                # Transition edge blanking: skip first 15% and last 15% of slot (100ns / 150ns)
                slot_w = 1.0e-6
                times = time[selected_indices]
                rel_times = times % slot_w
                keep = (rel_times > (0.15 * slot_w)) & (rel_times < (0.85 * slot_w))
                selected_indices = selected_indices[keep]
                if len(selected_indices) == 0:
                    continue
                    
                checked_count += len(selected_indices)
                errors = np.abs(v_mux[selected_indices] - v_sens[selected_indices])
                violating_indices = np.where(errors >= tolerance)[0]
                
                for idx in violating_indices:
                    orig_idx = selected_indices[idx]
                    violations.append({
                        'time': time[orig_idx],
                        'type': 'Temperature' if is_temp else 'Pressure',
                        'channel': c,
                        'sensor': s,
                        'sens_idx': sens_idx,
                        'v_sens': v_sens[orig_idx],
                        'v_mux': v_mux[orig_idx],
                        'error': errors[idx]
                    })
                    
    # Generate report file
    report_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), "../reports"))
    os.makedirs(report_dir, exist_ok=True)
    report_file = os.path.join(report_dir, "verify_mux_output.rpt")
    
    with open(report_file, "w") as f:
        f.write("===========================================================================\n")
        f.write("                   VERIFICATION REPORT: MUX OUTPUT CHECK\n")
        f.write("===========================================================================\n\n")
        f.write(f"Analyzed raw file: {raw_file}\n")
        f.write(f"Mux output tolerance: {tolerance} V\n")
        f.write(f"Total active time steps checked: {checked_count}\n\n")
        
        if not violations:
            f.write("STATUS: PASS\n")
            f.write("All active mux outputs successfully track their corresponding selected sensor\n")
            f.write("voltages within tolerance limits.\n")
            print("verify_mux_output: PASS")
            return True, "PASS"
        else:
            f.write("STATUS: FAIL\n")
            f.write(f"Detected {len(violations)} tracking violations out of {checked_count} checks.\n\n")
            f.write("Detail of Violations (First 50):\n")
            f.write(f"{'Time (us)':<12} | {'Type':<12} | {'Channel':<8} | {'Sensor':<8} | {'V_sensor (V)':<12} | {'V_mux (V)':<12} | {'Error (V)':<10}\n")
            f.write("-" * 85 + "\n")
            for v in violations[:50]:
                f.write(f"{v['time'] * 1e6:<12.3f} | {v['type']:<12} | {v['channel']:<8} | {v['sensor']:<8} | {v['v_sens']:<12.6f} | {v['v_mux']:<12.6f} | {v['error']:<10.6f}\n")
            if len(violations) > 50:
                f.write(f"... and {len(violations) - 50} more tracking violations truncated.\n")
            print(f"verify_mux_output: FAIL ({len(violations)} violations)")
            return False, f"FAIL: {len(violations)} tracking violations"

if __name__ == "__main__":
    raw_file = "asic_combined_mixed_256.raw"
    if len(sys.argv) > 1:
        raw_file = sys.argv[1]
    verify_mux_output(raw_file)
