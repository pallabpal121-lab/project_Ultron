import os
import re
import sys
import numpy as np

def parse_raw(filename):
    print(f"Parsing binary raw file: {filename}")
    if not os.path.exists(filename):
        print(f"Error: {filename} does not exist!")
        return None
        
    with open(filename, 'rb') as f:
        # Read a chunk that is guaranteed to contain the header (256 KB)
        chunk = f.read(256 * 1024)
        if not chunk:
            print(f"Error: {filename} is empty!")
            return None
            
        # Check if the file is UTF-16 LE (second byte is usually null in UTF-16 LE)
        is_utf16 = False
        if len(chunk) > 1 and chunk[1] == 0:
            is_utf16 = True
            
        if is_utf16:
            marker = b"B\x00i\x00n\x00a\x00r\x00y\x00:\x00"
            idx = chunk.find(marker)
            if idx == -1:
                print("Error: Could not find UTF-16 Binary: marker in header.")
                return None
            header_bytes = chunk[:idx + len(marker)]
            header_text = header_bytes.decode('utf-16-le', errors='ignore')
            
            # Find where the actual binary data starts in the file
            end_idx = idx + len(marker)
            if chunk[end_idx:end_idx+4] == b'\r\x00\n\x00':
                end_idx += 4
            elif chunk[end_idx:end_idx+2] == b'\n\x00':
                end_idx += 2
            f.seek(end_idx)
        else:
            marker = b"Binary:"
            idx = chunk.find(marker)
            if idx == -1:
                print("Error: Could not find Binary: marker in header.")
                return None
            header_bytes = chunk[:idx + len(marker)]
            header_text = header_bytes.decode('utf-8', errors='ignore')
            
            end_idx = idx + len(marker)
            if chunk[end_idx:end_idx+2] == b'\r\n':
                end_idx += 2
            elif chunk[end_idx:end_idx+1] == b'\n':
                end_idx += 1
            f.seek(end_idx)
            
        # Extract metadata from decoded header
        num_vars_match = re.search(r"No\. Variables:\s+(\d+)", header_text)
        num_points_match = re.search(r"No\. Points:\s+(\d+)", header_text)
        
        if not num_vars_match or not num_points_match:
            print("Error parsing header metadata!")
            return None
            
        num_vars = int(num_vars_match.group(1))
        num_points = int(num_points_match.group(1))
        
        # Extract variable names
        try:
            vars_part = header_text.split("Variables:\n" if "Variables:\n" in header_text else "variables:\n")[1].split("Binary:" if "Binary:" in header_text else "binary:")[0]
        except IndexError:
            # Fallback if split fails due to capitalization or formatting
            vars_part = header_text.split("variables:\n")[1].split("binary:")[0]
            
        var_lines = re.findall(r"\d+\s+(\S+)\s+(\S+)", vars_part)
        var_names = []
        for name, type_ in var_lines:
            name = name.lower()
            if name.startswith("v(") and name.endswith(")"):
                name = name[2:-1]
            var_names.append(name)
        
        # Read the rest of the file (binary floats)
        binary_data = f.read()
        actual_size = len(binary_data)
        
        point_size_f64 = num_vars * 8
        point_size_f32 = num_vars * 4
        point_size_mixed = 8 + (num_vars - 1) * 4
        
        if actual_size == num_points * point_size_mixed:
            dtype = 'mixed'
        elif actual_size == num_points * point_size_f64:
            dtype = 'float64'
        elif actual_size == num_points * point_size_f32:
            dtype = 'float32'
        else:
            # Handle cases where simulation was interrupted or has fewer points
            if actual_size % point_size_mixed == 0:
                dtype = 'mixed'
                num_points = actual_size // point_size_mixed
            elif actual_size % point_size_f64 == 0:
                dtype = 'float64'
                num_points = actual_size // point_size_f64
            elif actual_size % point_size_f32 == 0:
                dtype = 'float32'
                num_points = actual_size // point_size_f32
            else:
                dtype = 'float64'
                num_points = actual_size // point_size_f64
                
        result = {}
        if dtype == 'float64':
            data = np.frombuffer(binary_data[:num_points * num_vars * 8], dtype=np.float64)
            data = data.reshape((num_points, num_vars))
            for idx, name in enumerate(var_names):
                result[name] = data[:, idx]
        elif dtype == 'float32':
            data = np.frombuffer(binary_data[:num_points * num_vars * 4], dtype=np.float32)
            data = data.reshape((num_points, num_vars))
            for idx, name in enumerate(var_names):
                result[name] = data[:, idx]
        else:
            point_elements = num_vars + 1
            temp = np.frombuffer(binary_data[:num_points * point_elements * 4], dtype=np.float32)
            temp = temp.reshape((num_points, point_elements))
            
            time_data = temp[:, :2].copy().view(dtype=np.float64).flatten()
            result[var_names[0]] = time_data
            for idx in range(1, num_vars):
                result[var_names[idx]] = temp[:, idx + 1]
                
        return result
