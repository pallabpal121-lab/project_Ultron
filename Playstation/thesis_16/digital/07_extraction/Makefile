# ==============================================================================
# Parasitic Extraction Makefile (Synopsys StarRC)
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

STARRC_DIR  := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(STARRC_DIR))

CONFIG      := $(STARRC_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(STARRC_DIR)/scripts
LOG_DIR     := $(STARRC_DIR)/logs
REPORT_DIR  := $(STARRC_DIR)/reports
OUTPUT_DIR  := $(STARRC_DIR)/outputs
WORK_DIR    := $(STARRC_DIR)/work

STARRC      := tclsh
STARXTRACT  := StarXtract

.PHONY: all starrc clean clean-all

all starrc:
	@command -v "$(STARXTRACT)" >/dev/null 2>&1 || { echo "[ERROR] StarXtract not found in PATH!"; exit 1; }
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@echo "[INFO] Running StarRC (StarXtract) 3D Coupled RC Extraction..."
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(STARRC_DIR)" \
		    "$(STARRC)" "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/starrc.log"

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] StarRC work and logs cleaned (reports/outputs preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] StarRC workspace, reports, and outputs cleaned."
