# ==============================================================================
# Gate-Level Simulation Makefile (Synopsys VCS)
# ==============================================================================

SHELL := /bin/bash

GLS_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(GLS_DIR))
DV_DIR      := $(DIGITAL_DIR)/dv
LIB_DIR     := $(DIGITAL_DIR)/lib
PNR_OUT     := $(DIGITAL_DIR)/pnr/outputs
SYN_OUT     := $(DIGITAL_DIR)/syn/outputs

LOG_DIR     := $(GLS_DIR)/logs
REPORT_DIR  := $(GLS_DIR)/reports
WORK_DIR    := $(GLS_DIR)/work

VCS         := vcs
SCL_VERILOG := $(LIB_DIR)/tsl18fs120_scl.v
TB_FILE     := $(DV_DIR)/testbenches/asic_256_tb.v

.PHONY: all gls clean

all gls:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@netlist="$(PNR_OUT)/asic_256.v"; \
	if [ ! -f "$$netlist" ]; then \
		netlist="$(SYN_OUT)/asic_256_synth.v"; \
	fi; \
	if [ ! -f "$$netlist" ]; then \
		netlist="$(DIGITAL_DIR)/outputs/asic_256.v"; \
	fi; \
	if [ ! -f "$$netlist" ]; then \
		netlist="$(DIGITAL_DIR)/outputs/asic_256_synth.v"; \
	fi; \
	echo "[INFO] Running Gate-Level Simulation on: $$netlist"; \
	cd "$(WORK_DIR)" && \
		"$(VCS)" -sverilog -full64 +v2k -timescale=1ns/1ps \
			+define+functional +notimingchecks +nospecify +vcs+initreg+random \
			-debug_access+all \
			"$(SCL_VERILOG)" "$$netlist" "$(TB_FILE)" \
			-l "$(LOG_DIR)/gls_compile.log" \
			-o "$(WORK_DIR)/simv_gls" && \
		"./simv_gls" +vcs+initreg+0 -l "$(LOG_DIR)/gls_sim.log"

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/* "$(REPORT_DIR)"/*
	@echo "[INFO] GLS workspace cleaned."
