#!/usr/bin/env python3
import sys
import os
import numpy as np
from raw_parser import parse_raw
from spec_loader import load_specs

def verify_afe_gain_settling(raw_file):
    specs = load_specs()
    specs_afe = specs['afe']
    settling_target = specs_afe['settling_time_target']
    settling_tol = specs_afe['settling_error_tolerance']
    gain_tol = specs_afe['gain_tolerance']
    v_high = specs['mux']['onehot_logic_high']
    
    clip_low = specs_afe['clipping_low_threshold']
    clip_high = specs_afe['clipping_high_threshold']
    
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
    
    # Mode signals
    mode_0 = data.get('mode_0')
    mode_1 = data.get('mode_1')
    if mode_0 is None or mode_1 is None:
        mode_0 = data.get('m0')
        mode_1 = data.get('m1')
        
    if mode_0 is None or mode_1 is None:
        # Default to Mode 0 if not found
        mode_val = np.zeros_like(time)
    else:
        mode_val = mode_0 + 2.0 * mode_1
        
    # We will locate the switching transitions.
    # In this AFE design, switching happens periodically:
    # A switch happens when the select counters change.
    # We can detect this dynamically by looking at when any select control changes state,
    # or by checking the fixed period of 20.48us.
    # Let's detect transitions dynamically!
    # Find active select signals
    sel_nodes = [k for k in keys if 'sel' in k]
    if not sel_nodes:
        return False, "No select signals found to detect switching transitions"
        
    # Sample select signals to find transition indices
    # We take the sum of select signals and find steps where the sum changes or select states change
    sel_matrix = np.column_stack([data[n] for n in sel_nodes[:16]]) # sample first 16 to be fast
    sel_active = sel_matrix > v_high
    sel_change = np.any(sel_active[1:] != sel_active[:-1], axis=1)
    transition_indices = np.where(sel_change)[0] + 1
    
    # Filter transitions to keep them separated by at least 10us
    filtered_transitions = []
    last_t = -100.0e-6
    for idx in transition_indices:
        t_val = time[idx]
        if t_val - last_t > 15.0e-6:
            filtered_transitions.append(idx)
            last_t = t_val
            
    if not filtered_transitions:
        # Fallback to fixed 20.48us periods starting from 10.24us
        t_switch_times = np.arange(10.24e-6, time[-1], 20.48e-6)
        for t_s in t_switch_times:
            idx = np.searchsorted(time, t_s)
            if idx < len(time):
                filtered_transitions.append(idx)
                
    print(f"Detected {len(filtered_transitions)} switching transitions for settling analysis.")
    
    violations = []
    afe_checks = 0
    
    # Define channels, op-amp inputs, op-amp outputs, and selected sensor sources
    channels = []
    if is_combined:
        # Channels 0..7 for pressure, 0..7 for temperature
        for c in range(8):
            channels.append(('p', c, f"p_mux_out_{c}", f"p_u_out_{c}", specs_afe['gain_pressure_expected']))
            channels.append(('t', c, f"t_mux_out_{c}", f"t_u_out_{c}", specs_afe['gain_temperature_expected']))
    else:
        # Standalone half circuit
        gain = specs_afe['gain_temperature_expected'] if is_temp else specs_afe['gain_pressure_expected']
        for c in range(8):
            mux_node = f"mux_l{c:02d}"
            if mux_node not in data:
                mux_node = f"mux_l{c}"
            if mux_node not in data:
                mux_node = mux_node.upper()
                
            out_node = f"afe_l{c:02d}_out"
            if out_node not in data:
                out_node = f"afe_l{c}_out"
            if out_node not in data:
                out_node = out_node.upper()
                
            channels.append(('temp' if is_temp else 'press', c, mux_node, out_node, gain))
            
    for kind, c, inp_node, out_node, expected_gain in channels:
        if inp_node not in data or out_node not in data:
            continue
            
        v_inp = data[inp_node]
        v_out = data[out_node]
        
        # Analyze each transition window
        for i, start_idx in enumerate(filtered_transitions):
            t_start = time[start_idx]
            
            # Determine end of window (either next transition or end of simulation)
            if i + 1 < len(filtered_transitions):
                end_idx = filtered_transitions[i + 1]
            else:
                end_idx = len(time) - 1
                
            # If window is too short, skip
            if time[end_idx] - t_start < 10.0e-6:
                continue
                
            t_end = time[end_idx]
            
            # Check if this channel is active in the current mode
            # If input voltage is very close to 0V (no sensor selected), channel is disabled/inactive
            # We skip verification of inactive channels
            v_inp_win = v_inp[start_idx:end_idx]
            v_out_win = v_out[start_idx:end_idx]
            time_win = time[start_idx:end_idx]
            
            if np.max(v_inp_win) < 0.01:
                # Inactive lane
                continue
                
            afe_checks += 1
            
            # 1. Gain Verification
            # Final settled values near end of window (last 1us)
            settled_indices = np.where(time_win > (t_end - 1.5e-6))[0]
            if len(settled_indices) == 0:
                settled_indices = [-1]
                
            v_inp_settled = np.mean(v_inp_win[settled_indices])
            v_out_settled = np.mean(v_out_win[settled_indices])
            
            measured_gain = 0.0
            if abs(v_inp_settled) > 1e-4:
                measured_gain = v_out_settled / v_inp_settled
                
            gain_error = abs(measured_gain - expected_gain) / expected_gain
            gain_pass = (gain_error < gain_tol)
            
            # 2. Settling Time Verification
            # Settling band relative to final value
            final_val = v_out_settled
            initial_val = v_out_win[0]
            step_size = abs(final_val - initial_val)
            
            settle_pass = True
            settle_t = 0.0
            
            if step_size > 0.02: # Only check settling if there is a noticeable step
                band_half_width = max(settling_tol * step_size, 2e-3) # at least 2mV
                lower_bound = final_val - band_half_width
                upper_bound = final_val + band_half_width
                
                # Scan backwards to find the last time step outside the settling band
                outside_indices = np.where((v_out_win < lower_bound) | (v_out_win > upper_bound))[0]
                if len(outside_indices) == 0:
                    settle_t = 0.0
                else:
                    last_outside_idx = outside_indices[-1]
                    settle_t = time_win[last_outside_idx] - t_start
                    
                settle_pass = (settle_t <= settling_target)
                
            # 3. Clipping / Railing Verification
            clipping = np.any((v_out_win < clip_low) | (v_out_win > clip_high))
            
            # 4. Oscillation Verification (Simple peak count after 1us)
            late_indices = np.where(time_win > (t_start + 1.0e-6))[0]
            oscillation_pass = True
            if len(late_indices) > 5:
                v_late = v_out_win[late_indices]
                # Find local extrema
                diffs = np.diff(v_late)
                extrema_count = np.sum(diffs[:-1] * diffs[1:] < 0)
                if extrema_count > 3:
                    oscillation_pass = False
                    
            if not (gain_pass and settle_pass and (not clipping) and oscillation_pass):
                violations.append({
                    'time': t_start,
                    'kind': kind,
                    'channel': c,
                    'expected_gain': expected_gain,
                    'measured_gain': measured_gain,
                    'gain_error': gain_error,
                    'settling_time': settle_t,
                    'clipping': clipping,
                    'oscillating': not oscillation_pass
                })
                
    # Generate report
    report_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), "../reports"))
    os.makedirs(report_dir, exist_ok=True)
    report_file = os.path.join(report_dir, "verify_afe_gain_settling.rpt")
    
    with open(report_file, "w") as f:
        f.write("===========================================================================\n")
        f.write("             VERIFICATION REPORT: AFE GAIN & SETTLING CHECK\n")
        f.write("===========================================================================\n\n")
        f.write(f"Analyzed raw file: {raw_file}\n")
        f.write(f"Settling time target: {settling_target * 1e6:.2f} us\n")
        f.write(f"Settling band tolerance: {settling_tol * 100:.1f} %\n")
        f.write(f"Gain tolerance budget: {gain_tol * 100:.1f} %\n")
        f.write(f"Total checked transitions: {afe_checks}\n\n")
        
        if not violations:
            f.write("STATUS: PASS\n")
            f.write("All active AFE op-amp stages successfully follow expected gains,\n")
            f.write("settle within limits, and run stable without clipping or oscillations.\n")
            print("verify_afe_gain_settling: PASS")
            return True, "PASS"
        else:
            f.write("STATUS: FAIL\n")
            f.write(f"Detected {len(violations)} AFE spec violations out of {afe_checks} checks.\n\n")
            f.write("Detail of Violations (First 50):\n")
            f.write(f"{'Time (us)':<12} | {'Kind':<6} | {'Ch':<4} | {'Exp Gain':<8} | {'Meas Gain':<10} | {'Settle (us)':<12} | {'Clip':<6} | {'Oscillate'}\n")
            f.write("-" * 85 + "\n")
            for v in violations[:50]:
                f.write(f"{v['time'] * 1e6:<12.3f} | {v['kind']:<6} | {v['channel']:<4} | {v['expected_gain']:<8.2f} | {v['measured_gain']:<10.2f} | {v['settling_time']*1e6:<12.3f} | {str(v['clipping']):<6} | {str(v['oscillating'])}\n")
            print(f"verify_afe_gain_settling: FAIL ({len(violations)} violations)")
            return False, f"FAIL: {len(violations)} AFE violations"

if __name__ == "__main__":
    raw_file = "asic_combined_mixed_256.raw"
    if len(sys.argv) > 1:
        raw_file = sys.argv[1]
    verify_afe_gain_settling(raw_file)
