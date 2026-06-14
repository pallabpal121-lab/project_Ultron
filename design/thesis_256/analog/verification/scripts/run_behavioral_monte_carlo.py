#!/usr/bin/env python3
import os
import sys
import subprocess
import time
import numpy as np

def run_cmd(cmd):
    res = subprocess.run(cmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    return res.returncode == 0, res.stdout, res.stderr

def run_mc_sim(run_idx, params):
    here = os.path.dirname(os.path.abspath(__file__))
    project_root = os.path.abspath(os.path.join(here, "../../.."))
    sim_dir = os.path.join(project_root, "mixed_signal/simulation_archive")
    
    # Read base diagnostic netlist
    template_path = os.path.join(sim_dir, "analog_diag_256.cir")
    if not os.path.exists(template_path):
        return False, "Base netlist missing"
        
    with open(template_path, 'r') as f:
        content = f.read()
        
    # Replace SW_MUX Ron
    content = content.replace("Ron=10", f"Ron={params['Ron']:.2f}")
    
    # Replace Op-Amp macromodel parameters
    old_opamp = "level1 Avol=1000 GBW=10Meg Vos=0"
    # Format offset voltage to SPICE format (e.g. 1.25m or -3.12m)
    vos_spice = f"{params['Vos']*1e3:.4f}m"
    new_opamp = f"level1 Avol={int(params['Avol'])} GBW=10Meg Vos={vos_spice}"
    content = content.replace(old_opamp, new_opamp)
    
    # Replace VCC rails and ADC reference
    content = content.replace("0 1.8", f"0 1.8") # Keep rails at 1.8V
    content = content.replace("VREF=1.8 VOH=1.8", f"VREF={params['Vref']:.4f} VOH=1.8")
    
    # Output temporary Monte Carlo netlist
    mc_filename = f"analog_diag_256_mc_{run_idx}.cir"
    mc_path = os.path.join(sim_dir, mc_filename)
    with open(mc_path, 'w') as f:
        f.write(content)
        
    # Preprocess
    inlined_filename = f"analog_diag_256_mc_{run_idx}_inlined.cir"
    inlined_path = os.path.join(sim_dir, inlined_filename)
    
    run_dir = os.path.join(project_root, "../thesis_256_mixed_sim")
    os.makedirs(run_dir, exist_ok=True)
    
    cmd_prep = f"python3 preprocess.py {mc_filename} {inlined_filename}"
    ok, stdout, stderr = run_cmd(f"cd {sim_dir} && {cmd_prep}")
    if not ok:
        return False, "Preprocessing failed"
        
    # Update control block to write custom raw filename
    with open(inlined_path, 'r') as f:
        inl_content = f.read()
    raw_filename = f"analog_diag_256_mc_{run_idx}.raw"
    inl_content = inl_content.replace("write analog_diag_256.raw", f"write {raw_filename}")
    with open(inlined_path, 'w') as f:
        f.write(inl_content)
        
    # Copy to mount
    run_cmd(f"cp {inlined_path} {run_dir}/")
    
    # Run simulation in container
    CONTAINER = "iic-osic-tools_xvnc_uid_1000"
    cmd_sim = f"docker exec -w /foss/designs/thesis_256_mixed_sim {CONTAINER} bash -l -c \"ngspice -b {inlined_filename}\""
    ok, stdout, stderr = run_cmd(cmd_sim)
    if not ok:
        return False, "Simulation crashed"
        
    # Copy raw back
    raw_path_host = os.path.join(run_dir, raw_filename)
    raw_path_local = os.path.join(sim_dir, raw_filename)
    if os.path.exists(raw_path_host):
        run_cmd(f"cp {raw_path_host} {raw_path_local}")
        
    # Check
    from verify_afe_gain_settling import verify_afe_gain_settling
    from verify_adc_codes import verify_adc_codes
    
    try:
        afe_ok, afe_msg = verify_afe_gain_settling(raw_path_local)
        adc_ok, adc_msg = verify_adc_codes(raw_path_local)
        
        # Cleanup
        os.remove(mc_path)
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
        return False, f"Crash: {e}"

def main():
    print("===========================================================================")
    print("                STARTING BEHAVIORAL MONTE CARLO MISMATCH SWEEP")
    print("===========================================================================\n")
    
    # Sample distributions:
    # Op-amp offset Vos: mean=0, std=5mV
    # Switch Ron: mean=10, std=2 ohm
    # Open-loop gain Avol: mean=1000, std=100
    # ADC reference Vref: mean=1.8, std=10mV
    
    N = 10 # Number of runs
    np.random.seed(42) # Seed for reproducibility
    
    vos_samples = np.random.normal(0.0, 5.0e-3, N)
    ron_samples = np.random.normal(10.0, 2.0, N)
    ron_samples = np.clip(ron_samples, 1.0, 50.0) # avoid negative Ron
    avol_samples = np.random.normal(1000.0, 100.0, N)
    vref_samples = np.random.normal(1.8, 10.0e-3, N)
    
    results = []
    pass_count = 0
    
    for idx in range(N):
        params = {
            'Vos': vos_samples[idx],
            'Ron': ron_samples[idx],
            'Avol': avol_samples[idx],
            'Vref': vref_samples[idx]
        }
        print(f"Running Mismatch Simulation {idx+1}/{N}...")
        print(f"  Vos={params['Vos']*1e3:.2f} mV, Ron={params['Ron']:.2f} ohm, Avol={int(params['Avol'])}, Vref={params['Vref']:.3f} V")
        
        start_time = time.time()
        ok, msg = run_mc_sim(idx, params)
        elapsed = time.time() - start_time
        
        status = "PASS" if ok else "FAIL"
        if ok:
            pass_count += 1
            
        results.append({
            'run': idx + 1,
            'params': params,
            'status': status,
            'time': elapsed,
            'message': msg
        })
        print(f"  Result: {status} ({msg}) - took {elapsed:.1f}s\n")
        
    yield_estimate = (pass_count / N) * 100.0
    
    # Generate Monte Carlo report
    here = os.path.dirname(os.path.abspath(__file__))
    report_dir = os.path.abspath(os.path.join(here, "../reports"))
    report_file = os.path.join(report_dir, "behavioral_monte_carlo_report.txt")
    
    with open(report_file, "w") as f:
        f.write("===========================================================================\n")
        f.write("                 BEHAVIORAL MONTE CARLO MISMATCH REPORT\n")
        f.write("===========================================================================\n\n")
        f.write(f"Run Timestamp:        {time.strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write(f"Total Runs (N):       {N}\n")
        f.write(f"Pass Count:           {pass_count}\n")
        f.write(f"Fail Count:           {N - pass_count}\n")
        f.write(f"Behavioral Yield:     {yield_estimate:.1f} %\n\n")
        
        f.write(f"{'Run':<4} | {'Vos (mV)':<10} | {'Ron (ohm)':<10} | {'Avol':<6} | {'Vref (V)':<10} | {'Status':<6} | {'Message'}\n")
        f.write("-" * 90 + "\n")
        for r in results:
            p = r['params']
            f.write(f"{r['run']:<4} | {p['Vos']*1e3:<10.2f} | {p['Ron']:<10.2f} | {int(p['Avol']):<6} | {p['Vref']:<10.3f} | {r['status']:<6} | {r['message']}\n")
            
    print("===========================================================================")
    print(f"MONTE CARLO SWEEP COMPLETE. Behavioral Yield: {yield_estimate:.1f}%")
    print(f"Report written to: {report_file}")
    print("===========================================================================")
    
if __name__ == "__main__":
    main()
