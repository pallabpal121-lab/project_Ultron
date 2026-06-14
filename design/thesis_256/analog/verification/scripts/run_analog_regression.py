#!/usr/bin/env python3
import sys
import os
import time

# Import verify functions directly
from verify_onehot_select import verify_onehot
from verify_mode_control import verify_mode_control
from verify_mux_output import verify_mux_output
from verify_afe_gain_settling import verify_afe_gain_settling
from verify_adc_codes import verify_adc_codes
from verify_power_modes import verify_power_modes
from verify_spice_logs import verify_spice_log

def main():
    print("===========================================================================")
    print("                     STARTING ANALOG REGRESSION RUN")
    print("===========================================================================\n")
    
    here = os.path.dirname(os.path.abspath(__file__))
    project_root = os.path.abspath(os.path.join(here, "../../.."))
    
    # Path configurations relative to project root
    raw_files = {
        'combined': os.path.join(project_root, "../thesis_256_mixed_sim/asic_combined_mixed_256.raw"),
        'pressure': os.path.join(project_root, "analog/simulations/asic_128_pressure_half.raw"),
        'temperature': os.path.join(project_root, "analog/simulations/asic_128_temperature_half.raw")
    }
    
    # Check which raw files are available
    for key, path in list(raw_files.items()):
        if not os.path.exists(path):
            print(f"Warning: Raw file not found at: {path}")
            # If not in ../designs on host, try looking locally inside simulation_archive
            if key == 'combined':
                fallback = os.path.join(project_root, "mixed_signal/simulation_archive/asic_combined_mixed_256.raw")
                if os.path.exists(fallback):
                    raw_files[key] = fallback
                    print(f"  Using local fallback: {fallback}")
                    continue
            del raw_files[key]
            
    if not raw_files:
        print("Error: No raw simulation databases found. Please run simulations first.")
        sys.exit(1)
        
    print(f"Active raw simulation files to verify: {list(raw_files.keys())}\n")
    
    total_checks = 0
    passed_checks = 0
    failed_checks = 0
    warning_count = 0
    
    suite_details = []
    
    # Check combinations
    test_cases = [
        ('One-Hot Mux Select Check', verify_onehot, ['combined', 'pressure', 'temperature']),
        ('Mode-Based Lane Count Check', verify_mode_control, ['combined', 'pressure', 'temperature']),
        ('Mux Output Signal Tracking', verify_mux_output, ['combined', 'pressure', 'temperature']),
        ('AFE Stage Gain & Settling Check', verify_afe_gain_settling, ['combined', 'pressure', 'temperature']),
        ('ADC Resolution Quantization Check', verify_adc_codes, ['combined', 'pressure', 'temperature']),
        ('Total Power Mode-Wise Check', verify_power_modes, ['combined']),
        ('SPICE Log Error/Warning Check', verify_spice_log, ['pressure', 'temperature'])
    ]
    
    for test_name, checker_fn, target_keys in test_cases:
        for key in target_keys:
            if key not in raw_files:
                warning_count += 1
                suite_details.append(f"{test_name} on {key.upper()}: SKIPPED (Raw file missing)")
                continue
                
            raw_path = raw_files[key]
            total_checks += 1
            print(f"Running: {test_name} on {key.upper()}...")
            
            try:
                passed, msg = checker_fn(raw_path)
                if passed:
                    passed_checks += 1
                    status = "PASS"
                else:
                    failed_checks += 1
                    status = "FAIL"
                suite_details.append(f"{test_name} on {key.upper()}: {status} ({msg})")
            except Exception as e:
                failed_checks += 1
                suite_details.append(f"{test_name} on {key.upper()}: CRASH (Exception: {e})")
                print(f"  Crash while running check: {e}")
                
    # Generate regression summary report
    report_dir = os.path.abspath(os.path.join(here, "../reports"))
    os.makedirs(report_dir, exist_ok=True)
    summary_file = os.path.join(report_dir, "analog_regression_summary.txt")
    
    overall_status = "PASS" if failed_checks == 0 else "FAIL"
    
    with open(summary_file, "w") as f:
        f.write("===========================================================================\n")
        f.write("                 ANALOG FRONT-END REGRESSION TEST SUMMARY\n")
        f.write("===========================================================================\n\n")
        f.write(f"Run Timestamp:        {time.strftime('%Y-%m-%d %H:%M:%S')}\n")
        f.write(f"Verification Status:  {overall_status}\n")
        f.write(f"Total Checks Run:     {total_checks}\n")
        f.write(f"Passed Checks:        {passed_checks}\n")
        f.write(f"Failed Checks:        {failed_checks}\n")
        f.write(f"Warning / Skipped:    {warning_count}\n\n")
        
        f.write("Detailed Test Suite Log:\n")
        f.write("-" * 80 + "\n")
        for detail in suite_details:
            f.write(f" {detail}\n")
        f.write("-" * 80 + "\n\n")
        
        f.write("Individual Reports Location:\n")
        f.write(f"  - One-hot check:       {os.path.join(report_dir, 'verify_onehot_select.rpt')}\n")
        f.write(f"  - Mode-lane check:     {os.path.join(report_dir, 'verify_mode_control.rpt')}\n")
        f.write(f"  - Mux output check:    {os.path.join(report_dir, 'verify_mux_output.rpt')}\n")
        f.write(f"  - AFE gain check:      {os.path.join(report_dir, 'verify_afe_gain_settling.rpt')}\n")
        f.write(f"  - ADC code check:      {os.path.join(report_dir, 'verify_adc_codes.rpt')}\n")
        f.write(f"  - Power budget check:  {os.path.join(report_dir, 'verify_power_modes.rpt')}\n")
        f.write(f"  - SPICE log check:     {os.path.join(report_dir, 'verify_log_*.rpt')}\n")
        
    print("\n===========================================================================")
    print(f"REGRESSION COMPLETE: {overall_status} (Passed {passed_checks}/{total_checks})")
    print(f"Summary written to: {summary_file}")
    print("===========================================================================")
    
    if failed_checks > 0:
        sys.exit(1)
    else:
        sys.exit(0)

if __name__ == "__main__":
    main()
