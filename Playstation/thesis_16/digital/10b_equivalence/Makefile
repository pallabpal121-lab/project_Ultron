# ==============================================================================
# Logical Equivalence Checking Makefile (Synopsys Formality)
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

LEC_DIR     := $(shell pwd)
DIGITAL_DIR := $(shell dirname $(LEC_DIR))

CONFIG      := $(LEC_DIR)/config/design_setup.tcl
SCRIPT_DIR  := $(LEC_DIR)/scripts
LOG_DIR     := $(LEC_DIR)/logs
REPORT_DIR  := $(LEC_DIR)/reports
WORK_DIR    := $(LEC_DIR)/work

FM_SHELL    := fm_shell
LEC_MODE    ?= rtl_vs_pnr

.PHONY: all lec synth dft pnr gui clean clean-all

define run_lec_mode
	@mkdir -p "$(LOG_DIR)" "$(WORK_DIR)/$(1)" "$(REPORT_DIR)"
	@echo "[INFO] Running Synopsys Formality LEC: $(1)..."
	@cd "$(WORK_DIR)/$(1)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(LEC_DIR)" LEC_MODE="$(1)" \
		    "$(FM_SHELL)" -no_init -f "$(SCRIPT_DIR)/run_lec.tcl" </dev/null |& tee "$(LOG_DIR)/fm_$(1).log"
	@grep -q "Verification SUCCEEDED" "$(LOG_DIR)/fm_$(1).log"
endef

all lec: synth dft pnr
	@echo "[PASS] All Formality equivalence checks passed (rtl_vs_synth, rtl_vs_dft, rtl_vs_pnr)."

synth:
	$(call run_lec_mode,rtl_vs_synth)

dft:
	$(call run_lec_mode,rtl_vs_dft)

pnr:
	$(call run_lec_mode,rtl_vs_pnr)

gui:
	@mkdir -p "$(WORK_DIR)/$(LEC_MODE)"
	@cd "$(WORK_DIR)/$(LEC_MODE)" && \
		env FLOW_ROOT="$(DIGITAL_DIR)" FLOW_CONFIG="$(CONFIG)" \
		    FLOW_RUN_DIR="$(LEC_DIR)" LEC_MODE="$(LEC_MODE)" \
		    "$(FM_SHELL)" -gui -f "$(SCRIPT_DIR)/gui.tcl" &

clean:
	@rm -rf "$(LOG_DIR)"/* "$(WORK_DIR)"/*
	@echo "[INFO] Formality work and logs cleaned (reports preserved)."

clean-all: clean
	@rm -rf "$(REPORT_DIR)"/*
	@echo "[INFO] Formality workspace, logs, and reports cleaned."
