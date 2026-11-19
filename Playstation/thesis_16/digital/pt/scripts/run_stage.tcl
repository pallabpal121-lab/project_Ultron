# ==============================================================================
# PrimeTime Main Flow Driver Script
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]
source [file join $script_dir common.tcl]

set config_file [flow::require_env FLOW_CONFIG]
source $config_file

set stage [flow::require_env FLOW_STAGE]

puts "FLOW: Running PrimeTime STA stage: $stage"

if {$stage eq "all" || $stage eq "read"} {
    source [file join $script_dir 01_read_design.tcl]
}
if {$stage eq "all" || $stage eq "constraints"} {
    source [file join $script_dir 02_read_constraints.tcl]
}
if {$stage eq "all" || $stage eq "update"} {
    source [file join $script_dir 03_update_timing.tcl]
}
if {$stage eq "all" || $stage eq "report"} {
    source [file join $script_dir 04_report_timing.tcl]
}

puts "FLOW: PrimeTime stage '$stage' finished successfully."
exit 0
