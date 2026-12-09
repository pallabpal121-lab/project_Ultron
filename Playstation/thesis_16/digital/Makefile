# ==============================================================================
# Master Digital ASIC Flow Orchestrator Makefile (Synopsys SCL 180nm)
# ==============================================================================

SHELL := /bin/bash

DIGITAL_DIR := $(shell pwd)
CONFIG      := $(DIGITAL_DIR)/00_config/design_setup.tcl

SUBDIRS := 01_simulation 02_lint_cdc 03_synthesis 04_dft 05_atpg 06_pnr 07_extraction 08_sta 09_physical_verification 10_gls 10b_equivalence

.PHONY: all flow help check preflight sim sim-mode uvm uvm-afe verdi lint-cdc \
        synth dc dc-gui dft atpg pnr icc2 icc2-init icc2-place icc2-cts icc2-route icc2-finish icc2-gui \
        starrc sta sta-prelayout pt pt-gui icv gls lec fm formality fm-gui summary clean clean-all

# Complete sequential signoff flow
all flow:
	@bash "$(DIGITAL_DIR)/00_run_entire_flow.sh"

# Tool binaries check
check:
	@echo "=== Checking Synopsys EDA Tool Binaries ==="
	@for tool in vcs urg vc_static_shell dc_shell pt_shell tmax stil2verilog icc2_shell StarXtract grdgenxo icv icv_nettran fm_shell; do \
		if ! command -v $$tool >/dev/null 2>&1; then \
			echo "ERROR: Missing tool '$$tool' in PATH. Run 'source ../../../source_eda.sh' first." >&2; \
			exit 1; \
		fi; \
	done
	@echo "All required Synopsys EDA tools found."

preflight: check
	@bash "$(DIGITAL_DIR)/00_preflight_check.sh"

# Stage 01: VCS RTL & UVM Simulation
sim: check
	@$(MAKE) -C 01_simulation sim
	@mkdir -p 11_reports/01_simulation
	@cp -f 01_simulation/reports/* 11_reports/01_simulation/ 2>/dev/null || true
	@cp -f 01_simulation/logs/vcs_sim.log 11_reports/01_simulation/ 2>/dev/null || true

sim-mode: check
	@$(MAKE) -C 01_simulation sim-mode

uvm: check
	@$(MAKE) -C 01_simulation uvm
	@mkdir -p 11_reports/01_simulation
	@cp -rf 01_simulation/reports/* 11_reports/01_simulation/ 2>/dev/null || true
	@cp -f 01_simulation/logs/uvm_run.log 01_simulation/logs/uvm_default.log 11_reports/01_simulation/ 2>/dev/null || true

uvm-afe: check
	@$(MAKE) -C 01_simulation uvm-afe
	@mkdir -p 11_reports/01_simulation
	@cp -rf 01_simulation/reports/coverage_behavioral_afe 01_simulation/reports/uvm_behavioral_afe_summary.rpt 11_reports/01_simulation/ 2>/dev/null || true
	@cp -f 01_simulation/logs/uvm_behavioral_afe.log 11_reports/01_simulation/ 2>/dev/null || true

verdi: check
	@$(MAKE) -C 01_simulation verdi

# Stage 02: VC SpyGlass RTL Lint & CDC
lint-cdc: check
	@rc=0; $(MAKE) -C 02_lint_cdc all || rc=$$?; \
	mkdir -p 11_reports/02_lint_cdc; \
	cp -f 02_lint_cdc/reports/* 11_reports/02_lint_cdc/ 2>/dev/null || true; \
	cp -f 02_lint_cdc/logs/vc_static.log 11_reports/02_lint_cdc/ 2>/dev/null || true; \
	exit $$rc

# Stage 03: Design Compiler Logic Synthesis
synth dc: check preflight
	@$(MAKE) -C 03_synthesis synth
	@mkdir -p 12_outputs/03_synthesis 11_reports/03_synthesis
	@cp -f 03_synthesis/outputs/* 12_outputs/ 2>/dev/null || true
	@cp -f 03_synthesis/outputs/* 12_outputs/03_synthesis/ 2>/dev/null || true
	@cp -f 03_synthesis/reports/* 11_reports/03_synthesis/ 2>/dev/null || true

dc-gui: check
	@$(MAKE) -C 03_synthesis gui

# Stage 04: TestMAX DFT Scan Chain Insertion
dft: check preflight
	@$(MAKE) -C 04_dft dft
	@mkdir -p 12_outputs/04_dft 11_reports/04_dft
	@cp -f 04_dft/outputs/* 12_outputs/ 2>/dev/null || true
	@cp -f 04_dft/outputs/* 12_outputs/04_dft/ 2>/dev/null || true
	@cp -rf 04_dft/reports/* 11_reports/04_dft/ 2>/dev/null || true

# Stage 05: TestMAX ATPG Pattern Generation
atpg: check preflight
	@$(MAKE) -C 05_atpg atpg
	@mkdir -p 12_outputs/05_atpg 11_reports/05_atpg
	@cp -f 05_atpg/outputs/* 12_outputs/ 2>/dev/null || true
	@cp -f 05_atpg/outputs/* 12_outputs/05_atpg/ 2>/dev/null || true
	@cp -rf 05_atpg/reports/* 11_reports/05_atpg/ 2>/dev/null || true

# Stage 06: IC Compiler II Place & Route
pnr icc2: check preflight
	@$(MAKE) -C 06_pnr pnr
	@mkdir -p 12_outputs/06_pnr 11_reports/06_pnr
	@cp -f 06_pnr/outputs/* 12_outputs/ 2>/dev/null || true
	@cp -f 06_pnr/outputs/* 12_outputs/06_pnr/ 2>/dev/null || true
	@cp -rf 06_pnr/reports/* 11_reports/06_pnr/ 2>/dev/null || true

icc2-init: check preflight
	@$(MAKE) -C 06_pnr init

icc2-place: check preflight
	@$(MAKE) -C 06_pnr place

icc2-cts: check preflight
	@$(MAKE) -C 06_pnr cts

icc2-route: check preflight
	@$(MAKE) -C 06_pnr route

icc2-finish: check preflight
	@$(MAKE) -C 06_pnr finish
	@mkdir -p 12_outputs/06_pnr 11_reports/06_pnr
	@cp -f 06_pnr/outputs/* 12_outputs/ 2>/dev/null || true
	@cp -f 06_pnr/outputs/* 12_outputs/06_pnr/ 2>/dev/null || true
	@cp -rf 06_pnr/reports/* 11_reports/06_pnr/ 2>/dev/null || true

icc2-gui: check
	@$(MAKE) -C 06_pnr gui

# Stage 07: Parasitic RC Extraction (SPEF)
starrc: check preflight
	@$(MAKE) -C 07_extraction starrc
	@mkdir -p 12_outputs/07_extraction 11_reports/07_extraction
	@cp -f 07_extraction/outputs/* 12_outputs/ 2>/dev/null || true
	@cp -f 07_extraction/outputs/* 12_outputs/07_extraction/ 2>/dev/null || true
	@cp -f 07_extraction/reports/* 11_reports/07_extraction/ 2>/dev/null || true

# Stage 08: PrimeTime Static Timing Analysis (Signoff with SPEF by default)
sta pt: check preflight
	@$(MAKE) -C 08_sta sta STA_MODE=signoff
	@mkdir -p 12_outputs/08_sta 11_reports/08_sta
	@cp -f 08_sta/outputs/* 12_outputs/08_sta/ 2>/dev/null || true
	@cp -f 08_sta/reports/* 11_reports/08_sta/ 2>/dev/null || true

sta-prelayout: check preflight
	@$(MAKE) -C 08_sta sta STA_MODE=prelayout
	@mkdir -p 12_outputs/08_sta 11_reports/08_sta
	@cp -f 08_sta/outputs/* 12_outputs/08_sta/ 2>/dev/null || true
	@cp -f 08_sta/reports/* 11_reports/08_sta/ 2>/dev/null || true

pt-gui: check
	@$(MAKE) -C 08_sta gui

# Stage 09: Physical Verification (DRC & PG/LVS Signoff)
icv: check preflight
	@$(MAKE) -C 09_physical_verification icv
	@mkdir -p 11_reports/09_physical_verification
	@cp -f 09_physical_verification/reports/* 11_reports/09_physical_verification/ 2>/dev/null || true

# Stage 10: Post-Layout Gate-Level Simulation
gls: check
	@$(MAKE) -C 10_gls gls
	@mkdir -p 11_reports/10_gls
	@cp -f 10_gls/reports/* 11_reports/10_gls/ 2>/dev/null || true
	@cp -f 10_gls/logs/gls_sim.log 11_reports/10_gls/ 2>/dev/null || true

# Stage 10b: Formality Logical Equivalence Checking (LEC)
lec fm formality: check preflight
	@$(MAKE) -C 10b_equivalence all
	@mkdir -p 11_reports/10b_equivalence
	@cp -f 10b_equivalence/reports/* 11_reports/10b_equivalence/ 2>/dev/null || true
	@cp -f 10b_equivalence/logs/*.log 11_reports/10b_equivalence/ 2>/dev/null || true

fm-gui: check
	@$(MAKE) -C 10b_equivalence gui

# Stage 11: Final Signoff Summary
summary:
	@bash "$(DIGITAL_DIR)/11_generate_final_summary.sh"

clean:
	@for d in $(SUBDIRS); do \
		if [ -f "$$d/Makefile" ]; then \
			$(MAKE) -C $$d clean; \
		fi; \
	done
	@echo "[INFO] All stage work and log directories cleaned (reports/outputs preserved)."

clean-all:
	@for d in $(SUBDIRS); do \
		if [ -f "$$d/Makefile" ]; then \
			$(MAKE) -C $$d clean-all 2>/dev/null || $(MAKE) -C $$d clean; \
		fi; \
	done
	@rm -rf 12_outputs/* 11_reports/*
	@echo "[INFO] Cleaned consolidated signoff outputs and reports."

help:
	@echo "========================================================================"
	@echo "Thesis 16 Digital ASIC Flow (Synopsys SCL 180nm)"
	@echo "========================================================================"
	@echo "  Master Targets:"
	@echo "    make preflight      - Validate tools, licenses, PDK libraries, RTL & SDC"
	@echo "    make sim            - Step 01a: VCS directed self-checking RTL testbench"
	@echo "    make uvm            - Step 01b: VCS UVM-1.2 testbench + coverage report"
	@echo "    make uvm-afe        - Step 01c: Behavioral AFE/ADC UVM integration test (supplemental)"
	@echo "    make lint-cdc       - Step 02:  VC SpyGlass RTL Lint & CDC checks"
	@echo "    make synth          - Step 03:  Design Compiler logic synthesis"
	@echo "    make dft            - Step 04:  TestMAX DFT scan chain insertion"
	@echo "    make atpg           - Step 05:  TestMAX ATPG fault pattern generation"
	@echo "    make pnr            - Step 06:  IC Compiler II Place & Route + GDSII"
	@echo "    make starrc         - Step 07:  Parasitic RC extraction (SPEF)"
	@echo "    make sta            - Step 08:  PrimeTime post-layout signoff STA (SPEF)"
	@echo "    make icv            - Step 09:  Physical DRC & PG/LVS signoff verification"
	@echo "    make gls            - Step 10:  VCS post-layout gate-level simulation"
	@echo "    make lec            - Step 10b: Formality RTL-to-Synth/DFT/PnR equivalence check"
	@echo "    make summary        - Step 11:  Generate master signoff summary dashboard"
	@echo "    make all            - Run complete RTL-to-GDSII flow (Steps 00-11)"
	@echo "    make clean          - Clean intermediate logs, work DBs, and stage outputs"
	@echo "========================================================================"
