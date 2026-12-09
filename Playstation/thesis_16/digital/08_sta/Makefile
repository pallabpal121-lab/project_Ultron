# ==============================================================================
# Static Timing Analysis Makefile (Synopsys PrimeTime Multi-Corner OCV + SI)
# Supports STA_MODE=signoff (post-layout netlist + StarRC SPEF) or STA_MODE=prelayout
# Runs BOTH SS (1.62V, 125C) and FF (1.98V, -40C) corners in signoff/sta targets.
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

PT_DIR      := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(PT_DIR))

CONFIG      := $(PT_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(PT_DIR)/scripts
LOG_DIR     := $(PT_DIR)/logs
REPORT_DIR  := $(PT_DIR)/reports
OUTPUT_DIR  := $(PT_DIR)/outputs
WORK_DIR    := $(PT_DIR)/work

PT_SHELL    := pt_shell
STA_MODE    ?= signoff
STA_CORNER  ?= ss

define run_pt_corner_stage
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)" "$(REPORT_DIR)" "$(OUTPUT_DIR)"
	@echo "[INFO] Running PrimeTime STA stage: $(1) (corner=$(2), mode=$(STA_MODE))"
	@cd "$(WORK_DIR)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(PT_DIR)" FLOW_STAGE="$(1)" \
		    STA_MODE="$(STA_MODE)" STA_CORNER="$(2)" \
		    "$(PT_SHELL)" -f "$(SCRIPT_DIR)/run_stage.tcl" < /dev/null |& tee "$(LOG_DIR)/pt_$(1)_$(2).log"
endef

.PHONY: all sta sta-prelayout sta-ss sta-ff read_design read_constraints update_timing report_timing gui clean clean-all

all sta:
	$(call run_pt_corner_stage,all,ss)
	$(call run_pt_corner_stage,all,ff)
	@env FLOW_RUN_DIR="$(PT_DIR)" STA_MODE="$(STA_MODE)" \
		tclsh "$(SCRIPT_DIR)/summarize_mcmm.tcl" |& tee "$(LOG_DIR)/pt_mcmm_summary.log"
	@cp -f "$(LOG_DIR)/pt_all_ss.log" "$(LOG_DIR)/pt_all.log"

sta-ss:
	$(call run_pt_corner_stage,all,ss)

sta-ff:
	$(call run_pt_corner_stage,all,ff)

sta-prelayout:
	@$(MAKE) sta STA_MODE=prelayout

read_design:
	$(call run_pt_corner_stage,read,$(STA_CORNER))

read_constraints:
	$(call run_pt_corner_stage,constraints,$(STA_CORNER))

update_timing:
	$(call run_pt_corner_stage,update,$(STA_CORNER))

report_timing:
	$(call run_pt_corner_stage,report,$(STA_CORNER))

gui:
	@cd "$(WORK_DIR)" && "$(PT_SHELL)" -gui &

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] PrimeTime work and logs cleaned (reports/outputs preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] PrimeTime workspace, reports, and outputs cleaned."
