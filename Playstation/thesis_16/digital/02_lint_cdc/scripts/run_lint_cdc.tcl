# ==============================================================================
# Synopsys VC SpyGlass RTL Lint & CDC Analysis Driver
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]

if {![info exists ::env(FLOW_ROOT)] || $::env(FLOW_ROOT) eq ""} {
    set FLOW_ROOT [file normalize [file join $script_dir "../.."]]
} else {
    set FLOW_ROOT $::env(FLOW_ROOT)
}

if {![info exists ::env(FLOW_CONFIG)] || $::env(FLOW_CONFIG) eq ""} {
    set FLOW_CONFIG [file join $FLOW_ROOT "00_config" "design_setup.tcl"]
} else {
    set FLOW_CONFIG $::env(FLOW_CONFIG)
}

if {![info exists ::env(FLOW_RUN_DIR)] || $::env(FLOW_RUN_DIR) eq ""} {
    set FLOW_RUN_DIR [file normalize [file join $script_dir ".."]]
} else {
    set FLOW_RUN_DIR $::env(FLOW_RUN_DIR)
}

source $FLOW_CONFIG

set report_dir [file join $FLOW_RUN_DIR "reports"]
file mkdir $report_dir

puts "FLOW: ===== VC SpyGlass RTL Lint & CDC Verification for $DESIGN_NAME ====="

set_app_var enable_lint true
set_app_var enable_cdc true
set_app_var search_path [list . [file dirname $SDC_FILE] $SCL_LIB_DIR]
if {[info exists LINK_LIBRARY_FILES]} {
    set_app_var link_library $LINK_LIBRARY_FILES
}
catch { configure_lint_setup -goal lint_rtl }

foreach rtl_file $RTL_FILES {
    puts "FLOW: Analyzing RTL: $rtl_file"
    analyze -format verilog $rtl_file
}

puts "FLOW: Elaborating top module '$DESIGN_NAME'..."
elaborate $DESIGN_NAME

if {[file exists $SDC_FILE]} {
    puts "FLOW: Reading SDC constraints: $SDC_FILE"
    read_sdc $SDC_FILE
}

puts "FLOW: Running RTL Lint checks..."
check_lint
redirect -file [file join $report_dir "lint_summary.rpt"] { report_violations -app lint }
redirect -file [file join $report_dir "lint.rpt"]         { report_violations -app lint -verbose }

puts "FLOW: Running Clock Domain Crossing (CDC) checks..."
check_cdc
redirect -file [file join $report_dir "cdc_summary.rpt"]  { report_cdc }
redirect -file [file join $report_dir "cdc.rpt"]          { report_cdc -verbose }

puts "FLOW: VC SpyGlass Lint & CDC completed. Reports in $report_dir"
exit
