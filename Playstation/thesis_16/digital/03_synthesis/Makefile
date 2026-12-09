# ==============================================================================
# Synthesis Makefile (Synopsys Design Compiler)
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

SYN_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(SYN_DIR))

CONFIG      := $(SYN_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(SYN_DIR)/scripts
LOG_DIR     := $(SYN_DIR)/logs
REPORT_DIR  := $(SYN_DIR)/reports
OUTPUT_DIR  := $(SYN_DIR)/outputs
WORK_DIR    := $(SYN_DIR)/work

DC_SHELL    := dc_shell
DESIGN_VISION := design_vision

define run_dc_stage
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@echo "[INFO] Running Design Compiler stage: $(1)"
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(SYN_DIR)" FLOW_STAGE="$(1)" \
		    "$(DC_SHELL)" -64bit -f "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/dc_$(1).log"
endef

.PHONY: all synth import elaborate compile finish gui clean clean-all

all synth:
	$(call run_dc_stage,all)

import:
	$(call run_dc_stage,import)

elaborate:
	$(call run_dc_stage,elaborate)

compile:
	$(call run_dc_stage,compile)

finish:
	$(call run_dc_stage,finish)

gui:
	@cd "$(WORK_DIR)" && "$(DESIGN_VISION)" &

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] Synthesis work and logs cleaned (reports/outputs preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] Synthesis workspace, reports, and outputs cleaned."
