# ==============================================================================
# Preflight Validation Script for ICValidator (License-Free)
# ==============================================================================

if {$argc < 1} {
    puts stderr "Usage: tclsh preflight.tcl <config_file>"
    exit 1
}

set config_file [lindex $argv 0]
if {![file exists $config_file]} {
    puts stderr "ERROR: Configuration file not found: $config_file"
    exit 2
}

source [file join [file dirname [info script]] common.tcl]
source $config_file

puts "PREFLIGHT: Validating ICValidator physical verification setup..."
puts "  DESIGN_NAME: [flow::require_value DESIGN_NAME]"

set drc_file [flow::require_value DRC_RUNSET]
flow::check_file_exists $drc_file "DRC Runset (.rs)"
puts "  [file tail $drc_file]: OK"

set netlists [flow::require_value NETLIST_FILES]
foreach netlist $netlists {
    flow::check_file_exists $netlist "Synthesized Netlist (.v)"
    puts "  [file tail $netlist]: OK"
}

puts "PREFLIGHT: All ICValidator setup paths validated successfully."
