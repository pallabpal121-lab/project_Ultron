# ==============================================================================
# Analog Front-End (AFE) Characterization Makefile (Synopsys HSPICE, SCL 180nm)
# Numbered Steps:
#   01: Op-Amp Nominal AC (TT, 3.3V, 25C)
#   02: Op-Amp Temperature Sweep (-40C to +125C)
#   03: Op-Amp PVT Corners (TT / SS / FF)
#   04: Dual-Channel Pressure AFE (2.0x Gain + ADC)
#   05: 8-to-2 Temperature MUX + AFE (10.0x Gain) + Mode 0/1 Isolation
#   05b: Custom 1.8V <-> 3.3V Boundary Level Shifters (n18/p18 + nhv/phv)
#   06: Signoff Report Generation
# ==============================================================================

SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

ANALOG_DIR  := $(shell pwd)
HSPICE      := hspice
PYTHON      := python3 -B
export SCL180_PDK ?= /home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180

STEP01_DIR  := $(ANALOG_DIR)/01_opamp_ac
STEP02_DIR  := $(ANALOG_DIR)/02_opamp_temp_sweep
STEP03_DIR  := $(ANALOG_DIR)/03_opamp_pvt
STEP04_DIR  := $(ANALOG_DIR)/04_afe_pressure
STEP05_DIR  := $(ANALOG_DIR)/05_afe_temperature_mux
STEP05B_DIR := $(ANALOG_DIR)/05b_level_shifter_1v8_3v3
STEP06_DIR  := $(ANALOG_DIR)/06_reports

.PHONY: all help check opamp-ac opamp-temp opamp-pvt afe-pressure afe-temp level-shifter report clean clean-all

all: check opamp-ac opamp-temp opamp-pvt afe-pressure afe-temp level-shifter report

check:
	@echo "=== Checking Analog Simulation Tool (Synopsys HSPICE) ==="
	@command -v $(HSPICE) >/dev/null 2>&1 || \
		(echo "ERROR: 'hspice' not found in PATH. Run 'source ../../../source_eda.sh' first." >&2; exit 1)
	@echo "[OK] hspice: $$(command -v $(HSPICE))"

opamp-ac:
	@mkdir -p "$(STEP01_DIR)/work"
	@echo "[STEP 01] Running Op-Amp Nominal AC Characterization (TT, 3.3V, 25C)..."
	@cd "$(STEP01_DIR)/work" && "$(HSPICE)" -i "$(STEP01_DIR)/01_opamp_ac_characterization.sp" -o opamp_ac

opamp-temp:
	@mkdir -p "$(STEP02_DIR)/work"
	@echo "[STEP 02] Running Op-Amp Temperature Sweep (-40C to +125C)..."
	@cd "$(STEP02_DIR)/work" && "$(HSPICE)" -i "$(STEP02_DIR)/02_opamp_temp_sweep.sp" -o opamp_temp_sweep

opamp-pvt:
	@mkdir -p "$(STEP03_DIR)/work"
	@echo "[STEP 03] Running Op-Amp PVT Corner Characterization (TT/SS/FF)..."
	@cd "$(STEP03_DIR)/work" && "$(HSPICE)" -i "$(STEP03_DIR)/03_opamp_pvt_characterization.sp" -o opamp_pvt

afe-pressure:
	@mkdir -p "$(STEP04_DIR)/work"
	@echo "[STEP 04] Running Pressure AFE (2.0x Gain) Characterization..."
	@cd "$(STEP04_DIR)/work" && "$(HSPICE)" -i "$(STEP04_DIR)/04_afe_pressure_tb.sp" -o afe_pressure

afe-temp:
	@mkdir -p "$(STEP05_DIR)/work"
	@echo "[STEP 05] Running Full Temperature AFE + Mux + Mode 0/1 Isolation Testbench..."
	@cd "$(STEP05_DIR)/work" && "$(HSPICE)" -i "$(STEP05_DIR)/05_afe_sensor_conditioning_tb.sp" -o afe_sensor_conditioning

level-shifter:
	@mkdir -p "$(STEP05B_DIR)/work"
	@echo "[STEP 05b] Running 1.8V <-> 3.3V Boundary Level-Shifter PVT Characterization..."
	@cd "$(STEP05B_DIR)/work" && "$(HSPICE)" -i "$(STEP05B_DIR)/05b_level_shifter_1v8_3v3.sp" -o level_shifter_1v8_3v3

report:
	@mkdir -p "$(STEP06_DIR)"
	@$(PYTHON) "$(STEP06_DIR)/06_parse_hspice_reports.py"

clean:
	@rm -rf "$(STEP01_DIR)/work"/* "$(STEP02_DIR)/work"/* "$(STEP03_DIR)/work"/* \
	        "$(STEP04_DIR)/work"/* "$(STEP05_DIR)/work"/* "$(STEP05B_DIR)/work"/*
	@echo "[INFO] Analog HSPICE work directories cleaned (reports preserved)."

clean-all: clean
	@rm -f "$(STEP06_DIR)/analog_characterization_summary.rpt"
	@echo "[INFO] Analog HSPICE workspaces and report cleaned."

help:
	@echo "========================================================================"
	@echo "Thesis 16 Analog Front-End Characterization Flow (SCL 180nm, HSPICE)"
	@echo "========================================================================"
	@echo "  make check        - Verify Synopsys HSPICE availability"
	@echo "  make opamp-ac     - Step 01: Nominal TT 25C Middlebrook open-loop AC"
	@echo "  make opamp-temp   - Step 02: Op-amp AC sweep across -40C to +125C"
	@echo "  make opamp-pvt    - Step 03: Op-amp PVT corners (TT/SS/FF)"
	@echo "  make afe-pressure - Step 04: Dual-channel Pressure AFE (2.0x) + ADC"
	@echo "  make afe-temp     - Step 05: 8-ch Temp MUX + AFE (10.0x) + Mode 0/1 isolation"
	@echo "  make level-shifter - Step 05b: 1.8V <-> 3.3V L2H/H2L level-shifter PVT"
	@echo "  make report       - Step 06: Generate 06_reports/analog_characterization_summary.rpt"
	@echo "  make all          - Run complete Steps 01-06 end-to-end"
	@echo "  make clean        - Clean HSPICE work directories (preserves report)"
	@echo "  make clean-all    - Clean HSPICE work directories and summary report"
	@echo "========================================================================"
