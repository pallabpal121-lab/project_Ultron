# ==============================================================================
# Main Flow Driver for TestMAX DFT Execution
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]

if {![info exists ::env(FLOW_ROOT)] || $::env(FLOW_ROOT) eq ""} {
    set FLOW_ROOT [file normalize [file join $script_dir "../.."]]
} else {
    set FLOW_ROOT $::env(FLOW_ROOT)
}

set FLOW_CONFIG  $::env(FLOW_CONFIG)
set FLOW_RUN_DIR $::env(FLOW_RUN_DIR)

if {[info exists ::env(FLOW_STAGE)]} {
    set FLOW_STAGE $::env(FLOW_STAGE)
} else {
    set FLOW_STAGE "all"
}

source [file join $script_dir common.tcl]
source [file join $script_dir stages.tcl]
source $FLOW_CONFIG

set_svf [file join [flow::require_value WORK_DIR] "[flow::require_value DESIGN_NAME]_dft.svf"]

set all_stages {import elaborate dft_setup insert_dft finish}

if {$FLOW_STAGE eq "all"} {
    set stages $all_stages
} else {
    set target_idx [lsearch -exact $all_stages $FLOW_STAGE]
    if {$target_idx >= 0} {
        set stages [lrange $all_stages 0 $target_idx]
    } else {
        error "Unknown stage '$FLOW_STAGE'. Allowed stages: all, import, elaborate, dft_setup, insert_dft, finish"
    }
}

puts "FLOW: Running TestMAX DFT pipeline stages: $stages"

foreach stage $stages {
    puts "FLOW: ===== starting $stage ====="
    set command_name "flow::run_${stage}"
    $command_name 1
    puts "FLOW: ===== completed $stage ====="
}

puts "FLOW: TestMAX DFT pipeline completed successfully."
exit 0
