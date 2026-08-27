# ==============================================================================
# Parasitic Extraction Makefile (Synopsys StarRC)
# ==============================================================================

SHELL := /bin/bash

STARRC_DIR  := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(STARRC_DIR))

CONFIG      := $(STARRC_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(STARRC_DIR)/scripts
LOG_DIR     := $(STARRC_DIR)/logs
REPORT_DIR  := $(STARRC_DIR)/reports
OUTPUT_DIR  := $(STARRC_DIR)/outputs
WORK_DIR    := $(STARRC_DIR)/work

STARRC      := starrc_shell

.PHONY: all starrc clean

all starrc:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@echo "[INFO] Running StarRC Parasitic Extraction..."
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(STARRC_DIR)" \
		    "$(STARRC)" -f "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/starrc.log"

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/* "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] StarRC workspace cleaned."
