#!/usr/bin/env python3
import os
import re
import sys

def preprocess_netlist(input_file, output_file):
    print(f"Preprocessing {input_file} -> {output_file}")
    
    # Regex for PWL(file="path") or PWL file="path" (case insensitive)
    # E.g. PWL(file="/path/to/file.txt") or PWL file="/path/to/file.txt"
    pwl_pattern = re.compile(
        r'pwl\s*(?:\(\s*file\s*=\s*|file\s+)\s*["\']?([^"\'\)\s]+)["\']?\s*\)?',
        re.IGNORECASE
    )
    
    base_dir = os.path.dirname(os.path.abspath(input_file))
    
    with open(input_file, 'r') as f:
        lines = f.readlines()
        
    new_lines = []
    for line_idx, line in enumerate(lines, 1):
        stripped = line.strip()
        # Skip commented lines (except in-line comments after SPICE statements)
        if stripped.startswith('*'):
            new_lines.append(line)
            continue
            
        match = pwl_pattern.search(line)
        if match:
            full_match_str = match.group(0)
            file_path = match.group(1)
            
            # Resolve path relative to input file if needed, and handle /foss/ -> /home/... mapping if not inside docker
            # Since we will run this script in Docker, the paths starting with /foss/designs will be directly accessible.
            resolved_path = file_path
            if not os.path.isabs(resolved_path):
                resolved_path = os.path.join(base_dir, resolved_path)
                
            print(f"Line {line_idx}: Found PWL file reference to: {file_path}")
            
            if not os.path.exists(resolved_path):
                # Try replacing /foss/designs/thesis_mixed_sim/ with local analog folder path
                host_path = resolved_path.replace('/foss/designs/thesis_mixed_sim/', os.path.abspath(os.path.join(base_dir, '../../analog/')) + '/')
                # Try replacing /foss/designs/thesis_256/analog/ with local analog folder path
                host_path_256 = resolved_path.replace('/foss/designs/thesis_256/analog/', os.path.abspath(os.path.join(base_dir, '../../analog/')) + '/')
                
                if os.path.exists(host_path):
                    resolved_path = host_path
                elif os.path.exists(host_path_256):
                    resolved_path = host_path_256
                else:
                    # Fallback to standard designs folder
                    host_path_designs = resolved_path.replace('/foss/designs/', '/home/pallab-pal/eda/designs/')
                    if os.path.exists(host_path_designs):
                        resolved_path = host_path_designs
                    else:
                        print(f"Error: PWL file not found at {resolved_path} or {host_path} or {host_path_256} or {host_path_designs}")
                        sys.exit(1)
            
            # Read PWL points
            with open(resolved_path, 'r') as pwl_f:
                pwl_lines = pwl_f.readlines()
                
            points = []
            for pwl_line in pwl_lines:
                pwl_strip = pwl_line.strip()
                if not pwl_strip or pwl_strip.startswith('*'):
                    continue
                # Split by whitespace
                parts = pwl_strip.split()
                if len(parts) >= 2:
                    t, v = parts[0], parts[1]
                    points.append((t, v))
            
            # Format points with SPICE line continuations
            # We will chunk them in groups of 6 points per line for readability and safety
            chunk_size = 6
            pwl_str_parts = ["PWL("]
            for i in range(0, len(points), chunk_size):
                chunk = points[i:i+chunk_size]
                chunk_str = " ".join(f"{t} {v}" for t, v in chunk)
                if i == 0:
                    pwl_str_parts.append(chunk_str)
                else:
                    pwl_str_parts.append(f"\n+ {chunk_str}")
            pwl_str_parts.append(")")
            inlined_pwl_str = "".join(pwl_str_parts)
            
            # Replace the pattern in the line
            new_line = line.replace(full_match_str, inlined_pwl_str)
            new_lines.append(new_line)
        else:
            new_lines.append(line)
            
    with open(output_file, 'w') as f:
        f.writelines(new_lines)
    print("Preprocessing completed successfully!")

if __name__ == "__main__":
    input_file = "asic_pressure_sim.cir"
    output_file = "asic_pressure_sim_inlined.cir"
    if len(sys.argv) > 1:
        input_file = sys.argv[1]
    if len(sys.argv) > 2:
        output_file = sys.argv[2]
    preprocess_netlist(input_file, output_file)
