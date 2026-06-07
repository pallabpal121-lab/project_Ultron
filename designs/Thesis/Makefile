# ========================================================================
# Makefile for Industry-Standard ASIC Flow
# ========================================================================

# Intercept targets starting with lint, synth, sta, layout, view, see, wave to allow optional files
ifeq ($(filter lint% synth% sta% layout% view% see% wave%,$(firstword $(MAKECMDGOALS))),$(firstword $(MAKECMDGOALS)))
  FILE_ARGS := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))
  $(eval .PHONY: $(FILE_ARGS))
  $(eval $(FILE_ARGS):;@:)
endif

RTL_FILES ?= $(FILE_ARGS)
ifeq ($(RTL_FILES),)
  RTL_FILES = design/asic.v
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
else
    HOST_CWD := $(shell pwd)
    CONTAINER_CWD := $(subst /home/pallab-pal/eda/designs,/foss/designs,$(HOST_CWD))
    VLINT = docker exec -i -w $(CONTAINER_CWD) $(CONTAINER_NAME) bash -lc 'sak-vlint.sh "$$@"' --
    YOSYS = docker exec -i -w $(CONTAINER_CWD) $(CONTAINER_NAME) bash -lc 'yosys "$$@"' --
    STA = docker exec -i -w $(CONTAINER_CWD) $(CONTAINER_NAME) bash -lc 'sta "$$@"' --
    LIBRELANE = docker exec -i -w $(CONTAINER_CWD)/pd $(CONTAINER_NAME) bash -lc 'source /foss/tools/sak/sak-pdk-script.sh sky130A && librelane "$$@"' --
    KLAYOUT = klayout
    IVERILOG = docker exec -i -w $(CONTAINER_CWD) $(CONTAINER_NAME) bash -lc 'iverilog "$$@"' --
    VVP = docker exec -i -w $(CONTAINER_CWD) $(CONTAINER_NAME) bash -lc 'vvp "$$@"' --
    SLANG = docker exec -i -w $(CONTAINER_CWD) $(CONTAINER_NAME) bash -lc 'slang "$$@"' --
    VERILATOR = docker exec -i -w $(CONTAINER_CWD) $(CONTAINER_NAME) bash -lc 'verilator "$$@"' --
endif

.DEFAULT_GOAL := help

.PHONY: help lint cdc synth sta power-compare power-vcd-compare layout view see wave sim gls clean clean-all Ensure-running uvm-lint uvm-sim

# Display help information
help:
	@echo "========================================================================"
	@echo " Makefile for Industry-Standard ASIC Flow"
	@echo "========================================================================"
	@echo " Usage: make <target> [RTL_FILES=path/to/file.v]"
	@echo ""
	@echo " Available Targets:"
	@echo "   make lint          - Run Verilog linting checks on RTL"
	@echo "   make cdc           - Run Yosys + Python Clock Domain Crossing (CDC) checks"
	@echo "   make synth         - Synthesize RTL to gate-level netlist (Yosys)"
	@echo "   make sta           - Run Static Timing Analysis (OpenSTA)"
	@echo "   make power-compare     - Compare power (static toggle-rate, OpenSTA)"
	@echo "   make power-vcd-compare - Compare power using real VCD switching activity"
	@echo "   make layout        - Run physical design layout flow (LibreLane)"
	@echo "   make view          - Open the latest GDS layout in KLayout"
	@echo "   make gls           - Run Post-Layout Gate-Level Simulation (Icarus)"
	@echo "   make wave          - View simulation waveforms in GTKWave"
	@echo "   make uvm-lint      - Lint/compile the SystemVerilog UVM environment (slang)"
	@echo "   make uvm-sim       - Compile and run UVM tests (SIM=slang|verilator|questa|vcs|xcelium)"
	@echo "   make clean         - Clean temporary logs, scripts, and simulation outputs"
	@echo "   make clean-all     - Deep clean everything including run databases"
	@echo "   make help          - Display this help message"
	@echo "========================================================================"

# Run the linter (run from root, write log to lint/work)
lint: Ensure-running
	@echo "[INFO] Running linters on $(RTL_FILES)..."
	@mkdir -p lint/work
	@$(VLINT) -a $(RTL_FILES) 2>&1 | tee lint/work/lint_report.log

# Run Yosys synthesis (run from root, write output to synth/work)
synth: Ensure-running
	@echo "[INFO] Generating synthesis scripts..."
	@rm -rf synth/work/* synth/scripts/*
	@mkdir -p synth/work synth/scripts
	@echo "read_verilog $(RTL_FILES)" > synth/work/synth.ys
	@echo "synth -top $(DESIGN_NAME)" >> synth/work/synth.ys
	@echo "dfflibmap -liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib" >> synth/work/synth.ys
	@echo "abc -liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib" >> synth/work/synth.ys
	@echo "write_verilog synth/work/$(DESIGN_NAME)_synth.v" >> synth/work/synth.ys
	@echo "stat" >> synth/work/synth.ys
	@echo "[INFO] Running Yosys synthesis..."
	@$(YOSYS) -s synth/work/synth.ys 2>&1 | tee synth/work/synth_report.log

# Run Clock Domain Crossing checks
cdc: Ensure-running
	@echo "[INFO] Generating CDC JSON netlist with Yosys..."
	@$(YOSYS) -p "read_verilog $(RTL_FILES); hierarchy -check -top $(DESIGN_NAME); proc; flatten; write_json cdc_netlist.json" 2>&1 | tee cdc_yosys.log
	@echo "[INFO] Running CDC checker script..."
	python3 cdc_check.py

# Run Static Timing Analysis (run from root, write outputs to sta/work)
sta: Ensure-running
	@if [ ! -f synth/work/$(DESIGN_NAME)_synth.v ]; then \
		echo "[INFO] Netlist not found. Running synthesis first..." ; \
		$(MAKE) synth RTL_FILES=$(RTL_FILES) ; \
	fi
	@echo "[INFO] Running Static Timing Analysis..."
	@rm -rf sta/work/*
	@mkdir -p sta/constraints sta/work
	@if [ ! -f sta/constraints/$(DESIGN_NAME).sdc ]; then \
		echo "[WARNING] SDC file not found. Generating default constraints..." ; \
		echo "create_clock -name clk -period $(CLOCK_PERIOD) [get_ports clk]" > sta/constraints/$(DESIGN_NAME).sdc ; \
		echo "set_input_delay 2 -clock clk [get_ports {rst cfg_wr lane_sel f_sel mode_wr mode_in data_valid digital_data freeze}]" >> sta/constraints/$(DESIGN_NAME).sdc ; \
		echo "set_output_delay 2 -clock clk [all_outputs]" >> sta/constraints/$(DESIGN_NAME).sdc ; \
	fi
	@echo "read_liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib" > sta/work/sta.tcl
	@echo "read_verilog synth/work/$(DESIGN_NAME)_synth.v" >> sta/work/sta.tcl
	@echo "link_design $(DESIGN_NAME)" >> sta/work/sta.tcl
	@echo "read_sdc sta/constraints/$(DESIGN_NAME).sdc" >> sta/work/sta.tcl
	@echo "report_checks" >> sta/work/sta.tcl
	@echo "report_tns" >> sta/work/sta.tcl
	@echo "report_wns" >> sta/work/sta.tcl
	@echo "exit" >> sta/work/sta.tcl
	@$(STA) sta/work/sta.tcl 2>&1 | tee sta/work/$(DESIGN_NAME)_sta_report.log

# Compare power consumption across different modes (Mode 0-1 and Freeze)
power-compare: Ensure-running
	@if [ ! -f synth/work/$(DESIGN_NAME)_synth.v ]; then \
		echo "[INFO] Netlist not found. Running synthesis first..." ; \
		$(MAKE) synth RTL_FILES=$(RTL_FILES) ; \
	fi
	@echo "[INFO] Running Mode-based Power Comparison (static toggle-rate)..."
	@$(STA) sta/work/power_compare.tcl 2>&1 | tee sta/work/power_compare_report.log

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
	mkdir -p dv/work; \
	for mode in 0 1 4; do \
		if [ $$mode -eq 4 ]; then \
			mode_name="freeze"; \
		else \
			mode_name="mode$$mode"; \
		fi; \
		echo "  [GLS] Simulating $$mode_name ..."; \
		$(IVERILOG) -DFUNCTIONAL \
			-DTEST_MODE=$$mode \
			"-DVCD_FILE=\"dv/work/power_$$mode_name.vcd\"" \
			-o dv/work/power_gls_$$mode_name.vvp \
			/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/primitives.v \
			/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/sky130_fd_sc_hd.v \
			dv/testbenches/asic_power_tb.v \
			$$netlist; \
		$(VVP) dv/work/power_gls_$$mode_name.vvp; \
		echo "  [GLS] $$mode_name VCD generated."; \
	done; \
	echo "[INFO] Running VCD-based Power Analysis with OpenSTA..."; \
	$(STA) sta/work/power_vcd_compare.tcl 2>&1 | tee sta/work/power_vcd_compare_report.log

# Run Physical Design Layout Flow (run from pd/ directory)
layout: Ensure-running
	@echo "[INFO] Ensuring pin placement config..." \
	@rm -rf pd/work/runs/*
	@mkdir -p pd/config pd/runs pd/work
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
		echo "clk_pwm" >> pd/config/pin_order.cfg; \
		echo "rst" >> pd/config/pin_order.cfg; \
		echo "cfg_wr" >> pd/config/pin_order.cfg; \
		echo "lane_sel.*" >> pd/config/pin_order.cfg; \
		echo "f_sel.*" >> pd/config/pin_order.cfg; \
		echo "mode_wr" >> pd/config/pin_order.cfg; \
		echo "mode_in" >> pd/config/pin_order.cfg; \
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
	@echo "[INFO] Running LibreLane flow..."
	@cd pd && $(LIBRELANE) work/asic.json 2>&1 | tee work/layout.log

# View GDS Layout
view see: Ensure-running
	@latest_gds=$$(find pd/work/runs -name "$(DESIGN_NAME).gds" -path "*/final/gds/*" | sort | tail -n 1); \
	if [ -z "$$latest_gds" ]; then \
		echo "[ERROR] No layout output found for $(DESIGN_NAME). Run 'make layout' first."; \
		exit 1; \
	fi; \
	echo "[INFO] Opening $$latest_gds in KLayout..."; \
	$(KLAYOUT) $$latest_gds &

# RTL Simulation
sim: Ensure-running
	@echo "[INFO] Running RTL Simulation of $(DESIGN_NAME)_tb..."
	@rm -f dv/work/sim.vvp dv/work/waveform.vcd
	@mkdir -p dv/work
	@$(IVERILOG) -o dv/work/sim.vvp \
		$(RTL_FILES) \
		dv/testbenches/$(DESIGN_NAME)_tb.v
	@$(VVP) dv/work/sim.vvp

# Post-Layout Gate-Level Simulation (run from dv/ directory)
gls: Ensure-running
	@latest_run=$$(find pd/work/runs -maxdepth 1 -name "RUN_*" | sort | tail -n 1); \
	if [ -z "$$latest_run" ]; then \
		echo "[ERROR] No layout run found. Run 'make layout' first."; \
		exit 1; \
	fi; \
	netlist="$$latest_run/final/nl/$(DESIGN_NAME).nl.v"; \
	echo "[INFO] Running GLS on netlist: $$netlist"; \
	rm -f dv/work/gls.vvp dv/work/waveform.vcd; \
	mkdir -p dv/work; \
	$(IVERILOG) -DFUNCTIONAL -o dv/work/gls.vvp \
		/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/primitives.v \
		/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/sky130_fd_sc_hd.v \
		dv/testbenches/$(DESIGN_NAME)_tb.v \
		$$netlist; \
	$(VVP) dv/work/gls.vvp

# View Simulation Waveforms
wave:
	@if [ ! -f dv/work/waveform.vcd ]; then \
		echo "[ERROR] No waveform.vcd file found. Run 'make gls' first."; \
		exit 1; \
	fi; \
	echo "[INFO] Opening dv/work/waveform.vcd in GTKWave..."; \
	gtkwave dv/work/waveform.vcd &

# Clean temporary work files (retaining runs/layouts)
clean:
	@echo "[INFO] Cleaning up temporary logs and scripts..."
	rm -rf lint/work/*
	rm -rf synth/work/*
	rm -rf sta/work/*
	rm -rf pd/work/*
	rm -rf dv/work/*
	rm -f dv/waveform.vcd

# Deep clean everything including run databases
clean-all: clean
	@echo "[INFO] Cleaning all databases and run outputs..."
	rm -rf pd/work/runs/*

Ensure-running:
ifeq ($(INSIDE_CONTAINER),0)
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
	@mkdir -p dv/work
	@$(SLANG) --timescale 1ns/1ps $(UVM_INC) $(UVM_FILES)

uvm-sim: Ensure-running
	@mkdir -p dv/work
	@if [ "$(SIM)" = "slang" ]; then \
		echo "[INFO] Performing syntax elaboration with slang..." ; \
		$(SLANG) --timescale 1ns/1ps $(UVM_INC) $(UVM_FILES) ; \
	elif [ "$(SIM)" = "verilator" ]; then \
		echo "[INFO] Compiling and running with Verilator..." ; \
		$(VERILATOR) --binary --timing -Wno-fatal +define+UVM_NO_DPI $(UVM_INC) $(UVM_FILES) ; \
		./obj_dir/Vuvm_pkg +UVM_TESTNAME=$(UVM_TESTNAME) ; \
	elif [ "$(SIM)" = "vcs" ]; then \
		echo "[INFO] Running with Synopsys VCS..." ; \
		vcs -sverilog -ntb_opts uvm-1.2 +incdir+dv/agent/asic_config_agent+dv/agent/asic_data_agent+dv/agent/asic_output_agent+dv/env+dv/tests+dv/seq+dv/tb $(RTL_FILES) dv/tb/top.sv -top top -R +UVM_TESTNAME=$(UVM_TESTNAME) ; \
	elif [ "$(SIM)" = "questa" ] || [ "$(SIM)" = "modelsim" ]; then \
		echo "[INFO] Running with Siemens Questa..." ; \
		vlib work ; \
		vlog +incdir+dv/uvm-1.2/src +incdir+dv/agent/asic_config_agent+dv/agent/asic_data_agent+dv/agent/asic_output_agent+dv/env+dv/tests+dv/seq+dv/tb dv/uvm-1.2/src/uvm_pkg.sv dv/tb/asic_if.sv dv/agent/asic_config_agent/asic_config_agent_pkg.sv dv/agent/asic_data_agent/asic_data_agent_pkg.sv dv/agent/asic_output_agent/asic_output_agent_pkg.sv dv/env/asic_env_pkg.sv dv/tests/asic_test_pkg.sv $(RTL_FILES) dv/tb/top.sv ; \
		vsim -c top +UVM_TESTNAME=$(UVM_TESTNAME) -do "run -all; quit" ; \
	elif [ "$(SIM)" = "xcelium" ]; then \
		echo "[INFO] Running with Cadence Xcelium..." ; \
		xrun -uvm $(UVM_INC) $(UVM_FILES) +UVM_TESTNAME=$(UVM_TESTNAME) ; \
	else \
		echo "[ERROR] Unknown simulator: $(SIM). Supported: slang, verilator, vcs, questa, xcelium" ; \
		exit 1; \
	fi
