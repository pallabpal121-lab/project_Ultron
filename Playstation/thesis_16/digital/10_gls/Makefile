# ==============================================================================
# Post-Layout Gate-Level Simulation Makefile (Synopsys VCS)
# Supports full SDF-backannotated timing checks (SS max + FF min) AND
# post-PnR SDF-backannotated serial scan ATPG pattern verification.
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

GLS_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(GLS_DIR))
DV_DIR      := $(DIGITAL_DIR)/00_dv
LIB_DIR     := $(DIGITAL_DIR)/00_lib
PNR_OUT     := $(DIGITAL_DIR)/06_pnr/outputs
SYN_OUT     := $(DIGITAL_DIR)/03_synthesis/outputs
STA_OUT     := $(DIGITAL_DIR)/08_sta/outputs
ATPG_OUT    := $(DIGITAL_DIR)/05_atpg/outputs

LOG_DIR     := $(GLS_DIR)/logs
REPORT_DIR  := $(GLS_DIR)/reports
WORK_DIR    := $(GLS_DIR)/work

VCS         := vcs
TMAX        := tmax
STIL2V      := stil2verilog
SCL_VERILOG := $(LIB_DIR)/tsl18fs120_scl.v
SPF_FILE    := $(DIGITAL_DIR)/04_dft/outputs/asic_scan.spf
TB_FILE     := $(DV_DIR)/testbenches/asic_tb.v
ATPG_TB     := $(ATPG_OUT)/asic_patterns_tb.v

.PHONY: all gls gls-ss gls-ff gls-scan gls-zero-delay clean clean-all

all gls: gls-ss gls-ff gls-scan
	@echo "[INFO] All Post-Layout SDF Timing GLS & Scan GLS suites completed."

gls-ss:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@netlist="$(PNR_OUT)/asic.v"; \
	sdf="$(STA_OUT)/asic_ss.sdf"; \
	if [ ! -f "$$netlist" ]; then netlist="$(DIGITAL_DIR)/12_outputs/asic.v"; fi; \
	if [ ! -f "$$sdf" ]; then sdf="$(STA_OUT)/asic.sdf"; fi; \
	if [ ! -f "$$netlist" ] || [ ! -f "$$sdf" ]; then \
		echo "[ERROR] Missing netlist ($$netlist) or SS SDF ($$sdf) for timing GLS." >&2; exit 1; \
	fi; \
	echo "[INFO] Running Post-Layout SDF-Backannotated Timing GLS (SS Max Corner: $$sdf)..." ; \
	cd "$(WORK_DIR)" && \
		"$(VCS)" -full64 -sverilog +v2k -timescale=1ns/1ps \
			+define+GATE_SCAN_SIM +define+neg_tchk +neg_tchk -negdelay +sdfverbose \
			-sdf max:asic_tb.uut:"$$sdf" \
			-debug_access+all \
			"$(SCL_VERILOG)" "$$netlist" "$(TB_FILE)" \
			-top asic_tb \
			-l "$(LOG_DIR)/gls_ss_compile.log" \
			-o "$(WORK_DIR)/simv_gls_ss" && \
		"./simv_gls_ss" -l "$(LOG_DIR)/gls_sim.log"
	@if grep -qiE "Timing violation|SDF Error" "$(LOG_DIR)/gls_sim.log" || \
	    ! grep -q "Total errors: 0" "$(LOG_DIR)/gls_ss_compile.log" || \
	    ! grep -q "RESULT: PASS" "$(LOG_DIR)/gls_sim.log"; then \
		echo "[ERROR] Timing violation, SDF error, or functional failure detected in SS GLS!" >&2; exit 1; \
	fi
	@grep -A 10 "SELF-CHECKING TEST SUMMARY" "$(LOG_DIR)/gls_sim.log" > "$(REPORT_DIR)/gls_summary.rpt"

gls-ff:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@netlist="$(PNR_OUT)/asic.v"; \
	sdf="$(STA_OUT)/asic_ff.sdf"; \
	if [ ! -f "$$netlist" ]; then netlist="$(DIGITAL_DIR)/12_outputs/asic.v"; fi; \
	if [ ! -f "$$sdf" ] || [ ! -f "$$netlist" ]; then \
		echo "[ERROR] Missing netlist ($$netlist) or FF SDF ($$sdf) for hold timing GLS." >&2; exit 1; \
	fi; \
	echo "[INFO] Running Post-Layout SDF-Backannotated Timing GLS (FF Min/Hold Corner: $$sdf)..." ; \
	cd "$(WORK_DIR)" && \
		"$(VCS)" -full64 -sverilog +v2k -timescale=1ns/1ps \
			+define+GATE_SCAN_SIM +define+neg_tchk +neg_tchk -negdelay +sdfverbose \
			-sdf min:asic_tb.uut:"$$sdf" \
			-debug_access+all \
			"$(SCL_VERILOG)" "$$netlist" "$(TB_FILE)" \
			-top asic_tb \
			-l "$(LOG_DIR)/gls_ff_compile.log" \
			-o "$(WORK_DIR)/simv_gls_ff" && \
		"./simv_gls_ff" -l "$(LOG_DIR)/gls_ff_sim.log"
	@if grep -qiE "Timing violation|SDF Error" "$(LOG_DIR)/gls_ff_sim.log" || \
	    ! grep -q "Total errors: 0" "$(LOG_DIR)/gls_ff_compile.log" || \
	    ! grep -q "RESULT: PASS" "$(LOG_DIR)/gls_ff_sim.log"; then \
		echo "[ERROR] Timing violation, SDF error, or functional failure detected in FF GLS!" >&2; exit 1; \
	fi
	@grep -A 10 "SELF-CHECKING TEST SUMMARY" "$(LOG_DIR)/gls_ff_sim.log" > "$(REPORT_DIR)/gls_ff_summary.rpt"

gls-scan:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@netlist="$(PNR_OUT)/asic.v"; \
	sdf="$(STA_OUT)/asic_ss.sdf"; \
	if [ ! -f "$$netlist" ]; then netlist="$(DIGITAL_DIR)/12_outputs/asic.v"; fi; \
	if [ ! -f "$$sdf" ]; then sdf="$(STA_OUT)/asic.sdf"; fi; \
	if [ ! -f "$(SPF_FILE)" ] || [ ! -f "$$netlist" ] || [ ! -f "$$sdf" ]; then \
		echo "[ERROR] Missing SPF ($(SPF_FILE)), netlist ($$netlist), or SDF ($$sdf) for post-layout scan GLS." >&2; exit 1; \
	fi; \
	echo "[INFO] Generating Post-PnR Scan ATPG Patterns for Reordered Chain ($$netlist)..." ; \
	cd "$(WORK_DIR)" && \
		SYNOPSYS_DIR="$$(dirname "$$(dirname "$$(command -v $(TMAX))")")"; \
		printf '%s\n' \
			'read_netlist -library "$(SCL_VERILOG)"' \
			"read_netlist \"$$netlist\"" \
			'run_build_model asic' \
			'add_clocks 0 clk' \
			'add_clocks 0 rst' \
			'run_drc "$(SPF_FILE)"' \
			'report_rules -fail' \
			'set_faults -model stuck' \
			'add_faults -all' \
			'run_atpg -auto' \
			'report_summaries' \
			'write_patterns "$(WORK_DIR)/asic_postpnr.stil" -format stil -replace' \
			'quit -force' > "$(WORK_DIR)/gen_postpnr_atpg.tcl"; \
		env SYNOPSYS="$$SYNOPSYS_DIR" "$(TMAX)" -shell "$(WORK_DIR)/gen_postpnr_atpg.tcl" > "$(LOG_DIR)/gls_scan_atpg.log" 2>&1 && \
		env SYNOPSYS="$$SYNOPSYS_DIR" "$(STIL2V)" "$(WORK_DIR)/asic_postpnr.stil" "$(WORK_DIR)/asic_postpnr_tb" -replace > "$(LOG_DIR)/gls_scan_stil2v.log" 2>&1; \
	echo "[INFO] Running Post-Layout SDF-Backannotated ATPG Scan Pattern Simulation..." ; \
	cd "$(WORK_DIR)" && \
		"$(VCS)" -full64 -sverilog +v2k -timescale=1ns/1ps \
			+define+neg_tchk +neg_tchk -negdelay +sdfverbose \
			-sdf max:asic_test.dut:"$$sdf" \
			"$(SCL_VERILOG)" "$$netlist" "$(WORK_DIR)/asic_postpnr_tb.v" \
			-top asic_test \
			-l "$(LOG_DIR)/gls_scan_compile.log" \
			-o "$(WORK_DIR)/simv_gls_scan" && \
		"./simv_gls_scan" +tmax_serial -l "$(LOG_DIR)/gls_scan_sim.log"
	@if grep -qiE "Timing violation|SDF Error" "$(LOG_DIR)/gls_scan_sim.log" || \
	    ! grep -q "Total errors: 0" "$(LOG_DIR)/gls_scan_compile.log" || \
	    ! grep -q "completed with 0 mismatches" "$(LOG_DIR)/gls_scan_sim.log"; then \
		echo "[ERROR] Timing violation, SDF error, or scan mismatch detected in Post-Layout Scan GLS!" >&2; exit 1; \
	fi
	@{ \
		grep -A 16 "Uncollapsed Stuck Fault Summary Report" "$(LOG_DIR)/gls_scan_atpg.log" | tail -n 17; \
		echo ""; \
		tail -n 15 "$(LOG_DIR)/gls_scan_sim.log"; \
	} > "$(REPORT_DIR)/gls_scan_summary.rpt"

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] GLS work and logs cleaned (reports preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/*
	@echo "[INFO] GLS work, logs, and reports cleaned."
