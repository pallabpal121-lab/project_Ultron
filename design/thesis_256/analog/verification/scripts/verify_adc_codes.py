#!/usr/bin/env python3
import sys
import os
import numpy as np
from raw_parser import parse_raw
from spec_loader import load_specs

def verify_adc_codes(raw_file):
    specs = load_specs()
    vref = specs['adc']['vref']
    allowed_err = specs['adc']['allowed_lsb_error']
    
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
    checked_points = 0
    
    # Define channels, op-amp outputs, and ADC code output nodes
    channels = []
    if is_combined:
        for c in range(8):
            channels.append(('p', c, f"p_u_out_{c}", f"p_adc_code_{c}"))
            channels.append(('t', c, f"t_u_out_{c}", f"t_adc_code_{c}"))
    else:
        for c in range(8):
            out_node = f"afe_l{c:02d}_out"
            if out_node not in data:
                out_node = f"afe_l{c}_out"
            if out_node not in data:
                out_node = out_node.upper()
                
            code_node = f"adc_l{c:02d}_code"
            if code_node not in data:
                code_node = f"adc_l{c}_code"
            if code_node not in data:
                code_node = code_node.upper()
                
            channels.append(('temp' if is_temp else 'press', c, out_node, code_node))
            
    for kind, c, vin_node, code_node in channels:
        if vin_node not in data or code_node not in data:
            continue
            
        v_in = data[vin_node]
        v_code = data[code_node]
        
        # We perform the check only when the input is non-zero (i.e. channel is active)
        active_indices = np.where(v_in > 0.01)[0]
        if len(active_indices) == 0:
            continue
            
        checked_points += len(active_indices)
        
        # Calculate expected code using floor limit math from flash_adc_12bit.sub
        expected_code = np.clip(np.floor(v_in[active_indices] / vref * 4096), 0, 4095)
        actual_code = v_code[active_indices]
        
        lsb_errors = np.abs(actual_code - expected_code)
        violating_indices = np.where(lsb_errors > allowed_err)[0]
        
        for idx in violating_indices:
            orig_idx = active_indices[idx]
            violations.append({
                'time': time[orig_idx],
                'kind': kind,
                'channel': c,
                'v_in': v_in[orig_idx],
                'expected_code': expected_code[idx],
                'actual_code': actual_code[idx],
                'lsb_error': lsb_errors[idx]
            })
            
    # Generate report
    report_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), "../reports"))
    os.makedirs(report_dir, exist_ok=True)
    report_file = os.path.join(report_dir, "verify_adc_codes.rpt")
    
    with open(report_file, "w") as f:
        f.write("===========================================================================\n")
        f.write("                   VERIFICATION REPORT: ADC CODES CHECK\n")
        f.write("===========================================================================\n\n")
        f.write(f"Analyzed raw file: {raw_file}\n")
        f.write(f"Allowed LSB error: {allowed_err} LSB\n")
        f.write(f"Total active time steps checked: {checked_points}\n\n")
        
        if not violations:
            f.write("STATUS: PASS\n")
            f.write("All active ADC codes match the expected behavioral quantization values\n")
            f.write("within the allowed LSB error margin.\n")
            print("verify_adc_codes: PASS")
            return True, "PASS"
        else:
            f.write("STATUS: FAIL\n")
            f.write(f"Detected {len(violations)} quantization violations out of {checked_points} checks.\n\n")
            f.write("Detail of Violations (First 50):\n")
            f.write(f"{'Time (us)':<12} | {'Kind':<6} | {'Ch':<4} | {'Vin (V)':<10} | {'Expected Code':<15} | {'Actual Code':<15} | {'Error (LSB)'}\n")
            f.write("-" * 80 + "\n")
            for v in violations[:50]:
                f.write(f"{v['time'] * 1e6:<12.3f} | {v['kind']:<6} | {v['channel']:<4} | {v['v_in']:<10.6f} | {int(v['expected_code']):<15} | {int(v['actual_code']):<15} | {v['lsb_error']:.1f}\n")
            if len(violations) > 50:
                f.write(f"... and {len(violations) - 50} more quantization violations truncated.\n")
            print(f"verify_adc_codes: FAIL ({len(violations)} violations)")
            return False, f"FAIL: {len(violations)} ADC violations"

if __name__ == "__main__":
    raw_file = "asic_combined_mixed_256.raw"
    if len(sys.argv) > 1:
        raw_file = sys.argv[1]
    verify_adc_codes(raw_file)
