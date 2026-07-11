# ========================================================================
# Makefile for Industry-Standard ASIC Flow
# ========================================================================

SHELL := /bin/bash

# Intercept targets starting with lint, synth, sta, layout, view, see, wave to allow optional files
ifeq ($(filter lint% synth% sta% layout% view% see% wave%,$(firstword $(MAKECMDGOALS))),$(firstword $(MAKECMDGOALS)))
  FILE_ARGS := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))
  $(eval .PHONY: $(FILE_ARGS))
  $(eval $(FILE_ARGS):;@:)
endif

RTL_FILES ?= $(FILE_ARGS)
ifeq ($(RTL_FILES),)
  RTL_FILES = rtl/asic_256.v
endif

# Get design name dynamically
DESIGN_NAME = $(basename $(notdir $(RTL_FILES)))
CLOCK_PERIOD ?= 12

# Detect environment
INSIDE_CONTAINER := $(shell [ -f /foss/tools/sak/sak-pdk-script.sh ] && echo 1 || echo 0)
CONTAINER_NAME ?= iic-osic-tools_xvnc_uid_$(shell id -u)

ifeq ($(INSIDE_CONTAINER),1)
    VLINT = sak-vlint.sh
    YOSYS = yosys
    STA = sta
    LIBRELANE = bash -lc 'source /foss/tools/sak/sak-pdk-script.sh sky130A && librelane "$$@"' --
    KLAYOUT = klayout
    IVERILOG = iverilog
    VVP = vvp
    SLANG = slang
    VERILATOR = verilator
    VERILATOR_COV = verilator_coverage
    GENHTML = genhtml
else
    HOST_CWD := $(shell pwd)
    NEED_HOST_MIRROR :=
    HOST_MIRROR_CWD := $(HOST_CWD)
    HOST_MIRROR_PARENT := $(patsubst %/,%,$(dir $(HOST_MIRROR_CWD)))
    CONTAINER_CWD_CANDIDATES := /foss/designs/$(patsubst /home/pallab-pal/eda/design/%,%,$(HOST_CWD))
    define HOST_SYNC_TO_MIRROR
    endef
    define HOST_SYNC_FROM_MIRROR
if [ "$(NEED_HOST_MIRROR)" = "1" ]; then \
    for path in cdc/work cdc/logs cdc/reports cdc/results dv/work dv/logs dv/reports dv/results lint/work lint/logs lint/reports lint/results obj_dir pd/work pd/logs pd/reports pd/results slpp_all sta/work sta/logs sta/reports sta/results synth/scripts synth/work synth/logs synth/reports synth/results reports tr_db.log; do \
        if [ -e "$(HOST_MIRROR_CWD)/$$path" ]; then \
            rm -rf "$$path"; \
            mkdir -p "$$(dirname "$$path")"; \
            cp -a "$(HOST_MIRROR_CWD)/$$path" "$$(dirname "$$path")"; \
        fi; \
    done; \
fi
    endef
    define CONTAINER_CWD_RESOLVE
cwd=""; \
for candidate in $(CONTAINER_CWD_CANDIDATES); do \
    case "$$candidate" in \
        /foss/*) ;; \
        *) continue ;; \
    esac; \
    if [ -d "$$candidate" ] && [ -f "$$candidate/rtl/asic_256.v" ]; then \
        cwd="$$candidate"; \
        break; \
    fi; \
done; \
if [ -z "$$cwd" ]; then \
    echo "[ERROR] Could not resolve container working directory." >&2; \
    echo "[ERROR] Tried: $(CONTAINER_CWD_CANDIDATES)" >&2; \
    exit 1; \
fi
    endef
    VLINT = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd"; sak-vlint.sh "$$@"' --
    YOSYS = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd"; yosys "$$@"' --
    STA = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd"; sta "$$@"' --
    LIBRELANE = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd/pd"; source /foss/tools/sak/sak-pdk-script.sh sky130A && librelane "$$@"' --
    KLAYOUT = klayout
    IVERILOG = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd"; iverilog "$$@"' --
    VVP = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd"; vvp "$$@"' --
    SLANG = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd"; slang "$$@"' --
    VERILATOR = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd"; verilator "$$@"' --
    VERILATOR_COV = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd"; verilator_coverage "$$@"' --
    GENHTML = docker exec -i -w / $(CONTAINER_NAME) bash -lc '$(CONTAINER_CWD_RESOLVE); cd "$$cwd"; genhtml "$$@"' --
endif

REPORT_DIR_PREFIX = $(if $(filter 1,$(NEED_HOST_MIRROR)),$(HOST_MIRROR_CWD)/,)

KLAYOUT_CLEAN_ENV = env -u LD_LIBRARY_PATH -u QT_PLUGIN_PATH -u GTK_PATH -u SNAP -u SNAP_NAME -u SNAP_LIBRARY_PATH -u XDG_DATA_DIRS PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

.DEFAULT_GOAL := help

.PHONY: help all lint cdc synth sta power-compare power-vcd-compare layout view see wave sim gls clean clean-all Ensure-running uvm-lint uvm-sim summary rtl-check implementation physical flow

# Display help information
help:
	@echo "========================================================================"
	@echo " Makefile for Industry-Standard ASIC Flow"
	@echo "========================================================================"
	@echo " Usage: make <target> [RTL_FILES=path/to/file.v]"
	@echo ""
	@echo " Available Targets:"
	@echo "   make lint              - Run Verilog linting checks on RTL"
	@echo "   make sim               - Early RTL functional simulation"
	@echo "   make cdc               - Run Yosys + Python Clock Domain Crossing (CDC) checks"
	@echo "   make synth             - Synthesize RTL to gate-level netlist (Yosys)"
	@echo "   make sta               - Run Static Timing Analysis (OpenSTA)"
	@echo "   make power-compare     - Compare power (static toggle-rate, OpenSTA)"
	@echo "   make power-vcd-compare - Compare power using real VCD switching activity"
	@echo "   make layout            - Run physical design layout flow (LibreLane)"
	@echo "   make gls               - Late gate-level simulation using synthesized/post-layout netlist"
	@echo "   make view              - Open the latest GDS layout in KLayout"
	@echo "   make wave              - View simulation waveforms in GTKWave"
	@echo "   make uvm-lint          - Lint/compile the SystemVerilog UVM environment (slang)"
	@echo "   make uvm-sim           - Compile and run UVM tests (SIM=slang|verilator|questa|vcs|xcelium)"
	@echo "   make summary           - Run summary report compiler"
	@echo ""
	@echo " Grouped / Flow Targets:"
	@echo "   make rtl-check         - Early RTL quality gate (runs lint, sim, cdc, summary)"
	@echo "   make implementation    - Runs synthesis, timing (STA), and static power"
	@echo "   make physical          - Runs layout, GLS, and summary"
	@echo "   make all               - Run complete ASIC flow from RTL checks to final summary"
	@echo "   make flow              - Run full mini industry flow in order"
	@echo "   make clean             - Clean temporary logs, scripts, and simulation outputs"
	@echo "   make clean-all         - Deep clean everything including run databases"
	@echo "   make help              - Display this help message"
	@echo "========================================================================"

# Run the linter (run from root, write log to lint/work)
lint: Ensure-running
	@echo "[INFO] Running linters on $(RTL_FILES)..."
	@mkdir -p lint/work lint/logs lint/reports lint/results
	@set -o pipefail; $(VLINT) -a $(RTL_FILES) 2>&1 | tee $(REPORT_DIR_PREFIX)lint/logs/lint.log; \
	status=$$?; \
	python3 scripts/generate_summary.py --stage lint --prefix $(REPORT_DIR_PREFIX); \
	$(HOST_SYNC_FROM_MIRROR); \
	cp -f lint/logs/lint.log lint/work/lint_report.log 2>/dev/null || true; \
	exit $$status

# Run Clock Domain Crossing checks (run from root, write outputs to cdc/work)
cdc: Ensure-running
	@echo "[INFO] Generating CDC JSON netlist with Yosys..."
	@mkdir -p cdc/work cdc/logs cdc/reports cdc/results
	@$(HOST_SYNC_TO_MIRROR)
	@set -o pipefail; $(YOSYS) -p "read_verilog $(RTL_FILES); hierarchy -check -top $(DESIGN_NAME); proc; flatten; write_json cdc/results/cdc_netlist.json" 2>&1 | tee $(REPORT_DIR_PREFIX)cdc/logs/cdc_yosys.log
	@$(HOST_SYNC_FROM_MIRROR)
	@cp -f cdc/results/cdc_netlist.json cdc/work/cdc_netlist.json 2>/dev/null || true
	@cp -f cdc/logs/cdc_yosys.log cdc/work/cdc_yosys.log 2>/dev/null || true
	@echo "[INFO] Running CDC checker script..."
	@set -o pipefail; python3 cdc/cdc_check.py cdc/results/cdc_netlist.json 2>&1 | tee $(REPORT_DIR_PREFIX)cdc/reports/cdc.rpt; \
	status=$$?; \
	python3 scripts/generate_summary.py --stage cdc --prefix $(REPORT_DIR_PREFIX); \
	$(HOST_SYNC_FROM_MIRROR); \
	exit $$status

# Run Yosys synthesis (run from root, write output to synth/work)
synth: Ensure-running
	@echo "[INFO] Generating synthesis scripts..."
	@mkdir -p synth/work synth/scripts synth/logs synth/reports synth/results
	@rm -f synth/work/synth.ys synth/work/$(DESIGN_NAME)_synth.v synth/work/synth_report.log
	@rm -f synth/scripts/*
	@echo "read_verilog $(RTL_FILES)" > synth/work/synth.ys
	@echo "synth -top $(DESIGN_NAME)" >> synth/work/synth.ys
	@echo "dfflibmap -liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib" >> synth/work/synth.ys
	@echo "abc -liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib" >> synth/work/synth.ys
	@echo "write_verilog synth/results/$(DESIGN_NAME)_synth.v" >> synth/work/synth.ys
	@echo "stat" >> synth/work/synth.ys
	@echo "[INFO] Checking synthesis script exists..."
	@ls -l synth/work/synth.ys
	@$(HOST_SYNC_TO_MIRROR)
	@echo "[INFO] Running Yosys synthesis..."
	@set -o pipefail; $(YOSYS) -s synth/work/synth.ys 2>&1 | tee $(REPORT_DIR_PREFIX)synth/logs/synth.log; \
	status=$$?; \
	python3 scripts/generate_summary.py --stage synth --prefix $(REPORT_DIR_PREFIX); \
	$(HOST_SYNC_FROM_MIRROR); \
	cp -f synth/results/$(DESIGN_NAME)_synth.v synth/work/$(DESIGN_NAME)_synth.v 2>/dev/null || true; \
	cp -f synth/logs/synth.log synth/work/synth_report.log 2>/dev/null || true; \
	exit $$status

# Run Static Timing Analysis (run from root, write outputs to sta/work)
sta: Ensure-running
	@if [ ! -f synth/results/$(DESIGN_NAME)_synth.v ] && [ ! -f synth/work/$(DESIGN_NAME)_synth.v ]; then \
		echo "[INFO] Netlist not found. Running synthesis first..." ; \
		$(MAKE) synth RTL_FILES=$(RTL_FILES) ; \
	fi
	@echo "[INFO] Running Static Timing Analysis..."
	@mkdir -p sta/work sta/logs sta/reports sta/results sta/constraints
	@if [ ! -f sta/constraints/$(DESIGN_NAME).sdc ]; then \
		echo "[WARNING] SDC file not found. Generating default constraints..." ; \
		echo "create_clock -name clk -period $(CLOCK_PERIOD) [get_ports clk]" > sta/constraints/$(DESIGN_NAME).sdc ; \
		echo "set_input_delay 2 -clock clk [get_ports {rst cfg_wr lane_sel f_sel mode_wr mode_in data_valid digital_data freeze}]" >> sta/constraints/$(DESIGN_NAME).sdc ; \
		echo "set_output_delay 2 -clock clk [all_outputs]" >> sta/constraints/$(DESIGN_NAME).sdc ; \
	fi
	@netlist_file=$$(if [ -f synth/results/$(DESIGN_NAME)_synth.v ]; then echo "synth/results/$(DESIGN_NAME)_synth.v"; else echo "synth/work/$(DESIGN_NAME)_synth.v"; fi); \
	echo "read_liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib" > sta/work/sta.tcl; \
	echo "read_verilog $$netlist_file" >> sta/work/sta.tcl; \
	echo "link_design $(DESIGN_NAME)" >> sta/work/sta.tcl; \
	echo "read_sdc sta/constraints/$(DESIGN_NAME).sdc" >> sta/work/sta.tcl; \
	echo "report_checks -path_delay max > sta/reports/setup.rpt" >> sta/work/sta.tcl; \
	echo "report_checks -path_delay min > sta/reports/hold.rpt" >> sta/work/sta.tcl; \
	echo "report_checks > sta/work/timing.rpt" >> sta/work/sta.tcl; \
	echo "report_tns -max" >> sta/work/sta.tcl; \
	echo "report_wns -max" >> sta/work/sta.tcl; \
	echo "report_tns -min" >> sta/work/sta.tcl; \
	echo "report_wns -min" >> sta/work/sta.tcl; \
	echo "exit" >> sta/work/sta.tcl
	@echo "[INFO] Checking STA script exists..."
	@ls -l sta/work/sta.tcl
	@$(HOST_SYNC_TO_MIRROR)
	@set -o pipefail; $(STA) sta/work/sta.tcl 2>&1 | tee $(REPORT_DIR_PREFIX)sta/logs/sta.log; \
	status=$$?; \
	python3 scripts/generate_summary.py --stage sta --prefix $(REPORT_DIR_PREFIX); \
	$(HOST_SYNC_FROM_MIRROR); \
	cp -f sta/logs/sta.log sta/work/$(DESIGN_NAME)_sta_report.log 2>/dev/null || true; \
	exit $$status

# Compare power consumption across different modes (Mode 0-3 and Freeze)
power-compare: Ensure-running
	@if [ ! -f synth/results/$(DESIGN_NAME)_synth.v ] && [ ! -f synth/work/$(DESIGN_NAME)_synth.v ]; then \
		echo "[INFO] Netlist not found. Running synthesis first..." ; \
		$(MAKE) synth RTL_FILES=$(RTL_FILES) ; \
	fi
	@echo "[INFO] Running Mode-based Power Comparison (static toggle-rate)..."
	@mkdir -p sta/work sta/logs sta/reports
	@set -o pipefail; $(STA) sta/scripts/power_compare.tcl 2>&1 | tee $(REPORT_DIR_PREFIX)sta/logs/power_compare.log; \
	status=$$?; \
	python3 scripts/generate_summary.py --stage power --prefix $(REPORT_DIR_PREFIX); \
	$(HOST_SYNC_FROM_MIRROR); \
	cp -f sta/reports/power_compare.rpt sta/work/power_compare_report.log 2>/dev/null || true; \
	exit $$status

# VCD-Based Power Comparison: GLS per mode -> VCD -> OpenSTA with real activity
power-vcd-compare: Ensure-running
	@latest_run=$$(find pd/work/runs -maxdepth 1 -name "RUN_*" 2>/dev/null | sort | tail -n 1); \
	if [ -z "$$latest_run" ]; then \
		echo "[ERROR] No layout run found. Run 'make layout' first."; \
		exit 1; \
	fi; \
	netlist="$$latest_run/final/nl/$(DESIGN_NAME).nl.v"; \
	if [ ! -f "$$netlist" ]; then \
		echo "[ERROR] Post-layout netlist not found at $$netlist"; \
		exit 1; \
	fi; \
	echo "[INFO] Generating per-mode VCD files via GLS..."; \
	rm -f dv/work/power_*.vcd dv/work/power_gls_*.vvp; \
	mkdir -p dv/work dv/logs dv/reports dv/results; \
	$(HOST_SYNC_TO_MIRROR); \
	for mode in 0 1 2 3 4; do \
		if [ $$mode -eq 4 ]; then \
			mode_name="freeze"; \
		else \
			mode_name="mode$$mode"; \
		fi; \
		echo "  [GLS] Simulating $$mode_name ..."; \
		set -o pipefail; $(IVERILOG) -DFUNCTIONAL \
			-DTEST_MODE=$$mode \
			"-DVCD_FILE=\"dv/work/power_$$mode_name.vcd\"" \
			-o dv/work/power_gls_$$mode_name.vvp \
			/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/primitives.v \
			/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/sky130_fd_sc_hd.v \
			dv/testbenches/asic_256_power_tb.v \
			$$netlist > $(REPORT_DIR_PREFIX)dv/logs/power_compile_$$mode_name.log 2>&1; \
		if [ $$? -ne 0 ]; then \
			echo "  [ERROR] Compilation failed for $$mode_name. See dv/logs/power_compile_$$mode_name.log"; \
			$(HOST_SYNC_FROM_MIRROR); \
			exit 1; \
		fi; \
		$(VVP) dv/work/power_gls_$$mode_name.vvp > $(REPORT_DIR_PREFIX)dv/logs/power_run_$$mode_name.log 2>&1; \
		if [ $$? -ne 0 ]; then \
			echo "  [ERROR] Simulation failed for $$mode_name. See dv/logs/power_run_$$mode_name.log"; \
			$(HOST_SYNC_FROM_MIRROR); \
			exit 1; \
		fi; \
		echo "  [GLS] $$mode_name VCD generated."; \
	done; \
	echo "[INFO] Running VCD-based Power Analysis with OpenSTA..."; \
	mkdir -p sta/work sta/logs sta/reports; \
	set -o pipefail; $(STA) sta/scripts/power_vcd_compare.tcl 2>&1 | tee $(REPORT_DIR_PREFIX)sta/logs/power_vcd_compare.log; \
	status=$$?; \
	python3 scripts/generate_summary.py --stage power-vcd --prefix $(REPORT_DIR_PREFIX); \
	$(HOST_SYNC_FROM_MIRROR); \
	cp -f sta/reports/power_vcd_compare.rpt sta/work/power_vcd_compare_report.log 2>/dev/null || true; \
	exit $$status

# Run Physical Design Layout Flow (run from pd/ directory)
layout: Ensure-running
	@echo "[INFO] Ensuring pin placement config..."
	@mkdir -p pd/config pd/runs pd/work pd/logs pd/reports pd/results
	@if [ ! -f pd/config/pin_order.cfg ]; then \
		echo "#N" > pd/config/pin_order.cfg; \
		echo "" >> pd/config/pin_order.cfg; \
		echo "#S" >> pd/config/pin_order.cfg; \
		echo "" >> pd/config/pin_order.cfg; \
		echo "#E" >> pd/config/pin_order.cfg; \
		echo "sensor_sel.*" >> pd/config/pin_order.cfg; \
		echo "pwm_out.*" >> pd/config/pin_order.cfg; \
		echo "" >> pd/config/pin_order.cfg; \
		echo "#W" >> pd/config/pin_order.cfg; \
		echo "clk" >> pd/config/pin_order.cfg; \
		echo "rst" >> pd/config/pin_order.cfg; \
		echo "cfg_wr" >> pd/config/pin_order.cfg; \
		echo "lane_sel.*" >> pd/config/pin_order.cfg; \
		echo "f_sel.*" >> pd/config/pin_order.cfg; \
		echo "mode_wr" >> pd/config/pin_order.cfg; \
		echo "mode_in.*" >> pd/config/pin_order.cfg; \
		echo "data_valid" >> pd/config/pin_order.cfg; \
		echo "digital_data.*" >> pd/config/pin_order.cfg; \
		echo "freeze" >> pd/config/pin_order.cfg; \
	fi
	@echo "[INFO] Generating LibreLane design configuration..."
	@echo "{" > pd/work/asic.json
	@echo "    \"DESIGN_NAME\": \"$(DESIGN_NAME)\"," >> pd/work/asic.json
	@echo "    \"VERILOG_FILES\": \"dir::../../$(RTL_FILES)\"," >> pd/work/asic.json
	@echo "    \"CLOCK_PORT\": \"clk\"," >> pd/work/asic.json
	@echo "    \"CLOCK_PERIOD\": $(CLOCK_PERIOD)," >> pd/work/asic.json
	@echo "    \"IO_PIN_ORDER_CFG\": \"dir::../config/pin_order.cfg\"" >> pd/work/asic.json
	@echo "}" >> pd/work/asic.json
	@echo "[INFO] Checking LibreLane config exists..."
	@ls -l pd/work/asic.json
	@$(HOST_SYNC_TO_MIRROR)
	@echo "[INFO] Running LibreLane flow..."
	@set -o pipefail; cd pd && $(LIBRELANE) work/asic.json 2>&1 | tee $(if $(filter 1,$(NEED_HOST_MIRROR)),$(HOST_MIRROR_CWD)/pd/logs/layout.log,logs/layout.log); \
	status=$$?; \
	cd ..; \
	python3 scripts/generate_summary.py --stage layout --prefix $(REPORT_DIR_PREFIX); \
	$(HOST_SYNC_FROM_MIRROR); \
	cp -f pd/logs/layout.log pd/work/layout.log 2>/dev/null || true; \
	exit $$status

# View GDS Layout
view see: Ensure-running
	@latest_gds=$$(find pd/work/runs -name "$(DESIGN_NAME).gds" -path "*/final/gds/*" | sort | tail -n 1); \
	if [ -z "$$latest_gds" ]; then \
		echo "[ERROR] No layout output found for $(DESIGN_NAME). Run 'make layout' first."; \
		exit 1; \
	fi; \
	echo "[INFO] Opening $$latest_gds in KLayout..."; \
	HOME="$$HOME" DISPLAY="$$DISPLAY" XAUTHORITY="$$XAUTHORITY" $(KLAYOUT_CLEAN_ENV) $(KLAYOUT) $$latest_gds &

# RTL Simulation
sim: Ensure-running
	@echo "[INFO] Running RTL Simulation of $(DESIGN_NAME)_tb..."
	@rm -f dv/work/sim.vvp dv/work/waveform.vcd
	@mkdir -p dv/work dv/logs dv/reports dv/results
	@$(HOST_SYNC_TO_MIRROR)
	@set -o pipefail; $(IVERILOG) -o dv/work/sim.vvp \
		$(RTL_FILES) \
		dv/testbenches/$(DESIGN_NAME)_tb.v 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/sim_compile.log; \
	compile_status=$$?; \
	if [ $$compile_status -ne 0 ]; then \
		echo "[ERROR] RTL Simulation compilation failed! See dv/logs/sim_compile.log"; \
		$(HOST_SYNC_FROM_MIRROR); \
		exit $$compile_status; \
	fi
	@set -o pipefail; $(VVP) dv/work/sim.vvp 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/sim.log; \
	status=$$?; \
	python3 scripts/generate_summary.py --stage sim --prefix $(REPORT_DIR_PREFIX); \
	$(HOST_SYNC_FROM_MIRROR); \
	cp -f dv/work/waveform.vcd dv/results/waveform.vcd 2>/dev/null || true; \
	exit $$status

# Post-Layout Gate-Level Simulation (run from dv/ directory)
gls: Ensure-running
	@latest_run=$$(find pd/work/runs -maxdepth 1 -name "RUN_*" | sort | tail -n 1); \
	if [ -z "$$latest_run" ]; then \
		echo "[ERROR] No layout run found. Run 'make layout' first."; \
		exit 1; \
	fi; \
	netlist="$$latest_run/final/nl/$(DESIGN_NAME).nl.v"; \
	if [ ! -f "$$netlist" ]; then \
		echo "[ERROR] Post-layout netlist not found at $$netlist"; \
		exit 1; \
	fi; \
	echo "[INFO] Running GLS on netlist: $$netlist"; \
	rm -f dv/work/gls.vvp dv/work/waveform.vcd; \
	mkdir -p dv/work dv/logs dv/reports dv/results; \
	$(HOST_SYNC_TO_MIRROR); \
	set -o pipefail; $(IVERILOG) -DFUNCTIONAL -o dv/work/gls.vvp \
		/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/primitives.v \
		/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/sky130_fd_sc_hd.v \
		dv/testbenches/$(DESIGN_NAME)_tb.v \
		$$netlist 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/gls_compile.log; \
	compile_status=$$?; \
	if [ $$compile_status -ne 0 ]; then \
		echo "[ERROR] GLS compilation failed! See dv/logs/gls_compile.log"; \
		$(HOST_SYNC_FROM_MIRROR); \
		exit $$compile_status; \
	fi
	@set -o pipefail; $(VVP) dv/work/gls.vvp 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/gls.log; \
	status=$$?; \
	python3 scripts/generate_summary.py --stage gls --prefix $(REPORT_DIR_PREFIX); \
	$(HOST_SYNC_FROM_MIRROR); \
	cp -f dv/work/waveform.vcd dv/results/gls_waveform.vcd 2>/dev/null || true; \
	exit $$status

# View Simulation Waveforms
wave:
	@if [ ! -f dv/work/waveform.vcd ]; then \
		echo "[ERROR] No waveform.vcd file found. Run 'make gls' first."; \
		exit 1; \
	fi; \
	echo "[INFO] Opening dv/work/waveform.vcd in GTKWave..."; \
	env -i HOME="$$HOME" USER="$$USER" DISPLAY="$$DISPLAY" XAUTHORITY="$$XAUTHORITY" PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" /usr/bin/gtkwave dv/work/waveform.vcd &

# Clean temporary work files (retaining runs/layouts)
clean:
	@echo "[INFO] Cleaning up temporary logs, reports and results..."
	rm -rf cdc/work/* cdc/logs/* cdc/reports/* cdc/results/*
	rm -rf lint/work/* lint/logs/* lint/reports/* lint/results/*
	rm -rf synth/work/* synth/logs/* synth/reports/* synth/results/*
	rm -rf sta/work/* sta/logs/* sta/reports/* sta/results/*
	rm -rf pd/work/*.json pd/work/*.log pd/logs/* pd/reports/* pd/results/*
	rm -rf dv/work/* dv/logs/* dv/reports/* dv/results/*
	rm -rf reports/*
	@$(HOST_SYNC_TO_MIRROR)

# Deep clean everything including run databases
clean-all: clean
	@echo "[INFO] Cleaning all databases and run outputs..."
	rm -rf pd/work/runs

summary:
	@mkdir -p reports
	@python3 scripts/generate_summary.py --stage final

rtl-check:
	@$(MAKE) lint RTL_FILES=$(RTL_FILES)
	@$(MAKE) sim RTL_FILES=$(RTL_FILES)
	@$(MAKE) cdc RTL_FILES=$(RTL_FILES)
	@$(MAKE) summary

implementation:
	@$(MAKE) synth RTL_FILES=$(RTL_FILES)
	@$(MAKE) sta RTL_FILES=$(RTL_FILES)
	@$(MAKE) power-compare RTL_FILES=$(RTL_FILES)
	@latest_run=$$(find pd/work/runs -maxdepth 1 -name "RUN_*" 2>/dev/null | sort | tail -n 1); \
	if [ -n "$$latest_run" ] && [ -f "$$latest_run/final/nl/$(DESIGN_NAME).nl.v" ]; then \
		echo "[INFO] Running VCD-based Power Comparison..."; \
		$(MAKE) power-vcd-compare RTL_FILES=$(RTL_FILES); \
	else \
		echo "[INFO] Skipping VCD-based Power Comparison (layout netlist not found)."; \
	fi

physical:
	@$(MAKE) layout RTL_FILES=$(RTL_FILES)
	@$(MAKE) gls RTL_FILES=$(RTL_FILES)
	@$(MAKE) summary

all:
	@$(MAKE) lint RTL_FILES=$(RTL_FILES)
	@$(MAKE) sim RTL_FILES=$(RTL_FILES)
	@$(MAKE) cdc RTL_FILES=$(RTL_FILES)
	@$(MAKE) synth RTL_FILES=$(RTL_FILES)
	@$(MAKE) sta RTL_FILES=$(RTL_FILES)
	@$(MAKE) power-compare RTL_FILES=$(RTL_FILES)
	@$(MAKE) layout RTL_FILES=$(RTL_FILES)
	@$(MAKE) gls RTL_FILES=$(RTL_FILES)
	@$(MAKE) power-vcd-compare RTL_FILES=$(RTL_FILES)
	@$(MAKE) summary

flow: all

Ensure-running:
ifeq ($(INSIDE_CONTAINER),0)
	@$(HOST_SYNC_TO_MIRROR)
	@if ! docker ps --format '{{.Names}}' | grep -qx "$(CONTAINER_NAME)"; then \
		echo "[INFO] Starting container $(CONTAINER_NAME)..." ; \
		docker start $(CONTAINER_NAME) >/dev/null ; \
	fi
endif

# ========================================================================
# UVM Verification Flow
# ========================================================================
UVM_VER = 1.2
UVM_DIR = dv/uvm-$(UVM_VER)
UVM_SRC = $(UVM_DIR)/src
UVM_INC = -I$(UVM_SRC) -Idv/agent/asic_config_agent -Idv/agent/asic_data_agent -Idv/agent/asic_output_agent -Idv/env -Idv/tests -Idv/seq -Idv/tb

UVM_FILES = \
	$(UVM_SRC)/uvm_pkg.sv \
	dv/tb/asic_if.sv \
	dv/agent/asic_config_agent/asic_config_agent_pkg.sv \
	dv/agent/asic_data_agent/asic_data_agent_pkg.sv \
	dv/agent/asic_output_agent/asic_output_agent_pkg.sv \
	dv/env/asic_env_pkg.sv \
	dv/tests/asic_test_pkg.sv \
	$(RTL_FILES) \
	dv/tb/top.sv

UVM_TESTNAME ?= asic_default_test
SIM ?= slang

uvm-lint: Ensure-running
	@echo "[INFO] Compiling/Linting UVM Testbench with slang..."
	@mkdir -p dv/work dv/logs dv/reports
	@$(HOST_SYNC_TO_MIRROR)
	@set -o pipefail; $(SLANG) --timescale 1ns/1ps $(UVM_INC) $(UVM_FILES) 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/uvm_lint.log; \
	status=$$?; \
	if [ $$status -eq 0 ]; then \
		echo "UVM Lint: PASS" > $(REPORT_DIR_PREFIX)dv/reports/uvm_lint.rpt; \
	else \
		echo "UVM Lint: FAIL" > $(REPORT_DIR_PREFIX)dv/reports/uvm_lint.rpt; \
	fi; \
	$(HOST_SYNC_FROM_MIRROR); \
	exit $$status

uvm-sim: Ensure-running
	@mkdir -p dv/work dv/logs dv/reports
	@$(HOST_SYNC_TO_MIRROR)
	@echo "[INFO] Compiling and running UVM simulation with $(SIM)..."
	@set -o pipefail; \
	if [ "$(SIM)" = "slang" ]; then \
		echo "[INFO] Performing syntax elaboration with slang..." ; \
		$(SLANG) --timescale 1ns/1ps $(UVM_INC) $(UVM_FILES) 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/uvm_sim.log ; \
	elif [ "$(SIM)" = "verilator" ]; then \
		echo "[INFO] Compiling and running with Verilator..." ; \
		( $(VERILATOR) --binary --timing --coverage -Wno-fatal +define+UVM_NO_DPI $(UVM_INC) $(UVM_FILES) && ./obj_dir/Vuvm_pkg +UVM_TESTNAME=$(UVM_TESTNAME) ) 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/uvm_sim.log ; \
	elif [ "$(SIM)" = "vcs" ]; then \
		echo "[INFO] Running with Synopsys VCS..." ; \
		vcs -sverilog -ntb_opts uvm-1.2 +incdir+dv/agent/asic_config_agent+dv/agent/asic_data_agent+dv/agent/asic_output_agent+dv/env+dv/tests+dv/seq+dv/tb $(RTL_FILES) dv/tb/top.sv -top top -R +UVM_TESTNAME=$(UVM_TESTNAME) 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/uvm_sim.log ; \
	elif [ "$(SIM)" = "questa" ] || [ "$(SIM)" = "modelsim" ]; then \
		echo "[INFO] Running with Siemens Questa..." ; \
		( vlib work && vlog +incdir+dv/uvm-1.2/src +incdir+dv/agent/asic_config_agent+dv/agent/asic_data_agent+dv/agent/asic_output_agent+dv/env+dv/tests+dv/seq+dv/tb dv/uvm-1.2/src/uvm_pkg.sv dv/tb/asic_if.sv dv/agent/asic_config_agent/asic_config_agent_pkg.sv dv/agent/asic_data_agent/asic_data_agent_pkg.sv dv/agent/asic_output_agent/asic_output_agent_pkg.sv dv/env/asic_env_pkg.sv dv/tests/asic_test_pkg.sv $(RTL_FILES) dv/tb/top.sv && vsim -c top +UVM_TESTNAME=$(UVM_TESTNAME) -do "run -all; quit" ) 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/uvm_sim.log ; \
	elif [ "$(SIM)" = "xcelium" ]; then \
		echo "[INFO] Running with Cadence Xcelium..." ; \
		xrun -uvm $(UVM_INC) $(UVM_FILES) +UVM_TESTNAME=$(UVM_TESTNAME) 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/uvm_sim.log ; \
	else \
		echo "[ERROR] Unknown simulator: $(SIM). Supported: slang, verilator, vcs, questa, xcelium" ; \
		exit 1; \
	fi; \
	status=$$?; \
	if [ $$status -eq 0 ]; then \
		echo "UVM Sim: PASS" > $(REPORT_DIR_PREFIX)dv/reports/uvm_sim.rpt; \
	else \
		echo "UVM Sim: FAIL" > $(REPORT_DIR_PREFIX)dv/reports/uvm_sim.rpt; \
	fi; \
	$(HOST_SYNC_FROM_MIRROR); \
	exit $$status

uvm-coverage: Ensure-running
	@echo "[INFO] Running UVM Simulation with Coverage (Verilator)..."
	@$(MAKE) uvm-sim SIM=verilator
	@echo "[INFO] Generating HTML Coverage Report..."
	@mkdir -p dv/reports/coverage_html dv/logs
	@$(HOST_SYNC_TO_MIRROR)
	@set -o pipefail; $(VERILATOR_COV) --write-info dv/logs/coverage.info logs/coverage.dat 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/verilator_cov.log; \
	$(GENHTML) dv/logs/coverage.info -o dv/reports/coverage_html 2>&1 | tee $(REPORT_DIR_PREFIX)dv/logs/genhtml.log; \
	status=$$?; \
	$(HOST_SYNC_FROM_MIRROR); \
	echo "[INFO] Coverage report generated at dv/reports/coverage_html/index.html"; \
	exit $$status

# ========================================================================
# 256-Sensor Flow Targets
# ========================================================================
.PHONY: lint-256 sim-256 wave-256 report-256 clean-256

lint-256: Ensure-running
	@echo "[INFO] Running 256-sensor Verilog linting..."
	@mkdir -p reports/256_update/final
	@set -o pipefail; $(VLINT) -a rtl/asic_256.v 2>&1 | tee reports/256_update/final/256_lint.log; \
	status=$$?; \
	$(HOST_SYNC_FROM_MIRROR); \
	exit $$status

sim-256: Ensure-running
	@echo "[INFO] Running 256-sensor RTL Simulation..."
	@mkdir -p reports/256_update/final dv/work
	@rm -f dv/work/sim.vvp reports/256_update/final/256_wave.vcd
	@$(HOST_SYNC_TO_MIRROR)
	@set -o pipefail; $(IVERILOG) -o dv/work/sim.vvp \
		rtl/asic_256.v \
		dv/testbenches/asic_256_tb.v 2>&1 | tee reports/256_update/final/256_sim_compile.log; \
	compile_status=$$?; \
	if [ $$compile_status -ne 0 ]; then \
		echo "[ERROR] Compilation failed! See reports/256_update/final/256_sim_compile.log"; \
		$(HOST_SYNC_FROM_MIRROR); \
		exit $$compile_status; \
	fi
	@set -o pipefail; $(VVP) dv/work/sim.vvp 2>&1 | tee reports/256_update/final/256_sim.log; \
	status=$$?; \
	$(HOST_SYNC_FROM_MIRROR); \
	cp -f dv/work/waveform.vcd reports/256_update/final/256_wave.vcd 2>/dev/null || true; \
	exit $$status

wave-256:
	@if [ ! -f reports/256_update/final/256_wave.vcd ]; then \
		echo "[ERROR] No 256_wave.vcd file found. Run 'make sim-256' first."; \
		exit 1; \
	fi; \
	echo "[INFO] Opening reports/256_update/final/256_wave.vcd in GTKWave..."; \
	env -i HOME="$$HOME" USER="$$USER" DISPLAY="$$DISPLAY" XAUTHORITY="$$XAUTHORITY" PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" /usr/bin/gtkwave reports/256_update/final/256_wave.vcd &

report-256:
	@echo "[INFO] Generating 256-sensor verification report..."
	@python3 scripts/generate_256_report.py

clean-256:
	@echo "[INFO] Cleaning up 256-sensor outputs..."
	@rm -rf reports/256_update/final/*

