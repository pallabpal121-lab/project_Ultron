# ==============================================================================
# Project Ultron - Thesis 256 ASIC Flow Configuration (SCL 180nm)
# ==============================================================================

set DESIGN_NAME "asic_256"

# Root directories
if {[info exists ::env(FLOW_ROOT)] && $::env(FLOW_ROOT) ne ""} {
    set FLOW_ROOT $::env(FLOW_ROOT)
} else {
    set FLOW_ROOT [file normalize [file join [file dirname [info script]] ".."]]
}

if {[info exists ::env(FLOW_RUN_DIR)] && $::env(FLOW_RUN_DIR) ne ""} {
    set BASE_RUN_DIR $::env(FLOW_RUN_DIR)
} else {
    set BASE_RUN_DIR $FLOW_ROOT
}

set PROJECT_ROOT $FLOW_ROOT

# SCL 180nm Technology Libraries (.db)
set SCL_LIB_DIR [file join $FLOW_ROOT "lib"]

set TARGET_LIBRARY_FILES [list \
    [file join $SCL_LIB_DIR "tsl18fs120_scl_ss.db"] \
]

set LINK_LIBRARY_FILES [list \
    "*" \
    [file join $SCL_LIB_DIR "tsl18fs120_scl_ss.db"] \
    [file join $SCL_LIB_DIR "tsl18fs120_scl_ff.db"] \
    [file join $SCL_LIB_DIR "tsl18fs120_typ.db"] \
]

# Physical Design Reference Libraries (NDM) & Technology File
set TECH_FILE "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_4LM.tf"
set REFERENCE_LIBS [list \
    [file join $SCL_LIB_DIR "scl180_ref.ndm"] \
]

# Design Sources
set RTL_FILES [list \
    [file join $FLOW_ROOT "rtl" "asic_256.v"] \
]

set TB_FILES [list \
    [file join $FLOW_ROOT "dv" "testbenches" "asic_256_tb.v"] \
]

# SDC Timing Constraints
set SDC_FILE [file join $FLOW_ROOT "sta" "constraints" "asic_256.sdc"]
set SDC_FILES [list $SDC_FILE]

# Gate-Level Netlist (Generated from Synthesis / PnR)
if {[file exists [file join $FLOW_ROOT "syn" "outputs" "asic_256_synth.v"]]} {
    set NETLIST_FILES [list [file join $FLOW_ROOT "syn" "outputs" "asic_256_synth.v"]]
} else {
    set NETLIST_FILES [list [file join $FLOW_ROOT "outputs" "asic_256_synth.v"]]
}

if {[file exists [file join $FLOW_ROOT "dft" "outputs" "asic_256_scan.scandef"]]} {
    set SCANDEF_FILE [file join $FLOW_ROOT "dft" "outputs" "asic_256_scan.scandef"]
} else {
    set SCANDEF_FILE [file join $FLOW_ROOT "outputs" "asic_256_scan.scandef"]
}

if {[file exists [file join $FLOW_ROOT "dft" "outputs" "asic_256_scan.spf"]]} {
    set SPF_FILE [file join $FLOW_ROOT "dft" "outputs" "asic_256_scan.spf"]
    set SCAN_NETLIST_FILE [file join $FLOW_ROOT "dft" "outputs" "asic_256_scan.v"]
} else {
    set SPF_FILE [file join $FLOW_ROOT "outputs" "asic_256_scan.spf"]
    set SCAN_NETLIST_FILE [file join $FLOW_ROOT "outputs" "asic_256_scan.v"]
}

# Power Plan & Physical Parameters
if {[file exists [file join $BASE_RUN_DIR "config" "power_plan.tcl"]]} {
    set POWER_PLAN_SCRIPT [file join $BASE_RUN_DIR "config" "power_plan.tcl"]
} else {
    set POWER_PLAN_SCRIPT [file join $FLOW_ROOT "config" "power_plan.tcl"]
}
set CORE_UTILIZATION  0.65
set CORE_OFFSET       15.0
set MIN_ROUTING_LAYER "M1"
set MAX_ROUTING_LAYER "TOP_M"

# DFT & ATPG Configuration
set CLOCK_PORTS       [list "clk" "clk_pwm"]
set RESET_PORTS       [list "rst"]
set SCAN_STYLE        "multiplexed_flip_flop"
set SCAN_CHAIN_COUNT  1
set SCAN_ENABLE_PORT  "test_se"
set SCAN_IN_PORTS     [list "test_si"]
set SCAN_OUT_PORTS    [list "test_so"]
set LIBRARY_FILES     [list [file join $SCL_LIB_DIR "tsl18fs120_scl.v"]]

# App options for ICC2
set GLOBAL_APP_OPTIONS [list]
set INIT_APP_OPTIONS   [list]
set PLACE_APP_OPTIONS  [list \
    {opt.dft.optimize_scan_chain true} \
    {opt.dft.clock_aware_scan_reorder true} \
]
set CTS_APP_OPTIONS    [list]
set ROUTE_APP_OPTIONS  [list]
set FINISH_APP_OPTIONS [list]

# Workspace Directories
set LOG_DIR    [file join $BASE_RUN_DIR "logs"]
set REPORT_DIR [file join $BASE_RUN_DIR "reports"]
set OUTPUT_DIR [file join $BASE_RUN_DIR "outputs"]
set WORK_DIR   [file join $BASE_RUN_DIR "work"]
