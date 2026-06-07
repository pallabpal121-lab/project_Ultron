#!/usr/bin/env python3
import os
import re
import sys
import numpy as np

def parse_raw(filename):
    print(f"Parsing binary raw file: {filename}")
    if not os.path.exists(filename):
        print(f"Error: {filename} does not exist!")
        sys.exit(1)
        
    with open(filename, 'rb') as f:
        header = b""
        while True:
            line = f.readline()
            header += line
            if line.startswith(b"Binary:"):
                break
                
        header_text = header.decode('utf-8', errors='ignore')
        
        # Extract metadata
        num_vars_match = re.search(r"No\. Variables:\s+(\d+)", header_text)
        num_points_match = re.search(r"No\. Points:\s+(\d+)", header_text)
        
        if not num_vars_match or not num_points_match:
            print("Error parsing header metadata!")
            sys.exit(1)
            
        num_vars = int(num_vars_match.group(1))
        num_points = int(num_points_match.group(1))
        print(f"Detected variables: {num_vars}, points: {num_points}")
        
        # Extract variable names and types from Variables: section only
        vars_part = header_text.split("Variables:\n")[1].split("Binary:")[0]
        var_lines = re.findall(r"\d+\s+(\S+)\s+(\S+)", vars_part)
        var_names = []
        for name, type_ in var_lines:
            name = name.lower()
            if name.startswith("v(") and name.endswith(")"):
                name = name[2:-1]
            var_names.append(name)
        
        # Read the rest of the file (8-byte floats / np.float64 for double precision)
        binary_data = f.read()
        
        # Check size: should be num_points * num_vars * 8 bytes
        expected_size = num_points * num_vars * 8
        actual_size = len(binary_data)
        print(f"Expected binary data size: {expected_size} bytes, actual size: {actual_size} bytes")
        
        # Determine float size (sometimes 4-byte floats are used, but usually 8-byte)
        if actual_size == num_points * num_vars * 8:
            dtype = np.float64
        elif actual_size == num_points * num_vars * 4:
            dtype = np.float32
            print("Using single precision (float32)")
        else:
            # Fallback to whatever matches actual size
            points_read = actual_size // (num_vars * 8)
            print(f"Size mismatch. Reading {points_read} points instead of {num_points}.")
            num_points = points_read
            dtype = np.float64
            
        data = np.frombuffer(binary_data[:num_points * num_vars * (8 if dtype == np.float64 else 4)], dtype=dtype)
        data = data.reshape((num_points, num_vars))
        
        result = {}
        for idx, name in enumerate(var_names):
            result[name] = data[:, idx]
            
        return result

def main():
    filename = "asic_pressure_mixed.raw"
    if len(sys.argv) > 1:
        filename = sys.argv[1]
        
    res = parse_raw(filename)
    
    # Standard SPICE time variable is the first column
    time = res.get('time')
    if time is None:
        # fallback to first key
        time_key = list(res.keys())[0]
        time = res[time_key]
        print(f"Warning: 'time' not found, using first key '{time_key}' as time vector.")
        
    # Since time vector can sometimes be negative or complex in some SPICE systems, take absolute
    time = np.abs(time)
    
    sim_time_us = time[-1] * 1e6
    print(f"\n--- Simulation Summary ---")
    print(f"Total simulated time: {sim_time_us:.2f} us")
    print(f"Number of time steps: {len(time)}")
    
    # 1. Mode analysis
    mode_keys = [k for k in res.keys() if 'mode' in k and 'bar' not in k]
    if mode_keys:
        mode_val = res[mode_keys[0]]
        mode_min = np.min(mode_val)
        mode_max = np.max(mode_val)
        # Find where it switches to high (e.g. threshold 2.5V)
        mode_switches = np.where(mode_val > 2.5)[0]
        print(f"Mode signal range: {mode_min:.2f}V to {mode_max:.2f}V")
        if len(mode_switches) > 0:
            switch_time_us = time[mode_switches[0]] * 1e6
            print(f"Mode transitioned from Low (Mode 0) to High (Mode 1) at: {switch_time_us:.2f} us")
        else:
            print("Mode remained at Low (Mode 0) throughout.")
            
    # 2. Select lines toggling analysis
    select_keys = [k for k in res.keys() if re.search(r'n001|n008|n010|n012|n014|n019|n021|n023', k)]
    print("\n--- Digital Switch Gate Driving Voltages ---")
    for key in sorted(select_keys):
        val = res[key]
        v_min, v_max = np.min(val), np.max(val)
        # Find if it toggles to high (above 2.5V)
        high_periods = np.where(val > 2.5)[0]
        toggles = "YES" if len(high_periods) > 0 else "NO"
        print(f"  {key}: range = {v_min:.2f}V to {v_max:.2f}V, toggles high? {toggles}")
        
    # 3. ADC output analysis
    adc2_keys = [k for k in res.keys() if 'p_adc_u2_code' in k]
    adc1_keys = [k for k in res.keys() if 'p_adc_u1_code' in k]
    
    print("\n--- ADC Code Outputs ---")
    if adc2_keys:
        val = res[adc2_keys[0]]
        print(f"  ADC U2 (Main channel) range: {np.min(val):.0f} to {np.max(val):.0f}")
    if adc1_keys:
        val = res[adc1_keys[0]]
        print(f"  ADC U1 (Shunted channel) range: {np.min(val):.0f} to {np.max(val):.0f}")
        
if __name__ == "__main__":
    main()
