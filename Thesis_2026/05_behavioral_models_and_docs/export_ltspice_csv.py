#!/usr/bin/env python3
"""
Parse LTspice raw file using the ltspice library and export specific signals as CSV.
"""

import sys
from pathlib import Path
from ltspice.Ltspice import Ltspice

def main():
    if len(sys.argv) < 2:
        print("Usage: python export_ltspice_csv.py <raw_file> [--output output.csv]")
        sys.exit(1)
    
    raw_file = sys.argv[1]
    output_file = 'ltspice_export.csv'
    
    # Parse args
    i = 2
    while i < len(sys.argv):
        if sys.argv[i] == '--output' and i + 1 < len(sys.argv):
            output_file = sys.argv[i + 1]
            i += 2
        else:
            i += 1
    
    print("\n╔════════════════════════════════════════════╗")
    print("║    LTspice Raw File CSV Exporter (ltspice) ║")
    print("╚════════════════════════════════════════════╝\n")
    
    # Load raw file
    try:
        print(f"Loading {raw_file}...")
        ltspice_file = Ltspice(raw_file)
        ltspice_file.parse()
        print(f"✓ Loaded successfully\n")
    except Exception as e:
        print(f"ERROR: {e}")
        sys.exit(1)
    
    # List available signals
    print("Available signals:")
    variable_names = ltspice_file.get_data().keys()
    for i, name in enumerate(list(variable_names)[:20]):
        print(f"  {i}: {name}")
    if len(variable_names) > 20:
        print(f"  ... and {len(variable_names) - 20} more")
    
    # Export requested signals
    signals_to_export = ['V(n002)', 'V(n022)']
    print(f"\nExporting signals: {signals_to_export}")
    
    try:
        # Extract data
        time_data = ltspice_file.get_data('time')
        v_n002 = ltspice_file.get_data('V(n002)')
        v_n022 = ltspice_file.get_data('V(n022)')
        
        # Write CSV
        with open(output_file, 'w') as f:
            f.write('V(n002),V(n022)\n')
            for v2, v22 in zip(v_n002, v_n022):
                f.write(f'{v2},{v22}\n')
        
        print(f"\n✓ Exported to {output_file}")
        print(f"  Rows: {len(v_n002)}")
        print(f"  Signal 1 (V(n002)): min={min(v_n002):.6f}, max={max(v_n002):.6f}")
        print(f"  Signal 2 (V(n022)): min={min(v_n022):.6f}, max={max(v_n022):.6f}")
        
        # Show sample
        print(f"\nSample rows:")
        print(f"  V(n002)={v_n002[0]:.6f}, V(n022)={v_n022[0]:.6f}")
        print(f"  V(n002)={v_n002[len(v_n002)//2]:.6f}, V(n022)={v_n022[len(v_n022)//2]:.6f}")
        print(f"  V(n002)={v_n002[-1]:.6f}, V(n022)={v_n022[-1]:.6f}")
        
        print("\n✓ READY FOR CONVERSION")
        print(f"Next: python ltspice_converter.py {output_file} --name asic_analog_behavioral --resolution 12 --ref 5.0")
        
    except Exception as e:
        print(f"ERROR exporting signals: {e}")
        sys.exit(1)


if __name__ == '__main__':
    main()
