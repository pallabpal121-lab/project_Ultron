#!/usr/bin/env python3
"""
Better LTspice raw file parser that finds valid data by scanning for reasonable values.
"""

import struct
import sys
from pathlib import Path

def find_valid_data_start(raw_bytes: bytes, num_vars: int, expected_voltage_range=(0, 6)) -> int:
    """
    Scan the file to find where valid voltage data begins.
    Look for a sequence of doubles that are within a reasonable voltage range.
    """
    
    min_v, max_v = expected_voltage_range
    
    # Start scanning after the obvious text header
    # Text header is usually 1-2% of file size
    start_scan = len(raw_bytes) // 100  # Start at 1% 
    end_scan = len(raw_bytes) - (num_vars * 8 * 2)  # Need room for at least 2 points
    
    print(f"Scanning for valid data between bytes {start_scan} and {end_scan}...")
    
    # For each potential start offset
    for byte_offset in range(start_scan, end_scan, 2):  # Step by 2 (UTF-16 alignment)
        # Try reading num_vars doubles from this position
        try:
            test_values = []
            valid_count = 0
            
            for i in range(num_vars * 3):  # Try reading 3 full sets of variables
                if byte_offset + (i+1) * 8 > len(raw_bytes):
                    break
                
                value = struct.unpack('<d', raw_bytes[byte_offset + i*8:byte_offset + (i+1)*8])[0]
                test_values.append(value)
                
                # Check if this is a reasonable voltage value
                if min_v <= value <= max_v or (i == 0 and value >= 0 and value <= 200):  # time can be large
                    valid_count += 1
            
            # If we found a good percentage of reasonable values in the first set
            if valid_count >= num_vars * 2:  # At least 2 complete sets of reasonable values
                print(f"✓ Found likely valid data at byte offset {byte_offset}")
                print(f"  Sample values: {test_values[:5]}")
                return byte_offset
                
        except:
            pass
    
    print("WARNING: Could not find clearly valid data, using heuristic estimate")
    return len(raw_bytes) // 50


def parse_raw_file(raw_file_path: str, output_csv: str, signal_names=['V(n002)', 'V(n022)']):
    """Parse LTspice raw file and export as CSV"""
    
    raw_file = Path(raw_file_path)
    with open(raw_file, 'rb') as f:
        raw_bytes = f.read()
    
    # Parse header to get metadata
    text_header = raw_bytes.decode('utf-16-le', errors='ignore')
    lines = text_header.split('\n')
    
    num_variables = 0
    num_points = 0
    variable_names = []
    var_index = 0
    
    for line in lines:
        line = line.strip()
        if line.startswith('No. Variables:'):
            num_variables = int(line.split(':')[1].strip())
        elif line.startswith('No. Points:'):
            num_points = int(line.split(':')[1].strip())
        elif line and var_index < num_variables:
            parts = line.split()
            if len(parts) >= 2 and parts[0].isdigit():
                var_name = parts[1]
                variable_names.append(var_name)
                var_index += 1
    
    if not num_variables or not num_points:
        print("ERROR: Could not parse header metadata")
        return False
    
    print(f"✓ Header parsed:")
    print(f"  Variables: {num_variables}")
    print(f"  Points: {num_points}")
    print(f"  First vars: {variable_names[:5]}")
    
    # Find valid data start
    data_offset = find_valid_data_start(raw_bytes, num_variables)
    
    # Parse binary data
    data = {name: [] for name in variable_names}
    pos = data_offset
    points_read = 0
    
    print(f"\nReading binary data from offset {data_offset}...")
    
    while points_read < num_points and pos + num_variables * 8 <= len(raw_bytes):
        for var_idx, var_name in enumerate(variable_names):
            if pos + 8 > len(raw_bytes):
                break
            value = struct.unpack('<d', raw_bytes[pos:pos+8])[0]
            data[var_name].append(value)
            pos += 8
        points_read += 1
    
    print(f"✓ Read {points_read} points")
    
    # Write CSV
    with open(output_csv, 'w') as f:
        # Header
        f.write(','.join(signal_names) + '\n')
        
        # Data rows
        for i in range(min(len(data[signal_names[0]]), len(data[signal_names[1]]))):
            row = [str(data[sig][i]) for sig in signal_names]
            f.write(','.join(row) + '\n')
    
    print(f"\n✓ Exported {len(data[signal_names[0]])} rows to {output_csv}")
    return True


if __name__ == '__main__':
    if len(sys.argv) < 2:
        print("Usage: python advanced_parser.py <raw_file>")
        sys.exit(1)
    
    raw_file = sys.argv[1]
    output = sys.argv[2] if len(sys.argv) > 2 else 'ltspice_export.csv'
    
    parse_raw_file(raw_file, output)
