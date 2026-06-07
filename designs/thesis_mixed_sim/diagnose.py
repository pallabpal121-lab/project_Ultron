#!/usr/bin/env python3
import numpy as np
from analyze import parse_raw

def main():
    res = parse_raw("asic_pressure_mixed.raw")
    
    # Print list of all keys
    print("\nAll keys found in raw file:")
    print(", ".join(sorted(res.keys())))
    
    # Helper to print stats
    def print_node_stats(name):
        val = res.get(name)
        if val is not None:
            print(f"  {name}: min={np.min(val):.4f}V, max={np.max(val):.4f}V")
        else:
            print(f"  {name}: NOT FOUND")
            
    print("\n--- Diagnostic Node Voltages ---")
    print_node_stats("p_u1_in")
    print_node_stats("n017")
    print_node_stats("mode")
    print_node_stats("mode_bar")
    print_node_stats("p_u1_out")
    print_node_stats("n014") # gate of M1 (Sensor 5 select)
    print_node_stats("n016") # Sensor 5 voltage node
    
    # Check if there is any point where p_u1_in is non-zero
    p_u1_in = res.get("p_u1_in")
    if p_u1_in is not None:
        above_zero = np.where(p_u1_in > 0.01)[0]
        print(f"\nNumber of points where p_u1_in > 10mV: {len(above_zero)} / {len(p_u1_in)}")
        if len(above_zero) > 0:
            print(f"First time it rises above 10mV: {res['time'][above_zero[0]]*1e6:.2f} us")

if __name__ == "__main__":
    main()
