# ==============================================================================
# Makefile: Mixed-Signal Verilog-AMS Simulation Flow (Cadence & Synopsys)
# Directory: Playstation/thesis_256/mixed_signal/verilog_ams/sim
# ==============================================================================

SHELL := /bin/bash

SIM_DIR := $(shell pwd)
AMS_DIR := $(SIM_DIR)/..
INC_DIR := $(AMS_DIR)/include
MOD_DIR := $(AMS_DIR)/models
TOP_DIR := $(AMS_DIR)/top
TB_DIR  := $(AMS_DIR)/testbench
RTL_DIR := $(AMS_DIR)/../../digital/rtl

WORK_DIR := $(SIM_DIR)/work
LOG_DIR  := $(SIM_DIR)/logs

VLOG_SOURCES := \
    $(RTL_DIR)/asic_256.v

AMS_SOURCES := \
    $(MOD_DIR)/connect_rules.vams \
    $(MOD_DIR)/mems_pressure_sensor.va \
    $(MOD_DIR)/mems_temperature_sensor.va \
    $(MOD_DIR)/afe_opamp.va \
    $(MOD_DIR)/analog_mux_16to1.va \
    $(MOD_DIR)/sar_adc_12bit.va \
    $(TOP_DIR)/thesis_256_ams_top.vams \
    $(TB_DIR)/tb_thesis_256_ams.vams

RNM_SOURCES := \
    $(MOD_DIR)/thesis_256_rnm.sv \
    $(TB_DIR)/tb_thesis_256_mixed_signal.sv

.PHONY: all help check sim-mixed cadence-ams synopsys-ams clean clean-all

all: check sim-mixed

check:
	@echo "========================================================================"
	@echo "Checking Mixed-Signal EDA Tool Availability (Cadence & Synopsys)"
	@echo "========================================================================"
	@which irun >/dev/null 2>&1 && echo "  Cadence Incisive (irun):   OK ($$(irun -version 2>&1 | head -n 1))" || echo "  Cadence Incisive (irun):   NOT FOUND"
	@which spectre >/dev/null 2>&1 && echo "  Cadence Spectre:           OK ($$(spectre -version 2>&1 | head -n 1))" || echo "  Cadence Spectre:           NOT FOUND"
	@which vcs >/dev/null 2>&1 && echo "  Synopsys VCS:              OK ($$(export VCS_TARGET_ARCH=linux64; vcs -ID 2>&1 | grep 'Compiler version' | head -n 1))" || echo "  Synopsys VCS:              NOT FOUND"
	@which primesim >/dev/null 2>&1 && echo "  Synopsys PrimeSim:         OK" || echo "  Synopsys PrimeSim:         NOT FOUND"
	@echo "========================================================================"

sim-mixed: check
	@echo "[INFO] Running Closed-Loop Mixed-Signal Simulation with Synopsys VCS..."
	@mkdir -p $(WORK_DIR) $(LOG_DIR)
	export VCS_TARGET_ARCH=linux64; \
	vcs -full64 -sverilog +v2k \
	    -debug_access+all \
	    -l $(LOG_DIR)/vcs_mixed_compile.log \
	    -o $(WORK_DIR)/simv_mixed \
	    $(VLOG_SOURCES) \
	    $(RNM_SOURCES)
	@echo "[INFO] Executing simulation..."
	$(WORK_DIR)/simv_mixed -l $(LOG_DIR)/vcs_mixed_run.log

cadence-ams: check
	@echo "[INFO] Launching Cadence Incisive AMS Simulation..."
	@mkdir -p $(WORK_DIR) $(LOG_DIR)
	irun -64bit -ams \
	    -incdir $(INC_DIR) \
	    -vlogext .va \
	    -analogcontrol $(SIM_DIR)/amscontrol.scs \
	    -access +rwc \
	    -cdslib $(SIM_DIR)/cds_ams.lib \
	    -hdlvar $(SIM_DIR)/hdl.var \
	    -log $(LOG_DIR)/cadence_ams.log \
	    $(VLOG_SOURCES) \
	    $(AMS_SOURCES) \
	    -top tb_thesis_256_ams

clean:
	@rm -rf $(WORK_DIR) $(LOG_DIR) INCA_libs simv* *.daidir *.key *.log ncsim* irun*
	@echo "[INFO] Clean completed."

clean-all: clean
	@rm -rf work logs *.vcd *.fsdb
	@echo "[INFO] Full workspace cleaned."

help:
	@echo "========================================================================"
	@echo "Thesis 256 Mixed-Signal Verilog-AMS Flow Commands"
	@echo "========================================================================"
	@echo "  make check        - Verify Cadence & Synopsys simulation tools"
	@echo "  make sim-mixed    - Run full 256-sensor closed-loop mixed-signal simulation"
	@echo "  make cadence-ams  - Run Cadence Incisive AMS Designer (irun -64bit -ams)"
	@echo "  make clean        - Remove build artifacts and temporary files"
	@echo "========================================================================"
