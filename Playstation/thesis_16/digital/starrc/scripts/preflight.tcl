# ==============================================================================
# Preflight Validation Script for StarRC (License-Free)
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

puts "PREFLIGHT: Validating StarRC extraction setup..."
puts "  DESIGN_NAME: [flow::require_value DESIGN_NAME]"

set cmd_file [flow::require_value STARRC_CMD_FILE]
flow::check_file_exists $cmd_file "StarRC Command File (.cmd)"
puts "  [file tail $cmd_file]: OK"

set netlists [flow::require_value NETLIST_FILES]
foreach netlist $netlists {
    flow::check_file_exists $netlist "Synthesized Netlist (.v)"
    puts "  [file tail $netlist]: OK"
}

puts "PREFLIGHT: All StarRC setup paths validated successfully."
