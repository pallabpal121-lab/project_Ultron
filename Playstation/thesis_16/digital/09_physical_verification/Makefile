# ==============================================================================
# Physical Verification Makefile (Synopsys IC Validator DRC & Transistor LVS)
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

ICV_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(ICV_DIR))

CONFIG      := $(ICV_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(ICV_DIR)/scripts
LOG_DIR     := $(ICV_DIR)/logs
REPORT_DIR  := $(ICV_DIR)/reports
OUTPUT_DIR  := $(ICV_DIR)/outputs
WORK_DIR    := $(ICV_DIR)/work

TCLSH       := tclsh

.PHONY: all icv drc lvs clean clean-all

all icv:
	@command -v icv >/dev/null 2>&1 || { echo "[ERROR] icv not found in PATH!"; exit 1; }
	@command -v icv_nettran >/dev/null 2>&1 || { echo "[ERROR] icv_nettran not found in PATH!"; exit 1; }
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@echo "[INFO] Running Synopsys IC Validator (DRC + Transistor LVS)..."
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(ICV_DIR)" ICV_MODE="all" \
		    "$(TCLSH)" "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/icv.log"

drc:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(ICV_DIR)" ICV_MODE="drc" \
		    "$(TCLSH)" "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/icv_drc.log"

lvs:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(ICV_DIR)" ICV_MODE="lvs" \
		    "$(TCLSH)" "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/icv_lvs.log"

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] IC Validator work and logs cleaned (reports/outputs preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] IC Validator workspace, reports, and outputs cleaned."
