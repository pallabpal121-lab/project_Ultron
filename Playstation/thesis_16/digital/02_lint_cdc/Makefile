# ==============================================================================
# RTL Lint & CDC Verification Makefile (Synopsys VC SpyGlass)
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

LINT_CDC_DIR := $(shell pwd)
DIGITAL_DIR  := $(shell dirname $(LINT_CDC_DIR))

CONFIG       := $(LINT_CDC_DIR)/config/design_setup.tcl
SCRIPT_DIR   := $(LINT_CDC_DIR)/scripts
LOG_DIR      := $(LINT_CDC_DIR)/logs
REPORT_DIR   := $(LINT_CDC_DIR)/reports
WORK_DIR     := $(LINT_CDC_DIR)/work

VC_STATIC    := vc_static_shell

.PHONY: all lint cdc lint-cdc clean clean-all

all lint-cdc: lint cdc
	@cat "$(LOG_DIR)/vc_static_lint.log" "$(LOG_DIR)/vc_static_cdc.log" > "$(LOG_DIR)/vc_static.log"
	@if grep -q "py_exec" "$(LOG_DIR)/vc_static.log"; then \
		echo "[BLOCKED] VC SpyGlass RTL lint failed to execute because helper 'py_exec' is missing." >&2; \
		exit 1; \
	fi
	@if grep -Eq "^[[:space:]]*Total[[:space:]]+([1-9][0-9]*[[:space:]]+[0-9]+|[0-9]+[[:space:]]+[1-9][0-9]*)[[:space:]]+[0-9]+[[:space:]]+[0-9]+" "$(REPORT_DIR)/lint_summary.rpt" 2>/dev/null; then \
		echo "[FAIL] VC SpyGlass RTL lint reported fatals or errors. See $(REPORT_DIR)/lint.rpt" >&2; \
		exit 1; \
	fi

lint:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)/lint" "$(REPORT_DIR)"
	@echo "[INFO] Running Synopsys VC SpyGlass RTL Lint analysis..."
	@cd "$(WORK_DIR)/lint" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(LINT_CDC_DIR)" FLOW_MODE="lint" \
		    "$(VC_STATIC)" -batch -f "$(SCRIPT_DIR)/run_lint_cdc.tcl" |& tee "$(LOG_DIR)/vc_static_lint.log"

cdc:
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)/cdc" "$(REPORT_DIR)"
	@echo "[INFO] Running Synopsys VC SpyGlass CDC analysis..."
	@cd "$(WORK_DIR)/cdc" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(LINT_CDC_DIR)" FLOW_MODE="cdc" \
		    "$(VC_STATIC)" -batch -f "$(SCRIPT_DIR)/run_lint_cdc.tcl" |& tee "$(LOG_DIR)/vc_static_cdc.log"

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] Lint/CDC work and logs cleaned (reports preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/*
	@echo "[INFO] Lint/CDC workspace and reports cleaned."
