#!/usr/bin/env bash
# ==============================================================================
# Master Orchestrator: Complete Analog Front-End Characterization Flow
# Runs Steps 01 through 06 sequentially (Synopsys HSPICE, SCL 180nm HV).
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v hspice >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo "      THESIS 16: ANALOG FRONT-END (AFE) CHARACTERIZATION FLOW"
echo "      Technology: SCL 180nm High-Voltage CMOS (VDDA = 3.3 V)"
echo "========================================================================"

bash "$SCRIPT_DIR/01_run_opamp_ac.sh"
bash "$SCRIPT_DIR/02_run_opamp_temp_sweep.sh"
bash "$SCRIPT_DIR/03_run_opamp_pvt.sh"
bash "$SCRIPT_DIR/04_run_afe_pressure.sh"
bash "$SCRIPT_DIR/05_run_afe_temperature_mux.sh"
bash "$SCRIPT_DIR/05b_run_level_shifter.sh"
bash "$SCRIPT_DIR/06_generate_summary.sh"
