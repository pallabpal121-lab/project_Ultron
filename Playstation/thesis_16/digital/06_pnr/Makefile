# ==============================================================================
# Place & Route Makefile (Synopsys IC Compiler II)
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

PNR_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(PNR_DIR))

CONFIG      := $(PNR_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(PNR_DIR)/scripts
LOG_DIR     := $(PNR_DIR)/logs
REPORT_DIR  := $(PNR_DIR)/reports
OUTPUT_DIR  := $(PNR_DIR)/outputs
WORK_DIR    := $(PNR_DIR)/work

ICC2_SHELL  := icc2_shell
ICC2_GUI    := $(ICC2_SHELL) -gui

define run_icc2_stage
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)/$(1)" "$(OUTPUT_DIR)"
	@echo "[INFO] Running IC Compiler II stage: $(1)"
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(PNR_DIR)" FLOW_STAGE="$(1)" \
		    "$(ICC2_SHELL)" -f "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/icc2_$(1).log"
endef

.PHONY: all pnr init place cts route finish gui clean clean-all

all pnr:
	$(call run_icc2_stage,all)

init:
	$(call run_icc2_stage,init)

place:
	$(call run_icc2_stage,place)

cts:
	$(call run_icc2_stage,cts)

route:
	$(call run_icc2_stage,route)

finish:
	$(call run_icc2_stage,finish)

gui:
	@cd "$(WORK_DIR)" && env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" FLOW_RUN_DIR="$(PNR_DIR)" $(ICC2_GUI) -f "$(SCRIPT_DIR)/gui.tcl" &

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] Place & Route work and logs cleaned (reports/outputs preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] Place & Route workspace, reports, and outputs cleaned."
