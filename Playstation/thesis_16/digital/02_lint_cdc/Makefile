# ==============================================================================
# RTL Lint & CDC Verification Makefile (Synopsys VC SpyGlass)
# ==============================================================================

SHELL := /bin/bash

LINT_CDC_DIR := $(shell pwd)
DIGITAL_DIR  := $(shell dirname $(LINT_CDC_DIR))

CONFIG       := $(LINT_CDC_DIR)/config/design_setup.tcl
SCRIPT_DIR   := $(LINT_CDC_DIR)/scripts
LOG_DIR      := $(LINT_CDC_DIR)/logs
REPORT_DIR   := $(LINT_CDC_DIR)/reports
WORK_DIR     := $(LINT_CDC_DIR)/work

VC_STATIC    := vc_static_shell

.PHONY: all lint cdc lint-cdc clean

all lint cdc lint-cdc:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)"
	@echo "[INFO] Running Synopsys VC SpyGlass RTL Lint & CDC analysis..."
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(LINT_CDC_DIR)" \
		    "$(VC_STATIC)" -batch -f "$(SCRIPT_DIR)/run_lint_cdc.tcl" |& tee "$(LOG_DIR)/vc_static.log"

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/* "$(REPORT_DIR)"/*
	@echo "[INFO] Lint/CDC workspace cleaned."
