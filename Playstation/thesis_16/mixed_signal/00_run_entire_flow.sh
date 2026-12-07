#!/usr/bin/env bash
# ==============================================================================
# Master Orchestrator: Complete Mixed-Signal Verification & Chip GDS Integration
# Runs Steps 01 through 05 sequentially.
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v vcs >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

bash "$SCRIPT_DIR/01_run_control_capture.sh"
bash "$SCRIPT_DIR/02_run_adc_interface.sh"
bash "$SCRIPT_DIR/03_run_pwm_closed_loop.sh"
bash "$SCRIPT_DIR/04_run_analysis.sh"
bash "$SCRIPT_DIR/05_run_chip_gds_integration.sh"
