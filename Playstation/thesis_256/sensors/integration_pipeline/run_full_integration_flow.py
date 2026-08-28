#!/usr/bin/env python3
"""
Master Integration Pipeline Runner
File: sensors/integration_pipeline/run_full_integration_flow.py

Description:
  Executes the end-to-end integration and verification flow:
    Step 1: Generate Top-Level Physical 256-Sensor ASIC SPICE Netlist
    Step 2: Run Multi-Channel Dynamic Transient Simulation & Generate Waveform Plots
    Step 3: Verify 4-Mode Reconfiguration & Dual-Modal Thermal Decoupling Accuracy
"""

import os
import sys
import subprocess

def run_step(cmd, desc):
    print(f"\n================================================================================")
    print(f" >>> RUNNING: {desc}")
    print(f"================================================================================")
    res = subprocess.run(cmd, shell=True)
    if res.returncode != 0:
        print(f"[ERROR] Step failed with return code {res.returncode}")
        sys.exit(res.returncode)

def main():
    print("********************************************************************************")
    print("  STARTING 256-SENSOR ASIC INTEGRATION & VERIFICATION PIPELINE")
    print("********************************************************************************")

    # Step 1
    run_step("python3 sensors/integration_pipeline/step1_generate_physical_netlist.py",
             "Step 1: Generating Top-Level Integrated Physical Netlist")

    # Step 2
    run_step("python3 sensors/integration_pipeline/step2_run_analog_transient.py",
             "Step 2: Simulating Multi-Lane Transient Dynamics & Waveforms")

    # Step 3
    run_step("python3 sensors/integration_pipeline/step3_verify_decoupling_and_accuracy.py",
             "Step 3: Validating Multi-Mode Scanning & Thermal Decoupling Accuracy")

    print("\n********************************************************************************")
    print("  INTEGRATION PIPELINE COMPLETED SUCCESSFULLY (ALL CHECKS PASSED)")
    print("********************************************************************************")
    print("Key Generated Deliverables:")
    print("  1. SPICE Netlist: sensors/integration_pipeline/integrated_asic_256.cir")
    print("  2. Waveforms:     sensors/integration_pipeline/integrated_simulation_waveforms.png")
    print("  3. Trans Report:  sensors/integration_pipeline/step2_simulation_summary.txt")
    print("  4. Accuracy Rpt:  sensors/integration_pipeline/step3_decoupling_and_multimode_report.txt")

if __name__ == "__main__":
    main()
