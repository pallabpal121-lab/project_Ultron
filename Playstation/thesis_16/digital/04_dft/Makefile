# ==============================================================================
# DFT Makefile (Synopsys TestMAX DFT / Design Compiler)
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

DFT_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(DFT_DIR))

CONFIG      := $(DFT_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(DFT_DIR)/scripts
LOG_DIR     := $(DFT_DIR)/logs
REPORT_DIR  := $(DFT_DIR)/reports
OUTPUT_DIR  := $(DFT_DIR)/outputs
WORK_DIR    := $(DFT_DIR)/work

DC_SHELL    := dc_shell

define run_dft_stage
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@echo "[INFO] Running TestMAX DFT stage: $(1)"
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(DFT_DIR)" FLOW_STAGE="$(1)" \
		    "$(DC_SHELL)" -64bit -f "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/dft_$(1).log"
endef

.PHONY: all dft import elaborate dft_setup insert_dft finish clean clean-all

all dft:
	$(call run_dft_stage,all)

import:
	$(call run_dft_stage,import)

elaborate:
	$(call run_dft_stage,elaborate)

dft_setup:
	$(call run_dft_stage,dft_setup)

insert_dft:
	$(call run_dft_stage,insert_dft)

finish:
	$(call run_dft_stage,finish)

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] DFT work and logs cleaned (reports/outputs preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] DFT workspace, reports, and outputs cleaned."
