# ==============================================================================
# Physical Verification Makefile (Synopsys IC Validator)
# ==============================================================================

SHELL := /bin/bash

ICV_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(ICV_DIR))

CONFIG      := $(ICV_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(ICV_DIR)/scripts
LOG_DIR     := $(ICV_DIR)/logs
REPORT_DIR  := $(ICV_DIR)/reports
WORK_DIR    := $(ICV_DIR)/work

TCLSH       := tclsh

.PHONY: all icv drc lvs clean

all icv drc lvs:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@echo "[INFO] Running IC Validator Physical Verification..."
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(ICV_DIR)" \
		    "$(TCLSH)" "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/icv.log"

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/* "$(REPORT_DIR)"/*
	@echo "[INFO] IC Validator workspace cleaned."
