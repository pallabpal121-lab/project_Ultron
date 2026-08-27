# ==============================================================================
# Simulation Makefile (Synopsys VCS)
# ==============================================================================

SHELL := /bin/bash

SIM_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(SIM_DIR))
RTL_DIR     := $(DIGITAL_DIR)/rtl
DV_DIR      := $(DIGITAL_DIR)/dv
LIB_DIR     := $(DIGITAL_DIR)/lib

LOG_DIR     := $(SIM_DIR)/logs
REPORT_DIR  := $(SIM_DIR)/reports
WORK_DIR    := $(SIM_DIR)/work

VCS         := vcs
VERDI       := verdi

RTL_FILES   := $(RTL_DIR)/asic_256.v
TB_FILE     := $(DV_DIR)/testbenches/asic_256_tb.v
MODE_TB     := $(DV_DIR)/testbenches/asic_256_mode_tb.v

.PHONY: all sim sim-mode verdi clean

all: sim

sim:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@echo "[INFO] Compiling and running RTL Simulation with VCS..."
	@cd "$(WORK_DIR)" && \
		"$(VCS)" -sverilog -full64 +v2k -timescale=1ns/1ps \
			-debug_access+all -kdb \
			"$(RTL_FILES)" "$(TB_FILE)" \
			-l "$(LOG_DIR)/vcs_compile.log" \
			-o "$(WORK_DIR)/simv" && \
		"./simv" -l "$(LOG_DIR)/vcs_sim.log"

sim-mode:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@echo "[INFO] Compiling and running Mode Verification with VCS..."
	@cd "$(WORK_DIR)" && \
		"$(VCS)" -sverilog -full64 +v2k -timescale=1ns/1ps \
			-debug_access+all -kdb \
			"$(RTL_FILES)" "$(MODE_TB)" \
			-l "$(LOG_DIR)/vcs_mode_compile.log" \
			-o "$(WORK_DIR)/simv_mode" && \
		"./simv_mode" -l "$(LOG_DIR)/vcs_mode_sim.log"

verdi:
	@cd "$(WORK_DIR)" && "$(VERDI)" -ssf "$(WORK_DIR)/waveform.fsdb" &

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/* "$(REPORT_DIR)"/*
	@echo "[INFO] Simulation workspace cleaned."
