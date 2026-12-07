# ==============================================================================
# Master Top-Level Makefile for Thesis 16 (16-Sensor Reconfigurable ASIC)
# ==============================================================================

SHELL := /bin/bash

.PHONY: all help check preflight digital analog mixed-signal clean clean-all

all: check digital analog mixed-signal

check:
	@$(MAKE) -C digital check
	@$(MAKE) -C analog check
	@$(MAKE) -C mixed_signal check

preflight:
	@$(MAKE) -C digital preflight

digital:
	@$(MAKE) -C digital all

analog:
	@$(MAKE) -C analog all

mixed-signal:
	@$(MAKE) -C mixed_signal all

clean:
	@$(MAKE) -C digital clean
	@$(MAKE) -C analog clean
	@$(MAKE) -C mixed_signal clean

clean-all:
	@$(MAKE) -C digital clean-all
	@$(MAKE) -C analog clean-all
	@$(MAKE) -C mixed_signal clean-all

help:
	@echo "========================================================================"
	@echo "Thesis 16 - 16-Sensor Reconfigurable Tactile Interface ASIC"
	@echo "Technology: SCL 180nm CMOS (4 Metal, 1 Poly)"
	@echo "========================================================================"
	@echo "  make check         - Verify Synopsys EDA tools & environment"
	@echo "  make preflight     - Validate PDK libraries, RTL, SDC, and configs"
	@echo "  make digital       - Run Digital RTL-to-GDSII flow (digital/00..12)"
	@echo "  make analog        - Run Analog HSPICE flow (analog/01..06)"
	@echo "  make mixed-signal  - Run Mixed-Signal & Full-Chip GDS (mixed_signal/01..05)"
	@echo "  make all           - Run Digital, Analog, and Mixed-Signal end-to-end"
	@echo "  make clean         - Clean intermediate logs and work directories"
	@echo "  make clean-all     - Clean all logs, work, outputs, and generated reports"
	@echo "========================================================================"
