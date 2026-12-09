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
.SHELLFLAGS := -eu -o pipefail -c

MS_DIR     := $(shell pwd)
SCRIPT_DIR := $(MS_DIR)/00_scripts
STEP04_DIR := $(MS_DIR)/04_analysis
STEP05_DIR := $(MS_DIR)/05_chip_gds_integration
PYTHON     := python3 -B
export SCL180_PDK ?= /home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180
CIO250_VERILOG := $(SCL180_PDK)/iopad/cio250/4M1L/verilog/tsl18cio250/zero
CIO250_LIB     := $(SCL180_PDK)/iopad/cio250/4M1L/liberty/tsl18cio250_max.db
DIGITAL_ROOT   := $(MS_DIR)/../digital

.PHONY: all help check control adc pwm behavioral check-chip-top check-lp sim analyze plot gds view clean clean-all

all: check sim gds

check:
	@echo "=== Checking Mixed-Signal Tools ==="
	@command -v vcs >/dev/null 2>&1 || \
		(echo "ERROR: Synopsys 'vcs' not found in PATH. Run 'source ../../../source_eda.sh' first." >&2; exit 1)
	@command -v hspice >/dev/null 2>&1 || \
		(echo "ERROR: Synopsys 'hspice' not found in PATH. Run 'source ../../../source_eda.sh' first." >&2; exit 1)
	@echo "[OK] vcs:     $$(command -v vcs)"
	@echo "[OK] hspice:  $$(command -v hspice)"
	@echo "[OK] python3: $$(python3 --version)"

control: check
	@$(PYTHON) "$(SCRIPT_DIR)/run_mixed_signal_flow.py" --step control

adc:
	@$(PYTHON) "$(SCRIPT_DIR)/run_mixed_signal_flow.py" --step adc

pwm: check
	@$(PYTHON) "$(SCRIPT_DIR)/run_mixed_signal_flow.py" --step pwm

behavioral:
	@command -v vcs >/dev/null 2>&1 || \
		(echo "ERROR: Synopsys 'vcs' not found in PATH. Source ../../../source_eda.sh first." >&2; exit 1)
	@mkdir -p "$(MS_DIR)/03_pwm_closed_loop/work" "$(MS_DIR)/03_pwm_closed_loop/logs"
	@echo "[INFO] Running integrated RTL + behavioral AFE/ADC simulation..."
	@cd "$(MS_DIR)/03_pwm_closed_loop/work" && \
		vcs -full64 -sverilog +v2k -timescale=1ns/1ps \
			"$(MS_DIR)/../digital/00_rtl/asic.v" \
			"$(MS_DIR)/00_testbenches/afe_adc_behavioral_model.sv" \
			"$(MS_DIR)/00_testbenches/tb_asic_behavioral_afe.sv" \
			-top tb_asic_behavioral_afe \
			-l "$(MS_DIR)/03_pwm_closed_loop/logs/behavioral_compile.log" \
			-o "$(MS_DIR)/03_pwm_closed_loop/work/simv_behavioral" && \
		"./simv_behavioral" \
			-l "$(MS_DIR)/03_pwm_closed_loop/logs/behavioral_sim.log"

check-chip-top:
	@command -v vcs >/dev/null 2>&1 || \
		(echo "ERROR: Synopsys 'vcs' not found in PATH. Run 'source ../../../source_eda.sh' first." >&2; exit 1)
	@mkdir -p "$(MS_DIR)/03_pwm_closed_loop/work" "$(MS_DIR)/03_pwm_closed_loop/logs"
	@echo "[INFO] Elaborating structural chip_top + SCL180 cio250 chip_pad_top (VCS)..."
	@cd "$(MS_DIR)/03_pwm_closed_loop/work" && \
		vcs -full64 -sverilog +v2k -timescale=1ns/1ps \
			"$(DIGITAL_ROOT)/00_rtl/asic.v" \
			"$(MS_DIR)/00_rtl/analog_afe_bb.v" \
			"$(MS_DIR)/00_rtl/chip_top.v" \
			-top chip_top \
			-l "$(MS_DIR)/03_pwm_closed_loop/logs/chip_top_compile.log" \
			-o "$(MS_DIR)/03_pwm_closed_loop/work/simv_chip_top" && \
		vcs -full64 -sverilog +v2k -timescale=1ns/1ps \
			"$(DIGITAL_ROOT)/00_rtl/asic.v" \
			"$(MS_DIR)/00_rtl/analog_afe_bb.v" \
			"$(CIO250_VERILOG)/pc3d01.v" \
			"$(CIO250_VERILOG)/pc3o01.v" \
			"$(CIO250_VERILOG)/pc3d00.v" \
			"$(MS_DIR)/00_rtl/chip_top.v" \
			"$(MS_DIR)/00_rtl/chip_pad_top.v" \
			-top chip_pad_top \
			-l "$(MS_DIR)/03_pwm_closed_loop/logs/chip_pad_top_compile.log" \
			-o "$(MS_DIR)/03_pwm_closed_loop/work/simv_chip_pad_top"

check-lp: check-chip-top
	@command -v vc_static_shell >/dev/null 2>&1 || \
		(echo "ERROR: Synopsys 'vc_static_shell' not found in PATH." >&2; exit 1)
	@command -v dc_shell >/dev/null 2>&1 || \
		(echo "ERROR: Synopsys 'dc_shell' not found in PATH." >&2; exit 1)
	@mkdir -p "$(MS_DIR)/03_pwm_closed_loop/work/lp_check" "$(MS_DIR)/03_pwm_closed_loop/logs"
	@echo "[INFO] 1/3 Running VCS UPF (-upf) elaboration on chip_top + chip_top.upf..."
	@cd "$(MS_DIR)/03_pwm_closed_loop/work/lp_check" && \
		vcs -full64 -sverilog +v2k -timescale=1ns/1ps \
			-upf "$(MS_DIR)/00_rtl/chip_top.upf" -power_top chip_top \
			"$(DIGITAL_ROOT)/00_rtl/asic.v" \
			"$(MS_DIR)/00_rtl/analog_afe_bb.v" \
			"$(MS_DIR)/00_rtl/chip_top.v" \
			-top chip_top \
			-l "$(MS_DIR)/03_pwm_closed_loop/logs/chip_top_vcs_upf.log" \
			-o "$(MS_DIR)/03_pwm_closed_loop/work/simv_chip_top_upf"
	@echo "[INFO] 2/3 Running Synopsys VC LP (vc_static_shell check_lp -stage upf) on chip_top & asic UPF..."
	@printf '%s\n' \
		'set_app_var search_path [list . "$(DIGITAL_ROOT)/00_lib"]' \
		'set_app_var link_library "tsl18fs120_scl_ss.db"' \
		'analyze -format verilog { "$(DIGITAL_ROOT)/00_rtl/asic.v" "$(MS_DIR)/00_rtl/analog_afe_bb.v" "$(MS_DIR)/00_rtl/chip_top.v" }' \
		'elaborate chip_top' \
		'read_upf "$(MS_DIR)/00_rtl/chip_top.upf"' \
		'check_lp -stage upf' \
		'report_lp -verbose' \
		'exit' > "$(MS_DIR)/03_pwm_closed_loop/work/lp_check/run_chip_top_vclp.tcl"
	@cd "$(MS_DIR)/03_pwm_closed_loop/work/lp_check" && \
		vc_static_shell -batch -no_ui -no_init -f run_chip_top_vclp.tcl \
			-output_log_file "$(MS_DIR)/03_pwm_closed_loop/logs/chip_top_vclp.log"
	@if grep -qE "Error:|\[Error\]|MESSAGE_SUMMARY:.*[1-9][0-9]* error" "$(MS_DIR)/03_pwm_closed_loop/logs/chip_top_vclp.log"; then \
		echo "ERROR: VC LP reported errors on chip_top.upf; see logs/chip_top_vclp.log" >&2; exit 1; \
	fi
	@printf '%s\n' \
		'set_app_var search_path [list . "$(DIGITAL_ROOT)/00_lib"]' \
		'set_app_var link_library "tsl18fs120_scl_ss.db"' \
		'analyze -format verilog "$(DIGITAL_ROOT)/00_rtl/asic.v"' \
		'elaborate asic' \
		'read_upf "$(DIGITAL_ROOT)/00_config/asic.upf"' \
		'check_lp -stage upf' \
		'report_lp -verbose' \
		'exit' > "$(MS_DIR)/03_pwm_closed_loop/work/lp_check/run_asic_vclp.tcl"
	@cd "$(MS_DIR)/03_pwm_closed_loop/work/lp_check" && \
		vc_static_shell -batch -no_ui -no_init -f run_asic_vclp.tcl \
			-output_log_file "$(MS_DIR)/03_pwm_closed_loop/logs/asic_vclp.log"
	@if grep -qE "Error:|\[Error\]|MESSAGE_SUMMARY:.*[1-9][0-9]* error" "$(MS_DIR)/03_pwm_closed_loop/logs/asic_vclp.log"; then \
		echo "ERROR: VC LP reported errors on asic.upf; see logs/asic_vclp.log" >&2; exit 1; \
	fi
	@echo "[INFO] 3/3 Running Design Compiler link & UPF consistency check (chip_pad_top + chip_top)..."
	@printf '%s\n' \
		'set target_library [list "$(DIGITAL_ROOT)/00_lib/tsl18fs120_scl_ss.db" "$(CIO250_LIB)"]' \
		'set link_library [concat "*" $$target_library]' \
		'analyze -format verilog { "$(DIGITAL_ROOT)/00_rtl/asic.v" "$(MS_DIR)/00_rtl/analog_afe_bb.v" "$(MS_DIR)/00_rtl/chip_top.v" "$(MS_DIR)/00_rtl/chip_pad_top.v" }' \
		'elaborate chip_pad_top' \
		'link' \
		'check_design' \
		'elaborate chip_top' \
		'link' \
		'load_upf "$(MS_DIR)/00_rtl/chip_top.upf"' \
		'check_upf' \
		'exit' > "$(MS_DIR)/03_pwm_closed_loop/work/lp_check/run_dc_pad_upf.tcl"
	@cd "$(MS_DIR)/03_pwm_closed_loop/work/lp_check" && \
		dc_shell -no_gui -f run_dc_pad_upf.tcl -output_log_file "$(MS_DIR)/03_pwm_closed_loop/logs/chip_top_dc_upf.log"
	@if grep -qE "^Error:" "$(MS_DIR)/03_pwm_closed_loop/logs/chip_top_dc_upf.log"; then \
		echo "ERROR: Design Compiler reported errors on chip_pad_top / chip_top.upf; see logs/chip_top_dc_upf.log" >&2; exit 1; \
	fi
	@echo "[PASS] UPF 2.1 + CIO250 pad-frame checks passed (VCS -upf, VC LP, DC link+check_upf)."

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
	       "$(MS_DIR)/03_pwm_closed_loop/behavioral_pwm.csv" \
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
	@echo "  make behavioral - Supplemental RTL simulation with behavioral AFE/ADC"
	@echo "  make check-chip-top - Elaborate structural chip_top & cio250 chip_pad_top (VCS)"
	@echo "  make check-lp  - Run VCS -upf, VC LP (check_lp), & DC link+check_upf"
	@echo "  make analyze   - Step 04: Re-run telemetry analysis & Markdown report"
	@echo "  make gds       - Step 05: Merge digital asic.gds + analog_afe into full GDS"
	@echo "  make view      - Open full chip (asic + analog_afe) in Custom Compiler GUI"
	@echo "  make sim       - Run Steps 01-04 end-to-end"
	@echo "  make all       - Run complete Steps 01-05 end-to-end"
	@echo "  make plot      - Generate optional PNG plots (requires matplotlib)"
	@echo "  make clean     - Clean VCS work and log directories"
	@echo "========================================================================"
