# ==============================================================================
# Stage 02: Read Constraints
# ==============================================================================

puts "FLOW: ===== Stage 02: Read Constraints ====="

set sdc_file [flow::require_value SDC_FILE]

if {$sdc_file ne "" && [file exists $sdc_file]} {
    puts "FLOW: Reading SDC constraints: $sdc_file"
    read_sdc $sdc_file
}

puts "FLOW: Checking timing constraints integrity..."
check_timing > [file join [flow::require_value REPORT_DIR] 02_check_timing.rpt]

puts "FLOW: Completed Stage 02: Read Constraints"
