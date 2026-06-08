#!/usr/bin/env python3
import sys

def parse_vcd(vcd_path):
    # Time windows in ps (based on actual VCD transitions)
    windows = {
        "Mode 0 (16x16 lanes)": (1200000000, 1400000000),
        "Mode 1 (32x8 lanes)":  (1725000000, 1925000000),
        "Mode 2 (64x4 lanes)":  (2425000000, 2625000000),
        "Mode 3 (128x2 lanes)":  (3500000000, 3700000000),
        "Freeze Mode":           (3725000000, 3925000000)
    }
    
    # Store scope mapping
    id_to_name = {}
    current_scope = []
    
    # Track the active UUT scope signals
    uut_identifiers = set()
    
    # Read VCD file
    print("[INFO] Parsing VCD file to calculate mode-based switching activity...")
    try:
        with open(vcd_path, "r") as f:
            # Step 1: Parse header to build signal mappings
            for line in f:
                line = line.strip()
                if not line:
                    continue
                if line.startswith("$scope"):
                    parts = line.split()
                    current_scope.append(parts[2])
                elif line.startswith("$upscope"):
                    if current_scope:
                        current_scope.pop()
                elif line.startswith("$var"):
                    parts = line.split()
                    if len(parts) >= 5:
                        identifier = parts[3]
                        var_name = parts[4]
                        full_name = ".".join(current_scope) + "." + var_name
                        # We only track signals inside the UUT (uut)
                        if "asic_256_tb.uut" in full_name:
                            uut_identifiers.add(identifier)
                            id_to_name[identifier] = full_name
                elif line.startswith("$enddefinitions"):
                    break
                    
            print(f"[INFO] Monitored UUT signals: {len(uut_identifiers)}")
            
            # Step 2: Track value changes over time
            toggles = {k: 0 for k in windows.keys()}
            current_time = 0
            
            # Parse value changes section
            for line in f:
                line = line.strip()
                if not line:
                    continue
                if line[0] == '#':
                    current_time = int(line[1:])
                    # Stop parsing if we passed the last window
                    if current_time > 4000000000:
                        break
                else:
                    # Value change line (e.g. 1! or b1010 !)
                    if line[0] in ('b', 'r', 'B', 'R'):
                        parts = line.split()
                        if len(parts) == 2:
                            identifier = parts[1]
                        else:
                            continue
                    else:
                        identifier = line[1:]
                    
                    # If the signal is in UUT
                    if identifier in uut_identifiers:
                        # Check which window the timestamp belongs to
                        for mode, (start, end) in windows.items():
                            if start <= current_time < end:
                                toggles[mode] += 1
                                break
    except FileNotFoundError:
        print(f"[ERROR] VCD file not found at: {vcd_path}. Run 'make sim' first.")
        sys.exit(1)

    # Step 3: Print and format the comparison
    print("\n" + "="*65)
    print(" DYNAMIC SWITCHING POWER & ACTIVITY COMPARISON REPORT")
    print("="*65)
    
    # Base toggle rate (toggles/us) for Mode 0
    mode0_toggles = toggles.get("Mode 0 (16x16 lanes)", 0)
    mode0_dur_us = (windows["Mode 0 (16x16 lanes)"][1] - windows["Mode 0 (16x16 lanes)"][0]) / 1000000.0
    mode0_rate = mode0_toggles / mode0_dur_us if mode0_dur_us > 0 else 1.0
    if mode0_rate == 0:
        mode0_rate = 1.0
        
    for mode, (start, end) in windows.items():
        dur_us = (end - start) / 1000000.0 # ps to us
        total_togs = toggles[mode]
        tog_rate = total_togs / dur_us # toggles per us
        
        # Relative power comparison
        rel_power_pct = (tog_rate / mode0_rate) * 100.0
        
        print(f" Mode Name:     {mode}")
        print(f"   Time Window:   {start/1e9:.3f} ms - {end/1e9:.3f} ms ({dur_us:.1f} us)")
        print(f"   Total Toggles: {total_togs} transitions")
        print(f"   Toggle Rate:   {tog_rate:.2f} toggles/us")
        print(f"   Rel. Power:    {rel_power_pct:.2f}% (Baseline Mode 0)")
        print("-"*65)

if __name__ == "__main__":
    parse_vcd("dv/work/waveform.vcd")
