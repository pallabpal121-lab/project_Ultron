# ==============================================================================
# ATPG Makefile (Synopsys TestMAX ATPG)
# ==============================================================================

SHELL := /bin/bash

ATPG_DIR    := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(ATPG_DIR))

CONFIG      := $(ATPG_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(ATPG_DIR)/scripts
LOG_DIR     := $(ATPG_DIR)/logs
REPORT_DIR  := $(ATPG_DIR)/reports
OUTPUT_DIR  := $(ATPG_DIR)/outputs
WORK_DIR    := $(ATPG_DIR)/work

TMAX        := tmax

define run_atpg_stage
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@echo "[INFO] Running TestMAX ATPG stage: $(1)"
	@cd "$(WORK_DIR)" && \
		env SYNOPSYS="$$(dirname "$$(dirname "$$(command -v $(TMAX) 2>/dev/null || echo $(TMAX))")")" \
		    FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(ATPG_DIR)" FLOW_STAGE="$(1)" \
		    "$(TMAX)" -shell "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/atpg_$(1).log"
endef

.PHONY: all atpg build drc run finish clean

all atpg:
	$(call run_atpg_stage,all)

build:
	$(call run_atpg_stage,build)

drc:
	$(call run_atpg_stage,drc)

run:
	$(call run_atpg_stage,atpg)

finish:
	$(call run_atpg_stage,finish)

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/* "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] ATPG workspace cleaned."
