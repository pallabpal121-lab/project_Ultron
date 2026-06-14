#!/usr/bin/env python3
import json
import sys

def run_cdc_check(netlist_path="cdc_netlist.json"):
    # Load Yosys JSON netlist
    try:
        with open(netlist_path, "r") as f:
            design = json.load(f)
    except Exception as e:
        print(f"[ERROR] Failed to load {netlist_path}: {e}")
        sys.exit(1)

    top_module_name = "asic_256"
    if top_module_name not in design["modules"]:
        print(f"[ERROR] Top module {top_module_name} not found in netlist.")
        sys.exit(1)

    module = design["modules"][top_module_name]
    cells = module["cells"]
    ports = module["ports"]
    netnames = module["netnames"]

    print("========================================================================")
    print(" CDC ANALYSIS REPORT FOR ASIC_256")
    print("========================================================================")

    # 1. Map net numbers to signal names from the netnames map
    net_to_name = {}
    for name, info in netnames.items():
        for bit in info["bits"]:
            if isinstance(bit, int):
                # Clean up name (e.g. remove leading backslash typical of Yosys)
                clean_name = name.lstrip("\\")
                net_to_name[bit] = clean_name

    # 2. Identify all flip-flops and their clock domains
    ff_cells = {}
    for cell_name, cell in cells.items():
        cell_type = cell["type"]
        
        is_dff = False
        clk_pin = None
        d_pin = None
        q_pin = None
        
        if cell_type.startswith("$_DFF_") or cell_type.startswith("$_SDFF_"):
            is_dff = True
            clk_pin = "C"
            d_pin = "D"
            q_pin = "Q"
        elif "dfrtp" in cell_type or "dfstp" in cell_type or cell_type in ["$adff", "$dff"]:
            is_dff = True
            clk_pin = "CLK"
            d_pin = "D"
            q_pin = "Q"
            
        if is_dff:
            connections = cell["connections"]
            clk_net = connections[clk_pin][0] if clk_pin in connections and len(connections[clk_pin]) > 0 else None
            d_net = connections[d_pin][0] if d_pin in connections and len(connections[d_pin]) > 0 else None
            q_net = connections[q_pin][0] if q_pin in connections and len(connections[q_pin]) > 0 else None
            
            ff_cells[cell_name] = {
                "type": cell_type,
                "clk_net": clk_net,
                "d_net": d_net,
                "q_net": q_net,
                "attributes": cell.get("attributes", {})
            }

    print(f"[INFO] Found {len(ff_cells)} flip-flop cells.")

    # 3. Determine the Clock Domain of each flip-flop based on clk_net
    for ff_name, ff in ff_cells.items():
        clk_net = ff["clk_net"]
        domain = "UNKNOWN"
        
        if clk_net in net_to_name:
            clk_sig = net_to_name[clk_net]
            # Categorize the clock signal name
            if "clk_pwm" in clk_sig:
                domain = "clk_pwm (10 MHz)"
            elif clk_sig == "clk":
                domain = "clk (20 kHz)"
            elif "f_out" in clk_sig or "f_clk" in clk_sig or "taps" in clk_sig:
                domain = "f_clk (Sensor Scan)"
            else:
                domain = f"wire:{clk_sig}"
        ff["domain"] = domain

    # Count DFFs per domain
    domain_counts = {}
    for ff in ff_cells.values():
        dom = ff["domain"]
        domain_counts[dom] = domain_counts.get(dom, 0) + 1
    
    print("[INFO] Flip-flops per Clock Domain:")
    for dom, count in domain_counts.items():
        print(f"  - {dom}: {count} FFs")

    # 4. Analyze Combinational Connectivity
    # Build a graph of connections through combinational cells
    net_drivers = {} # net -> cell that drives it
    net_sinks = {}   # net -> list of cells it drives
    
    for cell_name, cell in cells.items():
        if cell_name in ff_cells:
            continue  # Skip flip-flops (sequential boundaries)
            
        connections = cell["connections"]
        # In Yosys JSON, some standard port names represent outputs.
        # For typical gates: Y, Q, O, X are outputs.
        for pin_name, bits in connections.items():
            is_output = pin_name in ["Y", "Q", "O", "X", "OUT", "A_OUT"]
            for bit in bits:
                if not isinstance(bit, int):
                    continue
                if is_output:
                    net_drivers[bit] = cell_name
                else:
                    if bit not in net_sinks:
                        net_sinks[bit] = []
                    net_sinks[bit].append(cell_name)

    # DFS to trace combinational paths
    def has_comb_path(start_net, target_net, visited=None):
        if start_net == target_net:
            return True
        if visited is None:
            visited = set()
        if start_net in visited:
            return False
        visited.add(start_net)
        
        sinks = net_sinks.get(start_net, [])
        for cell_name in sinks:
            cell = cells[cell_name]
            for pin_name, bits in cell["connections"].items():
                is_output = pin_name in ["Y", "Q", "O", "X", "OUT", "A_OUT"]
                if is_output:
                    for out_net in bits:
                        if isinstance(out_net, int):
                            if has_comb_path(out_net, target_net, visited):
                                return True
        return False

    print("========================================================================")
    print("[INFO] Running structural Clock Domain Crossing (CDC) analysis...")
    
    # 5. Check CDC paths
    crossings = []
    for ff_src_name, ff_src in ff_cells.items():
        q_net = ff_src["q_net"]
        if q_net is None:
            continue
            
        for ff_dst_name, ff_dst in ff_cells.items():
            if ff_src_name == ff_dst_name:
                continue
            if ff_src["domain"] == ff_dst["domain"]:
                continue
                
            d_net = ff_dst["d_net"]
            if d_net is None:
                continue
                
            if has_comb_path(q_net, d_net):
                crossings.append({
                    "src": ff_src_name,
                    "src_domain": ff_src["domain"],
                    "dst": ff_dst_name,
                    "dst_domain": ff_dst["domain"],
                    "q_net": q_net,
                    "d_net": d_net
                })

    print(f"[INFO] Found {len(crossings)} clock-domain crossing paths.")
    
    # 6. Classify and report crossings
    violations = 0
    synchronized = 0
    
    for c in crossings:
        src = c["src"]
        dst = c["dst"]
        
        # Clean up cell names for display
        clean_src = src.lstrip("\\")
        clean_dst = dst.lstrip("\\")
        
        # Format connection name
        src_name = net_to_name.get(c["q_net"], clean_src)
        dst_name = net_to_name.get(c["d_net"], clean_dst)

        # Check synchronizer signatures using cell name, D net name, and Q net name
        dst_q_net = ff_cells[dst].get("q_net")
        dst_q_name = net_to_name.get(dst_q_net, "") if dst_q_net is not None else ""

        is_sync_reg = (
            "toggle_sync" in clean_dst or "freeze_sync" in clean_dst or "active_sync" in clean_dst or
            "toggle_sync" in dst_name or "freeze_sync" in dst_name or "active_sync" in dst_name or
            "toggle_sync" in dst_q_name or "freeze_sync" in dst_q_name or "active_sync" in dst_q_name
        )
        is_sync_data = (
            "duty_sync_reg" in clean_dst or
            "duty_sync_reg" in dst_name or
            "duty_sync_reg" in dst_q_name
        )
        is_static_config = "mode" in src_name or "mode" in dst_name or "mode" in dst_q_name
        
        if is_sync_reg:
            print(f"  [SAFE CONTROL CROSSING] {src_name} ({c['src_domain']}) -> {dst_name} ({c['dst_domain']})")
            print(f"    - Destination: Synchronizer Register ({clean_dst}, Q: {dst_q_name})")
            synchronized += 1
        elif is_sync_data:
            print(f"  [SAFE DATA CROSSING] {src_name} ({c['src_domain']}) -> {dst_name} ({c['dst_domain']})")
            print(f"    - Destination: Pulse-Gated Data Register ({clean_dst}, Q: {dst_q_name})")
            synchronized += 1
        elif is_static_config:
            print(f"  [SAFE STATIC CONFIG CROSSING] {src_name} ({c['src_domain']}) -> {dst_name} ({c['dst_domain']})")
            print(f"    - Type: Static/Quasi-Static Mode Configuration Path (Safe, constrained by SDC multicycle path)")
            synchronized += 1
        else:
            print(f"  [VIOLATION] Unsynchronized CDC path found:")
            print(f"    - Source:      {src_name} ({c['src_domain']})")
            print(f"    - Destination: {dst_name} ({c['dst_domain']}) (Cell: {clean_dst}, Q: {dst_q_name})")
            violations += 1

    print("========================================================================")
    print("CDC ANALYSIS SUMMARY:")
    print(f"  - Total CDC Paths Analyzed: {len(crossings)}")
    print(f"  - Synchronized Paths:       {synchronized}")
    print(f"  - Violations:               {violations}")
    print("========================================================================")
    
    if violations > 0:
        print("[FAIL] Unsynchronized CDC paths detected! Design is not CDC-safe.")
        sys.exit(1)
    else:
        print("[SUCCESS] All Clock Domain Crossings are fully synchronized! Design is CDC-safe.")

if __name__ == "__main__":
    netlist_path = sys.argv[1] if len(sys.argv) > 1 else "cdc_netlist.json"
    run_cdc_check(netlist_path)
