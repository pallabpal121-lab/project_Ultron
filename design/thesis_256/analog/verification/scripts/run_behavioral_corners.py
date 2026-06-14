#!/usr/bin/env python3
import os
import sys
import subprocess
import time

def run_cmd(cmd):
    res = subprocess.run(cmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    return res.returncode == 0, res.stdout, res.stderr

def run_corner_sim(name, params):
    here = os.path.dirname(os.path.abspath(__file__))
    project_root = os.path.abspath(os.path.join(here, "../../.."))
    sim_dir = os.path.join(project_root, "mixed_signal/simulation_archive")
    
    # Read the diagnostic template netlist
    template_path = os.path.join(sim_dir, "analog_diag_256.cir")
    if not os.path.exists(template_path):
        print(f"Error: Base diagnostic file not found at: {template_path}")
        return False, "Base netlist missing"
        
    with open(template_path, 'r') as f:
        content = f.read()
        
    # Replace SW_MUX Ron
    content = content.replace("Ron=10", f"Ron={params['Ron']}")
    
    # Replace Op-Amp macromodel parameters
    old_opamp = "level1 Avol=1000 GBW=10Meg Vos=0"
    new_opamp = f"level1 Avol={params['Avol']} GBW={params['GBW']} Vos={params['Vos']}"
    content = content.replace(old_opamp, new_opamp)
    
    # Replace VCC rails
    content = content.replace("0 1.8", f"0 {params['Vcc']}")
    
    # Replace ADC thresholds
    content = content.replace("VREF=1.8 VOH=1.8", f"VREF={params['Vcc']} VOH={params['Vcc']}")
    
    # Output temporary corner file
    corner_filename = f"analog_diag_256_corner_{name}.cir"
    corner_path = os.path.join(sim_dir, corner_filename)
    with open(corner_path, 'w') as f:
        f.write(content)
        
    # Preprocess (inline PWLs)
    inlined_filename = f"analog_diag_256_corner_{name}_inlined.cir"
    inlined_path = os.path.join(sim_dir, inlined_filename)
    
    # Sync with docker mount directory
    run_dir = os.path.join(project_root, "../thesis_256_mixed_sim")
    os.makedirs(run_dir, exist_ok=True)
    
    # Run preprocess locally
    cmd_prep = f"python3 preprocess.py {corner_filename} {inlined_filename}"
    ok, stdout, stderr = run_cmd(f"cd {sim_dir} && {cmd_prep}")
    if not ok:
        return False, f"Preprocessing failed: {stderr}"
        
    # Copy to designs mount
    run_cmd(f"cp {inlined_path} {run_dir}/")
    
    # Run NGSPICE simulation in container
    CONTAINER = "iic-osic-tools_xvnc_uid_1000"
    # Ensure raw output name is corner specific inside control block
    # Modify control block inlined file to write to specific .raw file
    with open(inlined_path, 'r') as f:
        inl_content = f.read()
    raw_filename = f"analog_diag_256_corner_{name}.raw"
    inl_content = inl_content.replace("write analog_diag_256.raw", f"write {raw_filename}")
    with open(inlined_path, 'w') as f:
        f.write(inl_content)
        
    # Copy again after rename update
    run_cmd(f"cp {inlined_path} {run_dir}/")
    
    cmd_sim = f"docker exec -w /foss/designs/thesis_256_mixed_sim {CONTAINER} bash -l -c \"ngspice -b {inlined_filename}\""
    ok, stdout, stderr = run_cmd(cmd_sim)
    if not ok:
        return False, f"Simulation failed: {stderr}"
        
    # Copy raw output back
    raw_path_host = os.path.join(run_dir, raw_filename)
    raw_path_local = os.path.join(sim_dir, raw_filename)
    if os.path.exists(raw_path_host):
        run_cmd(f"cp {raw_path_host} {raw_path_local}")
        
    # Run checkers on this corner raw data
    from verify_afe_gain_settling import verify_afe_gain_settling
    from verify_adc_codes import verify_adc_codes
    
    try:
        # Override specs locally or pass parameters
        # For simplicity, we execute the standard checkers on this corner raw file
        afe_ok, afe_msg = verify_afe_gain_settling(raw_path_local)
        adc_ok, adc_msg = verify_adc_codes(raw_path_local)
        
        # Cleanup temporary files
        os.remove(corner_path)
        os.remove(inlined_path)
        if os.path.exists(raw_path_local):
            os.remove(raw_path_local)
        if os.path.exists(raw_path_host):
            os.remove(raw_path_host)
            
        if afe_ok and adc_ok:
            return True, "PASS"
        else:
            return False, f"FAIL: AFE={afe_msg}, ADC={adc_msg}"
    except Exception as e:
        return False, f"Check crashed: {e}"

def main():
    print("===========================================================================")
    print("                STARTING BEHAVIORAL PVT CORNER SWEEP")
    print("===========================================================================\n")
    
    corners = {
        'Typical (TT)':      {'Vcc': 1.8,  'Ron': 10,  'Avol': 1000, 'GBW': '10Meg', 'Vos': '0'},
        'Slow Speed (SS)':   {'Vcc': 1.62, 'Ron': 100, 'Avol': 500,  'GBW': '2Meg',  'Vos': '15m'},
        'Fast Speed (FF)':   {'Vcc': 1.98, 'Ron': 2,   'Avol': 2000, 'GBW': '20Meg', 'Vos': '-5m'},
        'High Offset (OS)':  {'Vcc': 1.8,  'Ron': 10,  'Avol': 1000, 'GBW': '10Meg', 'Vos': '25m'}
    }
    
    results = []
    overall_pass = True
    
    for name, params in corners.items():
        print(f"Running Corner: {name}...")
        print(f"  Vcc={params['Vcc']}V, Ron={params['Ron']} ohm, Avol={params['Avol']}, GBW={params['GBW']}, Vos={params['Vos']}")
        
        start_time = time.time()
        ok, msg = run_corner_sim(name, params)
        elapsed = time.time() - start_time
        
        status = "PASS" if ok else "FAIL"
        if not ok:
            overall_pass = False
            
        results.append({
            'name': name,
            'status': status,
            'time': elapsed,
            'message': msg
        })
        print(f"  Result: {status} ({msg}) - took {elapsed:.1f}s\n")
        
    # Generate corner report
    here = os.path.dirname(os.path.abspath(__file__))
    report_dir = os.path.abspath(os.path.join(here, "../reports"))
    report_file = os.path.join(report_dir, "behavioral_corners_report.txt")
    
    with open(report_file, "w") as f:
        f.write("===========================================================================\n")
        f.write("                 BEHAVIORAL CORNER AND PVT SIMULATION REPORT\n")
        f.write("===========================================================================\n\n")
        f.write(f"Run Timestamp:  {time.strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write(f"Overall Status: {'PASS' if overall_pass else 'FAIL'}\n\n")
        f.write(f"{'Corner Name':<20} | {'Status':<8} | {'Duration':<10} | {'Message'}\n")
        f.write("-" * 80 + "\n")
        for r in results:
            f.write(f"{r['name']:<20} | {r['status']:<8} | {r['time']:<8.1f}s | {r['message']}\n")
            
    print("===========================================================================")
    print(f"CORNER SWEEP COMPLETE: {'PASS' if overall_pass else 'FAIL'}")
    print(f"Report written to: {report_file}")
    print("===========================================================================")
    
if __name__ == "__main__":
    main()
