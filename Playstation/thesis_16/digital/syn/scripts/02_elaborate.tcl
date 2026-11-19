# ==============================================================================
# Stage 02: Elaborate & Apply Constraints
# ==============================================================================

puts "FLOW: ===== Stage 02: Elaborate & Apply Constraints ====="

set design_name [flow::require_value DESIGN_NAME]
set sdc_file    [flow::require_value SDC_FILE]

puts "FLOW: Elaborating design '$design_name'..."
elaborate $design_name
current_design $design_name

puts "FLOW: Linking design..."
link
check_design > [file join [flow::require_value REPORT_DIR] 02_check_design.rpt]

if {$sdc_file ne "" && [file exists $sdc_file]} {
    puts "FLOW: Reading SDC constraints file: $sdc_file"
    read_sdc $sdc_file
}

puts "FLOW: Completed Stage 02: Elaborate"
