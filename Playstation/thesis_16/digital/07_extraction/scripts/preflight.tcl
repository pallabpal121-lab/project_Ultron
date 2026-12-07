# ==============================================================================
# Preflight Validation Script for StarRC Extraction (License-Free)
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

puts "PREFLIGHT: Validating Parasitic Extraction setup..."
puts "  DESIGN_NAME: [flow::require_value DESIGN_NAME]"

foreach {var desc} {
    TLUPLUS_FILE     "TLUPlus Technology Model (.tlup)"
    TLUPLUS_MAP_FILE "TLUPlus Layer Map (.map)"
} {
    set p [flow::require_value $var]
    flow::check_file_exists $p $desc
    puts "  [file tail $p]: OK"
}

puts "PREFLIGHT: Parasitic extraction setup validated successfully."
