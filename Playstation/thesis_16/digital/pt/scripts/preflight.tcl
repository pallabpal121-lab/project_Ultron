# ==============================================================================
# Preflight Validation Script for PrimeTime (License-Free)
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

puts "PREFLIGHT: Validating PrimeTime STA configuration..."
puts "  DESIGN_NAME: [flow::require_value DESIGN_NAME]"

set target_libs [flow::require_value TARGET_LIBRARY_FILES]
foreach lib $target_libs {
    flow::check_file_exists $lib "Target Library (.db)"
    puts "  [file tail $lib]: OK"
}

set netlists [flow::require_value NETLIST_FILES]
foreach netlist $netlists {
    flow::check_file_exists $netlist "Synthesized Netlist (.v)"
    puts "  [file tail $netlist]: OK"
}

set sdc_file [flow::require_value SDC_FILE]
if {$sdc_file ne ""} {
    flow::check_file_exists $sdc_file "SDC Constraints (.sdc)"
    puts "  [file tail $sdc_file]: OK"
}

puts "PREFLIGHT: All PrimeTime setup paths validated successfully."
