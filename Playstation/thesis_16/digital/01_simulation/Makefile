# ==============================================================================
# Simulation & UVM Verification Makefile (Synopsys VCS + Verdi)
# ==============================================================================

SHELL := /bin/bash

SIM_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(SIM_DIR))
RTL_DIR     := $(DIGITAL_DIR)/00_rtl
DV_DIR      := $(DIGITAL_DIR)/00_dv

LOG_DIR     := $(SIM_DIR)/logs
REPORT_DIR  := $(SIM_DIR)/reports
WORK_DIR    := $(SIM_DIR)/work

VCS         := vcs
URG         := urg
VERDI       := verdi

RTL_FILE    := $(RTL_DIR)/asic.v
TB_FILE     := $(DV_DIR)/testbenches/asic_tb.v
MODE_TB     := $(DV_DIR)/testbenches/asic_mode_tb.v

UVM_INC := +incdir+$(DV_DIR)/agent/asic_config_agent+$(DV_DIR)/agent/asic_data_agent+$(DV_DIR)/agent/asic_output_agent+$(DV_DIR)/env+$(DV_DIR)/tests+$(DV_DIR)/seq+$(DV_DIR)/tb
UVM_PKGS := \
	$(DV_DIR)/tb/asic_if.sv \
	$(DV_DIR)/agent/asic_config_agent/asic_config_agent_pkg.sv \
	$(DV_DIR)/agent/asic_data_agent/asic_data_agent_pkg.sv \
	$(DV_DIR)/agent/asic_output_agent/asic_output_agent_pkg.sv \
	$(DV_DIR)/env/asic_env_pkg.sv \
	$(DV_DIR)/tests/asic_test_pkg.sv \
	$(DV_DIR)/tb/top.sv

UVM_TESTNAME ?= asic_default_test
TARGET_MODE  ?= 0

.PHONY: all sim sim-mode uvm verdi clean

all: sim uvm

sim:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@echo "[INFO] Compiling and running directed RTL self-checking testbench (VCS)..."
	@cd "$(WORK_DIR)" && \
		"$(VCS)" -full64 -sverilog +v2k -timescale=1ns/1ps \
			-debug_access+all \
			"$(RTL_FILE)" "$(TB_FILE)" \
			-top asic_tb \
			-l "$(LOG_DIR)/vcs_compile.log" \
			-o "$(WORK_DIR)/simv" && \
		"./simv" -l "$(LOG_DIR)/vcs_sim.log"
	@grep -A 10 "SELF-CHECKING TEST SUMMARY" "$(LOG_DIR)/vcs_sim.log" > "$(REPORT_DIR)/sim_summary.rpt" || true

sim-mode:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@echo "[INFO] Running Mode $(TARGET_MODE) verification testbench (VCS)..."
	@cd "$(WORK_DIR)" && \
		"$(VCS)" -full64 -sverilog +v2k -timescale=1ns/1ps \
			+define+TARGET_MODE=$(TARGET_MODE) \
			-debug_access+all \
			"$(RTL_FILE)" "$(MODE_TB)" \
			-top asic_mode_tb \
			-l "$(LOG_DIR)/vcs_mode_compile.log" \
			-o "$(WORK_DIR)/simv_mode" && \
		"./simv_mode" -l "$(LOG_DIR)/vcs_mode_sim.log"

uvm:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)/coverage_text"
	@echo "[INFO] Compiling and running UVM-1.2 regression with merged coverage (VCS)..."
	@cd "$(WORK_DIR)" && \
		"$(VCS)" -full64 -sverilog -timescale=1ns/1ps -ntb_opts uvm-1.2 \
			-cm line+cond+fsm+tgl+branch \
			-cm_dir "$(WORK_DIR)/simv_coverage.vdb" \
			$(UVM_INC) \
			"$(RTL_FILE)" $(UVM_PKGS) \
			-top top \
			-l "$(LOG_DIR)/uvm_compile.log" \
			-o "$(WORK_DIR)/simv_uvm" && \
		"./simv_uvm" -cm line+cond+fsm+tgl+branch \
			-cm_dir "$(WORK_DIR)/simv_coverage.vdb" -cm_name asic_default_test \
			+UVM_TESTNAME=asic_default_test +UVM_VERBOSITY=UVM_LOW \
			-l "$(LOG_DIR)/uvm_default.log" && \
		"./simv_uvm" -cm line+cond+fsm+tgl+branch \
			-cm_dir "$(WORK_DIR)/simv_coverage.vdb" -cm_name asic_full_regression_test \
			+UVM_TESTNAME=asic_full_regression_test +UVM_VERBOSITY=UVM_LOW \
			-l "$(LOG_DIR)/uvm_run.log" && \
		"$(URG)" -dir "$(WORK_DIR)/simv_coverage.vdb" \
			-report "$(REPORT_DIR)/coverage_text" -format text
	@grep -E "UVM_ERROR|UVM_FATAL|Overall Functional Coverage|PWM Pulses Cycle-Verified" "$(LOG_DIR)/uvm_run.log" > "$(REPORT_DIR)/uvm_summary.rpt" || true

verdi:
	@cd "$(WORK_DIR)" && "$(VERDI)" -ssf "$(WORK_DIR)/waveform.fsdb" &

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/* "$(REPORT_DIR)"/*
	@echo "[INFO] Simulation workspace cleaned."
