# ==============================================================================
# Mixed-Signal Verification & Full-Chip GDS Integration Makefile (Thesis 16)
# Numbered Flow Steps:
#   01: VCS Control Capture (sensor_sel[15:0] & mode -> LTspice PWL waveforms)
#   02: 12-bit ADC Dataset Validation & Verilog Memory Sync
#   03: VCS Closed-Loop PWM Simulation from ADC Vectors
#   04: Telemetry Analysis & Signoff Summary (`04_analysis/`)
#   05: Full-Chip Mixed-Signal GDSII Integration (`05_chip_gds_integration/`)
# ==============================================================================

SHELL := /bin/bash

MS_DIR     := $(shell pwd)
SCRIPT_DIR := $(MS_DIR)/00_scripts
STEP04_DIR := $(MS_DIR)/04_analysis
STEP05_DIR := $(MS_DIR)/05_chip_gds_integration
PYTHON     := python3 -B

.PHONY: all help check control adc pwm sim analyze plot gds view clean clean-all

all: check sim gds

check:
	@echo "=== Checking Mixed-Signal Tools ==="
	@command -v vcs >/dev/null 2>&1 || \
		(echo "ERROR: Synopsys 'vcs' not found in PATH. Source ../../source_eda.sh first." >&2; exit 1)
	@command -v hspice >/dev/null 2>&1 || \
		(echo "ERROR: Synopsys 'hspice' not found in PATH. Source ../../source_eda.sh first." >&2; exit 1)
	@echo "[OK] vcs:     $$(command -v vcs)"
	@echo "[OK] hspice:  $$(command -v hspice)"
	@echo "[OK] python3: $$(python3 --version)"

control: check
	@$(PYTHON) "$(SCRIPT_DIR)/run_mixed_signal_flow.py" --step control

adc:
	@$(PYTHON) "$(SCRIPT_DIR)/run_mixed_signal_flow.py" --step adc

pwm: check
	@$(PYTHON) "$(SCRIPT_DIR)/run_mixed_signal_flow.py" --step pwm

sim: check
	@$(PYTHON) "$(SCRIPT_DIR)/run_mixed_signal_flow.py" --step all

analyze:
	@$(PYTHON) "$(SCRIPT_DIR)/run_mixed_signal_flow.py" --step analyze

plot:
	@$(PYTHON) "$(STEP04_DIR)/04_plot_waveforms.py"

gds:
	@$(PYTHON) "$(STEP05_DIR)/05_build_mixed_signal_gds.py"

view:
	@bash "$(STEP05_DIR)/05_view_chip_layout.sh" &

clean:
	@rm -rf "$(MS_DIR)/01_control_capture/work"/* "$(MS_DIR)/01_control_capture/logs"/* \
	        "$(MS_DIR)/02_adc_interface/work"/* "$(MS_DIR)/02_adc_interface/logs"/* \
	        "$(MS_DIR)/03_pwm_closed_loop/work"/* "$(MS_DIR)/03_pwm_closed_loop/logs"/* \
	        "$(STEP05_DIR)/work_drc" "$(STEP05_DIR)/oa_view"
	@echo "[INFO] Mixed-signal temporary build directories cleaned."

clean-all: clean
	@rm -f "$(MS_DIR)/03_pwm_closed_loop/pwm_output.csv" \
	       "$(STEP04_DIR)/analysis_report.md" "$(STEP04_DIR)/mixed_signal_summary.txt" \
	       "$(STEP05_DIR)/mixed_signal_top.gds" "$(STEP05_DIR)/gds_integration_summary.rpt"
	@echo "[INFO] Mixed-signal outputs and reports cleaned (adc_samples.csv preserved)."

help:
	@echo "========================================================================"
	@echo "Thesis 16 Mixed-Signal Verification & Full-Chip GDS Integration"
	@echo "========================================================================"
	@echo "  make check     - Verify VCS & Python toolchain availability"
	@echo "  make control   - Step 01: VCS control capture & LTspice PWL export"
	@echo "  make adc       - Step 02: Validate ADC CSV & sync adc_samples.mem"
	@echo "  make pwm       - Step 03: Closed-loop VCS PWM simulation from ADC vectors"
	@echo "  make analyze   - Step 04: Re-run telemetry analysis & Markdown report"
	@echo "  make gds       - Step 05: Merge digital asic.gds + analog_afe into full GDS"
	@echo "  make view      - Open full chip (asic + analog_afe) in Custom Compiler GUI"
	@echo "  make sim       - Run Steps 01-04 end-to-end"
	@echo "  make all       - Run complete Steps 01-05 end-to-end"
	@echo "  make plot      - Generate optional PNG plots (requires matplotlib)"
	@echo "  make clean     - Clean VCS work and log directories"
	@echo "========================================================================"
