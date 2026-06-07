#!/bin/bash
# ========================================================================
# Reusable ASIC Project Bootstrapper Script
# Usage: ./init_project.sh <project_name>
# ========================================================================

# Colors for terminal output
COLOR_TITLE="\e[1;36m"
COLOR_SUCCESS="\e[1;32m"
COLOR_ERROR="\e[1;31m"
COLOR_RESET="\e[0m"

# Verify command arguments
if [ -z "$1" ]; then
    echo -e "${COLOR_ERROR}[ERROR] Missing project name argument!${COLOR_RESET}"
    echo "Usage: $0 <project_name>"
    exit 1
fi

PROJECT_NAME="$1"

# Check if directory already exists
if [ -d "$PROJECT_NAME" ]; then
    echo -e "${COLOR_ERROR}[ERROR] Directory '$PROJECT_NAME' already exists! Please choose a different name.${COLOR_RESET}"
    exit 1
fi

echo -e "${COLOR_TITLE}========================================================================"
echo " Bootstrapping New ASIC Project: '$PROJECT_NAME'"
echo -e "========================================================================${COLOR_RESET}"

# Step 1: Create industry-standard subdirectories
echo "[INFO] Creating directory tree..."
mkdir -p "$PROJECT_NAME/design"
mkdir -p "$PROJECT_NAME/dv/testbenches"
mkdir -p "$PROJECT_NAME/dv/work"
mkdir -p "$PROJECT_NAME/lint/work"
mkdir -p "$PROJECT_NAME/synth/work"
mkdir -p "$PROJECT_NAME/synth/scripts"
mkdir -p "$PROJECT_NAME/sta/constraints"
mkdir -p "$PROJECT_NAME/sta/work"
mkdir -p "$PROJECT_NAME/pd/config"
mkdir -p "$PROJECT_NAME/pd/runs"
mkdir -p "$PROJECT_NAME/pd/work"

# Step 2: Write project environment wrapper env.sh
echo "[INFO] Generating environment wrapper env.sh..."
cat << 'EOF' > "$PROJECT_NAME/env.sh"
# ========================================================================
# Project Environment Setup Script (env.sh)
# ========================================================================

if [ -n "$BASH_VERSION" ]; then
    PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
elif [ -n "$ZSH_VERSION" ]; then
    PROJECT_DIR="$(cd "$(dirname "${%):-%x}")" && pwd)"
else
    PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
fi

export PROJECT_DIR
export CONTAINER_NAME="iic-osic-tools_xvnc_uid_$(id -u)"

# Colors for output
if [ -t 1 ]; then
    COLOR_TITLE="\e[1;36m"
    COLOR_INFO="\e[1;32m"
    COLOR_WARN="\e[1;33m"
    COLOR_RESET="\e[0m"
else
    COLOR_TITLE=""
    COLOR_INFO=""
    COLOR_WARN=""
    COLOR_RESET=""
fi

echo -e "${COLOR_TITLE}"
echo "   ___       _   _                 _ _         "
echo "  / _ \ _ __| |_(_) __ _ _ __ __ _| (_)___  ___"
echo " / /_\ \ '__| __| |/ _\` | '__/ _\` | | / __|/ _ \\"
echo "/ /_\\\ \ |  | |_| | (_| | | | (_| | | \__ \  __/"
echo "\____/_\_|   \__|_|\__, |_|  \__,_|_|_|___/\___|"
echo "                   |___/                        "
echo -e "${COLOR_RESET}"
echo -e "${COLOR_INFO}[INFO] Setting up project environment in: ${PROJECT_DIR}${COLOR_RESET}"

# Check docker status
if ! command -v docker &> /dev/null; then
    echo -e "${COLOR_WARN}[WARNING] Docker command not found. Please install Docker to use the EDA tools.${COLOR_RESET}"
else
    if ! docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
        echo -e "${COLOR_INFO}[INFO] Starting Docker container '$CONTAINER_NAME'...${COLOR_RESET}"
        docker start "$CONTAINER_NAME" >/dev/null 2>&1 || echo -e "${COLOR_WARN}[WARNING] Could not start container automatically.${COLOR_RESET}"
    fi
fi

# Define wrapper executor
run_in_container() {
    local host_cwd="$PWD"
    local container_cwd="/foss/designs"
    local host_base="/home/pallab-pal/eda/designs"
    
    # Map host path to container path
    if [[ "$host_cwd" == "$host_base"* ]]; then
        container_cwd="/foss/designs${host_cwd#$host_base}"
    fi

    # Ensure container is running
    if ! docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
        echo -e "${COLOR_INFO}[INFO] Container '$CONTAINER_NAME' is not running. Starting it...${COLOR_RESET}" >&2
        docker start "$CONTAINER_NAME" >/dev/null
    fi

    local cmd="$1"
    shift
    
    # Translate host designs paths to container /foss/designs paths
    local translated_args=()
    for arg in "$@"; do
        if [ -e "$arg" ]; then
            local abs_path
            abs_path=$(realpath "$arg" 2>/dev/null || echo "$arg")
            if [[ "$abs_path" == "$host_base"* ]]; then
                translated_args+=("${abs_path//$host_base//foss\/designs}")
                continue
            fi
        fi
        if [[ "$arg" == *"$host_base"* ]]; then
            translated_args+=("${arg//$host_base//foss\/designs}")
            continue
        fi
        translated_args+=("$arg")
    done

    local tty_flag=""
    if [ -t 0 ] && [ -t 1 ]; then
        tty_flag="-t"
    fi

    docker exec -i $tty_flag -w "$container_cwd" "$CONTAINER_NAME" bash -lc "$cmd \"\${@}\"" -- "${translated_args[@]}"
}

# Export wrappers for EDA tools
iverilog() { run_in_container iverilog "$@"; }
vvp() { run_in_container vvp "$@"; }
verilator() { run_in_container verilator "$@"; }
slang() { run_in_container slang "$@"; }
verible-verilog-lint() { run_in_container verible-verilog-lint "$@"; }
surelog() { run_in_container surelog "$@"; }
yosys() { run_in_container yosys "$@"; }
sta() { run_in_container sta "$@"; }
librelane() { run_in_container librelane "$@"; }
sak-vlint() { run_in_container sak-vlint.sh "$@"; }

export -f run_in_container
export -f iverilog
export -f vvp
export -f verilator
export -f slang
export -f verible-verilog-lint
export -f surelog
export -f yosys
export -f sta
export -f librelane
export -f sak-vlint

echo -e "${COLOR_INFO}[INFO] Environment loaded! Run 'make help' inside the folder to see targets.${COLOR_RESET}"
EOF

# Step 3: Write project Master Makefile
echo "[INFO] Generating Master Makefile..."
cat << 'EOF' > "$PROJECT_NAME/Makefile"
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
  RTL_FILES = $(wildcard design/*.v)
endif

# Get design name dynamically
DESIGN_NAME = $(basename $(notdir $(firstword $(RTL_FILES))))
CLOCK_PERIOD ?= 10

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
endif

.DEFAULT_GOAL := help

.PHONY: help lint synth sta layout view see wave gls clean clean-all Ensure-running

# Display help information
help:
	@echo "========================================================================"
	@echo " Makefile for Industry-Standard ASIC Flow"
	@echo "========================================================================"
	@echo " Usage: make <target> [RTL_FILES=path/to/file.v]"
	@echo ""
	@echo " Available Targets:"
	@echo "   make lint    - Run Verilog linting checks on RTL"
	@echo "   make synth   - Synthesize RTL to gate-level netlist (Yosys)"
	@echo "   make sta     - Run Static Timing Analysis (OpenSTA)"
	@echo "   make layout  - Run physical design layout flow (LibreLane)"
	@echo "   make view    - Open the latest GDS layout in KLayout"
	@echo "   make gls     - Run Post-Layout Gate-Level Simulation (Icarus)"
	@echo "   make wave    - View simulation waveforms in GTKWave"
	@echo "   make clean   - Clean temporary logs, scripts, and simulation outputs"
	@echo "   make clean-all - Deep clean everything including run databases"
	@echo "   make help    - Display this help message"
	@echo "========================================================================"

# Run the linter (run from root, write log to lint/work)
lint: Ensure-running
	@echo "[INFO] Running linters on $(RTL_FILES)..."
	@mkdir -p lint/work
	@$(VLINT) -a $(RTL_FILES) 2>&1 | tee lint/work/lint_report.log

# Run Yosys synthesis (run from root, write output to synth/work)
synth: Ensure-running
	@echo "[INFO] Generating synthesis scripts..."
	@mkdir -p synth/work synth/scripts
	@echo "read_verilog $(RTL_FILES)" > synth/work/synth.ys
	@echo "synth -top $(DESIGN_NAME)" >> synth/work/synth.ys
	@echo "dfflibmap -liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib" >> synth/work/synth.ys
	@echo "abc -liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib" >> synth/work/synth.ys
	@echo "write_verilog synth/work/$(DESIGN_NAME)_synth.v" >> synth/work/synth.ys
	@echo "stat" >> synth/work/synth.ys
	@echo "[INFO] Running Yosys synthesis..."
	@$(YOSYS) -s synth/work/synth.ys 2>&1 | tee synth/work/synth_report.log

# Run Static Timing Analysis (run from root, write outputs to sta/work)
sta: Ensure-running
	@if [ ! -f synth/work/$(DESIGN_NAME)_synth.v ]; then \
		echo "[INFO] Netlist not found. Running synthesis first..." ; \
		$(MAKE) synth RTL_FILES=$(RTL_FILES) ; \
	fi
	@echo "[INFO] Running Static Timing Analysis..."
	@mkdir -p sta/constraints sta/work
	@if [ ! -f sta/constraints/$(DESIGN_NAME).sdc ]; then \
		echo "[WARNING] SDC file not found. Generating default constraints..." ; \
		echo "create_clock -name clk -period $(CLOCK_PERIOD) [get_ports clk]" > sta/constraints/$(DESIGN_NAME).sdc ; \
		echo "set_input_delay 2 -clock clk [all_inputs]" >> sta/constraints/$(DESIGN_NAME).sdc ; \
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

# Run Physical Design Layout Flow (run from pd/ directory)
layout: Ensure-running
	@echo "[INFO] Ensuring pin placement config..."
	@mkdir -p pd/config pd/runs pd/work
	@if [ ! -f pd/config/pin_order.cfg ]; then \
		echo "#N" > pd/config/pin_order.cfg; \
		echo "" >> pd/config/pin_order.cfg; \
		echo "#S" >> pd/config/pin_order.cfg; \
		echo "" >> pd/config/pin_order.cfg; \
		echo "#E" >> pd/config/pin_order.cfg; \
		echo "" >> pd/config/pin_order.cfg; \
		echo "#W" >> pd/config/pin_order.cfg; \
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

# Post-Layout Gate-Level Simulation (run from dv/ directory)
gls: Ensure-running
	@latest_run=$$(find pd/work/runs -maxdepth 1 -name "RUN_*" | sort | tail -n 1); \
	if [ -z "$$latest_run" ]; then \
		echo "[ERROR] No layout run found. Run 'make layout' first."; \
		exit 1; \
	fi; \
	netlist="$$latest_run/final/nl/$(DESIGN_NAME).nl.v"; \
	echo "[INFO] Running GLS on netlist: $$netlist"; \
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
EOF

# Step 4: Generate a template RTL file
echo "[INFO] Generating template RTL file..."
cat << EOF > "$PROJECT_NAME/design/${PROJECT_NAME}.v"
module ${PROJECT_NAME} (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] data_in,
    output reg  [3:0] data_out
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 4'b0000;
        end else begin
            data_out <= data_in + 4'b0001;
        end
    end

endmodule
EOF

# Step 5: Generate a template testbench file
echo "[INFO] Generating template testbench file..."
cat << EOF > "$PROJECT_NAME/dv/testbenches/${PROJECT_NAME}_tb.v"
\`timescale 1ns/1ps

module ${PROJECT_NAME}_tb;
    reg        clk;
    reg        rst;
    reg  [3:0] data_in;
    wire [3:0] data_out;

    // Instantiate design
    ${PROJECT_NAME} uut (
        .clk      (clk),
        .rst      (rst),
        .data_in  (data_in),
        .data_out (data_out)
    );

    // Clock generator (10 ns)
    always begin
        #5 clk = ~clk;
    end

    initial begin
        clk     = 0;
        rst     = 1;
        data_in = 4'b0000;

        // VCD dumping configuration
        \$dumpfile("dv/work/waveform.vcd");
        \$dumpvars(0, ${PROJECT_NAME}_tb);

        #20;
        rst = 0;
        
        #10;
        data_in = 4'hA;
        #10;
        data_in = 4'h5;

        #50;
        \$display("[TB INFO] Template simulation finished successfully.");
        \$finish;
    end

endmodule
EOF

# Step 6: Generate standard .gitignore
echo "[INFO] Generating standard .gitignore..."
cat << 'EOF' > "$PROJECT_NAME/.gitignore"
# Exclude all dynamically generated tool workspaces
**/work/
**/runs/

# Exclude simulator binary files and waveforms
*.vvp
*.vcd
*.log
*.ys
*.tcl

# Exclude common system and editor files
.DS_Store
.vscode/
*.swp
*~
EOF

# Make files executable
chmod +x "$PROJECT_NAME/env.sh"

echo -e "${COLOR_SUCCESS}========================================================================"
echo " Project successfully bootstrapped under: ./$PROJECT_NAME"
echo " Next Steps to verify setup:"
echo "   1. cd $PROJECT_NAME"
echo "   2. source env.sh"
echo "   3. make lint"
echo "   4. make synth"
echo "   5. make sta"
echo "   6. make layout"
echo "   7. make gls"
echo -e "========================================================================${COLOR_RESET}"
