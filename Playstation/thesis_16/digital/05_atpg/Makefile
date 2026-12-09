# ==============================================================================
# ATPG Makefile (Synopsys TestMAX ATPG)
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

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

.PHONY: all atpg build drc run finish clean clean-all

all atpg:
	$(call run_atpg_stage,all)
	@echo "[INFO] Generating MAX TB Verilog testbench from STIL (stil2verilog)..."
	@env SYNOPSYS="$$(dirname "$$(dirname "$$(command -v $(TMAX) 2>/dev/null || echo $(TMAX))")")" \
		stil2verilog -replace "$(OUTPUT_DIR)/asic_patterns.stil" "$(OUTPUT_DIR)/asic_patterns_tb" | tee "$(LOG_DIR)/stil2verilog.log"
	@if [ -f "$(OUTPUT_DIR)/asic_patterns_tb.v" ]; then \
		echo "[INFO] Validating ATPG patterns via VCS Verilog serial scan simulation..."; \
		cd "$(WORK_DIR)" && \
		vcs -full64 -sverilog +v2k -timescale=1ns/1ps +nospecify +notimingchecks +define+FUNCTIONAL \
			"$(DIGITAL_DIR)/00_lib/tsl18fs120_scl.v" \
			"$(DIGITAL_DIR)/04_dft/outputs/asic_scan.v" \
			"$(OUTPUT_DIR)/asic_patterns_tb.v" \
			-l "$(LOG_DIR)/atpg_sim_compile.log" -o "$(WORK_DIR)/simv_atpg" && \
		./simv_atpg +tmax_serial -l "$(LOG_DIR)/atpg_sim.log" && \
		grep -q "completed with 0 mismatches" "$(LOG_DIR)/atpg_sim.log" && \
		cp "$(LOG_DIR)/atpg_sim.log" "$(REPORT_DIR)/finish/atpg_sim.rpt"; \
	else \
		echo "[ERROR] ATPG testbench was not generated." >&2; exit 1; \
	fi

build:
	$(call run_atpg_stage,build)

drc:
	$(call run_atpg_stage,drc)

run:
	$(call run_atpg_stage,atpg)

finish:
	$(call run_atpg_stage,finish)

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] ATPG work and logs cleaned (reports/outputs preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/* "$(OUTPUT_DIR)"/*
	@echo "[INFO] ATPG workspace, reports, and outputs cleaned."
