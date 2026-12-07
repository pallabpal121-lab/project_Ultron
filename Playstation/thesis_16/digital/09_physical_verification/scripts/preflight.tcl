# ==============================================================================
# Preflight Validation Script for Physical Verification (License-Free)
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

puts "PREFLIGHT: Validating Physical Verification setup..."
puts "  DESIGN_NAME: [flow::require_value DESIGN_NAME]"
puts "  TECH_FILE:   [flow::require_value TECH_FILE]"
flow::check_file_exists [flow::require_value TECH_FILE] "Technology File (.tf)"

puts "PREFLIGHT: Physical verification configuration validated successfully."
