# ==============================================================================
# Static Timing Analysis Makefile (Synopsys PrimeTime)
# ==============================================================================

SHELL := /bin/bash

PT_DIR      := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(PT_DIR))

CONFIG      := $(PT_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(PT_DIR)/scripts
LOG_DIR     := $(PT_DIR)/logs
REPORT_DIR  := $(PT_DIR)/reports
OUTPUT_DIR  := $(PT_DIR)/outputs
WORK_DIR    := $(PT_DIR)/work

PT_SHELL    := pt_shell

define run_pt_stage
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@echo "[INFO] Running PrimeTime STA stage: $(1)"
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(PT_DIR)" FLOW_STAGE="$(1)" \
		    "$(PT_SHELL)" -f "$(SCRIPT_DIR)/run_stage.tcl" |& tee "$(LOG_DIR)/pt_$(1).log"
endef

.PHONY: all sta read_design read_constraints update_timing report_timing gui clean

all sta:
	$(call run_pt_stage,all)

read_design:
	$(call run_pt_stage,read_design)

read_constraints:
	$(call run_pt_stage,read_constraints)

update_timing:
	$(call run_pt_stage,update_timing)

report_timing:
	$(call run_pt_stage,report_timing)

gui:
	@cd "$(WORK_DIR)" && "$(PT_SHELL)" -gui &

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/* "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] PrimeTime workspace cleaned."
