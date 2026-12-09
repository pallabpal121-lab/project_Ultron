# ==============================================================================
# Synopsys Formality Logical Equivalence Checking (LEC) Driver
# Modes (LEC_MODE):
#   rtl_vs_synth : RTL (00_rtl/asic.v)        vs Pre-DFT Synthesis (asic_synth.v)
#   rtl_vs_dft   : RTL (00_rtl/asic.v)        vs DFT Scan Netlist  (asic_scan.v)
#   rtl_vs_pnr   : RTL (00_rtl/asic.v)        vs Post-PnR Netlist  (asic.v)
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]
source [file join $script_dir "common.tcl"]

set flow_root   [flow::require_env "FLOW_ROOT"]
set flow_config [flow::require_env "FLOW_CONFIG"]
set run_dir     [flow::require_env "FLOW_RUN_DIR"]
set lec_mode    [flow::require_env "LEC_MODE"]

source $flow_config

set design_name [flow::require_value DESIGN_NAME]
set report_dir  [file join $run_dir "reports"]
file mkdir $report_dir

puts "FLOW: ===== Formality LEC ($lec_mode) for '$design_name' ====="
flow::setup_lec_session $lec_mode $flow_root $design_name

match
set verify_status [verify]

redirect -file [file join $report_dir "${lec_mode}_summary.rpt"] {
    puts "Formality Equivalence Check: $lec_mode ($design_name)"
    puts "Status: [expr {$verify_status ? {SUCCEEDED} : {FAILED}}]"
    report_matched_points
    report_unmatched_points
}
redirect -file [file join $report_dir "${lec_mode}_passing.rpt"] { report_passing_points }
redirect -file [file join $report_dir "${lec_mode}_failing.rpt"] { report_failing_points }

if {!$verify_status} {
    error "FLOW ERROR: Formality verification FAILED for '$lec_mode'. See [file join $report_dir ${lec_mode}_failing.rpt]"
}

puts "FLOW: Formality LEC ($lec_mode) SUCCEEDED."
exit
