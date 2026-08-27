# ==============================================================================
# Master Digital Flow Orchestrator Makefile
# ==============================================================================

SHELL := /bin/bash

DIGITAL_DIR := $(shell pwd)
CONFIG      := $(DIGITAL_DIR)/config/design_setup.tcl

SUBDIRS := sim syn dft atpg pnr pt gls starrc icv

.PHONY: all help check preflight sim vcs synth dc dc-gui sta pt pt-gui \
        dft atpg pnr icc2 icc2-init icc2-place icc2-cts icc2-route icc2-finish icc2-gui \
        gls starrc icv clean clean-all

# Default target
all: preflight sim synth sta dft atpg pnr gls starrc icv

# Tool binaries check
check:
	@echo "=== Checking Synopsys Tool Binaries ==="
	@which vcs dc_shell pt_shell icc2_shell tmax starrc_shell icv >/dev/null 2>&1 || \
		(echo "ERROR: One or more Synopsys EDA tools are missing from PATH. Please run 'source /home/user17/AMS_Project/source_eda.sh'" && exit 1)
	@echo "Tool check complete."

preflight: check
	@echo 'set config "config/design_setup.tcl"; source $$config; puts "PREFLIGHT: Validating design configuration..."; puts "  DESIGN_NAME: $$DESIGN_NAME"; foreach lib $$TARGET_LIBRARY_FILES { if {[file exists $$lib]} { puts "  [file tail $$lib]: OK" } else { error "Missing library: $$lib" } }; foreach rtl $$RTL_FILES { if {[file exists $$rtl]} { puts "  [file tail $$rtl]: OK" } else { error "Missing RTL: $$rtl" } }; foreach sdc $$SDC_FILES { if {[file exists $$sdc]} { puts "  [file tail $$sdc]: OK" } else { error "Missing SDC: $$sdc" } }; puts "PREFLIGHT: All configuration files and paths validated successfully."' | tclsh

# Stage 1: VCS Functional Simulation
sim vcs: check
	@$(MAKE) -C sim sim

sim-mode: check
	@$(MAKE) -C sim sim-mode

verdi: check
	@$(MAKE) -C sim verdi

# Stage 2: Design Compiler Logic Synthesis
synth dc: check preflight
	@$(MAKE) -C syn synth
	@mkdir -p outputs reports
	@cp -ru syn/outputs/* outputs/ 2>/dev/null || true
	@cp -ru syn/reports/* reports/ 2>/dev/null || true

dc-gui: check
	@$(MAKE) -C syn gui

# Stage 3: PrimeTime Static Timing Analysis
sta pt: check preflight
	@$(MAKE) -C pt sta
	@mkdir -p outputs reports
	@cp -ru pt/outputs/* outputs/ 2>/dev/null || true
	@cp -ru pt/reports/* reports/ 2>/dev/null || true

pt-gui: check
	@$(MAKE) -C pt gui

# Stage 4: TestMAX DFT Scan Insertion
dft: check preflight
	@$(MAKE) -C dft dft
	@mkdir -p outputs reports
	@cp -ru dft/outputs/* outputs/ 2>/dev/null || true
	@cp -ru dft/reports/* reports/ 2>/dev/null || true

# Stage 5: TestMAX ATPG Pattern Generation
atpg: check preflight
	@$(MAKE) -C atpg atpg
	@mkdir -p outputs reports
	@cp -ru atpg/outputs/* outputs/ 2>/dev/null || true
	@cp -ru atpg/reports/* reports/ 2>/dev/null || true

# Stage 6: IC Compiler II Place & Route
pnr icc2: check preflight
	@$(MAKE) -C pnr pnr
	@mkdir -p outputs reports
	@cp -ru pnr/outputs/* outputs/ 2>/dev/null || true
	@cp -ru pnr/reports/* reports/ 2>/dev/null || true

icc2-init: check preflight
	@$(MAKE) -C pnr init

icc2-place: check preflight
	@$(MAKE) -C pnr place

icc2-cts: check preflight
	@$(MAKE) -C pnr cts

icc2-route: check preflight
	@$(MAKE) -C pnr route

icc2-finish: check preflight
	@$(MAKE) -C pnr finish
	@mkdir -p outputs reports
	@cp -ru pnr/outputs/* outputs/ 2>/dev/null || true
	@cp -ru pnr/reports/* reports/ 2>/dev/null || true

icc2-gui: check
	@$(MAKE) -C pnr gui

# Stage 7: Post-Layout Gate-Level Simulation (GLS)
gls: check
	@$(MAKE) -C gls gls

# Stage 8: StarRC Parasitic Extraction
starrc: check preflight
	@$(MAKE) -C starrc starrc
	@mkdir -p outputs reports
	@cp -ru starrc/outputs/* outputs/ 2>/dev/null || true
	@cp -ru starrc/reports/* reports/ 2>/dev/null || true

# Stage 9: IC Validator Physical Verification
icv: check preflight
	@$(MAKE) -C icv icv

# Cleaning targets
clean:
	@for d in $(SUBDIRS); do \
		if [ -f "$$d/Makefile" ]; then \
			$(MAKE) -C $$d clean; \
		fi; \
	done
	@echo "[INFO] All submodules cleaned."

clean-all: clean
	@rm -rf outputs/* reports/* logs/* work/*
	@echo "[INFO] Cleaned top-level outputs, reports, logs, and work directories."

help:
	@echo "========================================================================"
	@echo "Thesis 256 Synopsys Digital ASIC Flow (SCL 180nm)"
	@echo "========================================================================"
	@echo "  Individual Tool Directories with their own Makefiles:"
	@echo "    - sim/    : VCS Functional Simulation        (cd sim && make)"
	@echo "    - syn/    : Design Compiler Synthesis        (cd syn && make)"
	@echo "    - pt/     : PrimeTime Timing Analysis        (cd pt && make)"
	@echo "    - dft/    : TestMAX DFT Scan Insertion       (cd dft && make)"
	@echo "    - atpg/   : TestMAX ATPG Pattern Gen         (cd atpg && make)"
	@echo "    - pnr/    : IC Compiler II Place & Route     (cd pnr && make)"
	@echo "    - gls/    : Post-Layout Gate-Level Sim       (cd gls && make)"
	@echo "    - starrc/ : StarRC Parasitic Extraction      (cd starrc && make)"
	@echo "    - icv/    : IC Validator Verification        (cd icv && make)"
	@echo ""
	@echo "  Master Orchestrator Commands:"
	@echo "    make preflight    - Validate environment and libraries"
	@echo "    make sim          - Run RTL functional simulation"
	@echo "    make synth        - Run Design Compiler logic synthesis"
	@echo "    make sta          - Run PrimeTime static timing analysis"
	@echo "    make dft          - Run TestMAX DFT scan insertion"
	@echo "    make atpg         - Run TestMAX ATPG pattern generation"
	@echo "    make pnr          - Run complete IC Compiler II Place & Route"
	@echo "    make gls          - Run post-layout gate-level simulation"
	@echo "    make starrc       - Run StarRC parasitic extraction"
	@echo "    make icv          - Run IC Validator physical verification"
	@echo "    make all          - Run complete flow sequentially"
	@echo "    make clean        - Clean all tool workspaces"
	@echo "========================================================================"
