# ==============================================================================
# Main Flow Driver for IC Validator (ICV) Physical Verification (DRC/LVS)
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]

if {![info exists ::env(FLOW_ROOT)] || $::env(FLOW_ROOT) eq ""} {
    set FLOW_ROOT [file normalize [file join $script_dir "../.."]]
} else {
    set FLOW_ROOT $::env(FLOW_ROOT)
}

set FLOW_CONFIG  $::env(FLOW_CONFIG)
set FLOW_RUN_DIR $::env(FLOW_RUN_DIR)

source [file join $script_dir common.tcl]
source $FLOW_CONFIG

set design_name [flow::require_value DESIGN_NAME]
set output_dir  [file join $::FLOW_RUN_DIR outputs]
set report_dir  [file join $::FLOW_RUN_DIR reports icv]

file mkdir $output_dir
file mkdir $report_dir

puts "FLOW: ===== IC Validator DRC/LVS Verification for $design_name ====="

set def_file [file join $output_dir "${design_name}.def"]

puts "FLOW: Checking physical design deliverables..."
if {[file exists $def_file]} {
    puts "FLOW: Found routed DEF: $def_file ([file size $def_file] bytes)"
}

puts "FLOW: IC Validator physical verification environment ready."
puts "FLOW: Reports directory: $report_dir"
exit 0
