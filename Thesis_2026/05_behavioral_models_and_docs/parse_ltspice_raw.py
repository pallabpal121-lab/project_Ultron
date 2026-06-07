#!/usr/bin/env python3
"""
Parse LTspice .raw file and extract signals as CSV for behavioral model generation.

LTspice raw files are structured as:
1. UTF-16LE encoded text header with metadata
2. Binary data block containing IEEE 754 double-precision floats

Usage:
    python parse_ltspice_raw.py <raw_file> [--signals V(n002) V(n022)] [--output data.csv]
"""

import struct
import sys
from pathlib import Path
from typing import List, Dict, Tuple

class LTspiceRawParser:
    """Parse LTspice binary raw file format"""
    
    def __init__(self, raw_file_path: str):
        self.raw_file = Path(raw_file_path)
        self.header_info = {}
        self.variable_names = []
        self.num_variables = 0
        self.num_points = 0
        self.data = {}
        
    def parse(self) -> bool:
        """Parse the raw file and extract header metadata"""
        try:
            with open(self.raw_file, 'rb') as f:
                # Read file as bytes
                raw_bytes = f.read()
            
            # Find the header/data boundary
            # The header is UTF-16LE text, followed by binary floats
            
            # Decode header section (look for Variables: keyword)
            try:
                header_text = raw_bytes.decode('utf-16-le', errors='ignore')
            except:
                print("ERROR: Could not decode raw file header as UTF-16LE")
                return False
            
            # Parse header text portion
            lines = header_text.split('\n')
            
            # Extract metadata
            var_index = 0
            data_start_line = 0
            
            for i, line in enumerate(lines):
                line = line.strip()
                
                if line.startswith('Title:'):
                    self.header_info['title'] = line[6:].strip()
                elif line.startswith('Date:'):
                    self.header_info['date'] = line[5:].strip()
                elif line.startswith('Plotname:'):
                    self.header_info['plotname'] = line[9:].strip()
                elif line.startswith('Flags:'):
                    self.header_info['flags'] = line[6:].strip()
                elif line.startswith('No. Variables:'):
                    self.num_variables = int(line.split(':')[1].strip())
                elif line.startswith('No. Points:'):
                    self.num_points = int(line.split(':')[1].strip())
                elif line.startswith('Offset:'):
                    self.header_info['offset'] = float(line.split(':')[1].strip())
                elif line.startswith('Command:'):
                    self.header_info['command'] = line[8:].strip()
                    
                # Parse variable list
                elif line and var_index < self.num_variables:
                    parts = line.split()
                    if len(parts) >= 2 and parts[0].isdigit():
                        var_name = parts[1]
                        self.variable_names.append(var_name)
                        var_index += 1
                        data_start_line = i + 1
            
            if not self.num_variables or not self.num_points:
                print("ERROR: Could not parse num_variables or num_points from header")
                return False
            
            print(f"✓ Parsed header:")
            print(f"  Variables: {self.num_variables}")
            print(f"  Points: {self.num_points}")
            print(f"  Variable names: {self.variable_names[:5]}...")
            
            # Find the binary data start
            # The binary section begins right after the text header
            # We search for a clear boundary
            
            # Convert back to find where text ends and binary begins
            # Typically: last text line ends, then floats begin
            
            # Find first double (8 bytes) by scanning for the binary marker
            # After "Offset:" line, binary data starts
            
            binary_start = self._find_binary_start(raw_bytes)
            if binary_start < 0:
                print("ERROR: Could not locate binary data section")
                return False
            
            print(f"✓ Binary data starts at byte offset: {binary_start}")
            
            # Parse binary data section (IEEE 754 doubles)
            self._parse_binary_data(raw_bytes, binary_start)
            
            return True
            
        except Exception as e:
            print(f"ERROR: {e}")
            return False
    
    def _find_binary_start(self, raw_bytes: bytes) -> int:
        """Locate where binary float data begins in the raw file"""
        
        # LTspice raw format: UTF-16LE text header followed by binary doubles
        # Binary section starts after the text, typically with some alignment padding
        
        # Method 1: Find the "Values:" marker (marks end of variable list)
        text_section = raw_bytes.decode('utf-16-le', errors='ignore')
        values_idx = text_section.find('Values:')
        
        if values_idx >= 0:
            # Convert text position to byte position
            # Each character in text is 2 bytes in UTF-16LE
            byte_offset = values_idx * 2
            
            # The actual binary data begins after the Values: line and its newline
            # Skip forward to find a reasonable alignment
            # Typically 8-byte or 4-byte aligned
            
            # Look ahead for null bytes (line terminator in UTF-16LE)
            search_pos = byte_offset
            while search_pos < len(raw_bytes) - 8:
                # Look for double newline pattern in UTF-16LE (0x0A 0x00 0x0A 0x00)
                if (raw_bytes[search_pos:search_pos+2] == b'\x0A\x00' and 
                    raw_bytes[search_pos+2:search_pos+4] == b'\x0A\x00'):
                    return search_pos + 4
                search_pos += 2
            
            # Fallback: return roughly after header
            return byte_offset + 1000
        
        # Method 2: Estimate from file size
        # If Values: not found, estimate binary start at roughly 2% into file
        # (most of the data is binary floats)
        estimated_start = len(raw_bytes) // 50  # Try 2% mark
        
        return estimated_start
    
    def _parse_binary_data(self, raw_bytes: bytes, start_offset: int):
        """Extract IEEE 754 doubles from binary section"""
        
        pos = start_offset
        
        # Initialize data arrays for each variable
        for var_name in self.variable_names:
            self.data[var_name] = []
        
        # Read num_points sets of num_variables doubles
        doubles_to_read = self.num_points * self.num_variables
        bytes_needed = doubles_to_read * 8
        
        if start_offset + bytes_needed > len(raw_bytes):
            print(f"WARNING: Not enough bytes. Expected {bytes_needed}, have {len(raw_bytes) - start_offset}")
            # Continue anyway, read what we can
        
        point_idx = 0
        while point_idx < self.num_points and pos + 8 <= len(raw_bytes):
            for var_idx in range(self.num_variables):
                if pos + 8 > len(raw_bytes):
                    break
                
                # Read IEEE 754 double (8 bytes, little-endian)
                double_val = struct.unpack('<d', raw_bytes[pos:pos+8])[0]
                self.data[self.variable_names[var_idx]].append(double_val)
                pos += 8
            
            point_idx += 1
        
        print(f"✓ Extracted {point_idx} data points")
        
        # Show sample data
        if self.data:
            first_var = self.variable_names[0]
            if self.data[first_var]:
                print(f"  {first_var}: {self.data[first_var][:3]} ... {self.data[first_var][-3:]}")
    
    def export_csv(self, output_file: str, signals: List[str] = None):
        """Export specified signals as CSV"""
        
        if signals is None:
            signals = self.variable_names[:3]
        
        # Verify signals exist
        valid_signals = [s for s in signals if s in self.data]
        if not valid_signals:
            print(f"ERROR: No valid signals found. Available: {list(self.data.keys())[:10]}")
            return False
        
        try:
            with open(output_file, 'w') as f:
                # Write CSV header
                header = ','.join(valid_signals)
                f.write(header + '\n')
                
                # Write data rows
                num_rows = len(self.data[valid_signals[0]])
                for row_idx in range(num_rows):
                    values = []
                    for signal in valid_signals:
                        if row_idx < len(self.data[signal]):
                            values.append(str(self.data[signal][row_idx]))
                        else:
                            values.append('0')
                    f.write(','.join(values) + '\n')
            
            print(f"\n✓ Exported to {output_file}")
            print(f"  Rows: {num_rows}")
            print(f"  Columns: {', '.join(valid_signals)}")
            return True
            
        except Exception as e:
            print(f"ERROR writing CSV: {e}")
            return False


def main():
    if len(sys.argv) < 2:
        print("Usage: parse_ltspice_raw.py <raw_file> [--signals V(n002) V(n022)] [--output data.csv]")
        sys.exit(1)
    
    raw_file = sys.argv[1]
    signals = ['V(n002)', 'V(n022)']
    output_file = 'ltspice_export.csv'
    
    # Parse command line args
    i = 2
    while i < len(sys.argv):
        if sys.argv[i] == '--signals' and i + 2 < len(sys.argv):
            signals = [sys.argv[i+1], sys.argv[i+2]]
            i += 3
        elif sys.argv[i] == '--output' and i + 1 < len(sys.argv):
            output_file = sys.argv[i+1]
            i += 2
        else:
            i += 1
    
    print("\n╔════════════════════════════════════════════╗")
    print("║     LTspice Raw File Parser (CSV Export)    ║")
    print("╚════════════════════════════════════════════╝\n")
    
    # Parse raw file
    parser = LTspiceRawParser(raw_file)
    if not parser.parse():
        sys.exit(1)
    
    # Show available signals
    print(f"\nAvailable signals ({len(parser.variable_names)} total):")
    for i, var in enumerate(parser.variable_names[:20]):
        print(f"  {i}: {var}")
    if len(parser.variable_names) > 20:
        print(f"  ... and {len(parser.variable_names) - 20} more")
    
    # Export requested signals
    print(f"\nExporting signals: {signals}")
    if parser.export_csv(output_file, signals):
        print("\n✓ READY FOR CONVERSION")
        print(f"Next: python ltspice_converter.py {output_file} --name asic_analog_behavioral")
    else:
        sys.exit(1)


if __name__ == '__main__':
    main()
