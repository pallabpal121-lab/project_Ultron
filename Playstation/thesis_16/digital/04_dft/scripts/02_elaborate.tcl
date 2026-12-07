# ==============================================================================
# Stage 02: Elaborate, Link & Apply Constraints
# ==============================================================================

puts "FLOW: ===== Stage 02: Elaborate, Link & Apply Constraints ====="

flow::source_hook PRE_ELABORATE_SCRIPT

set design_name [flow::require_value DESIGN_NAME]
set sdc_file    [flow::require_value SDC_FILE]
set report_dir  [file join [flow::require_value REPORT_DIR] "02_elaborate"]

file mkdir $report_dir

puts "FLOW: Elaborating top module '$design_name'..."
elaborate $design_name
current_design $design_name

puts "FLOW: Linking design..."
link

puts "FLOW: Running check_design..."
redirect -file [file join $report_dir "check_design.rpt"] {
    check_design
}

if {$sdc_file ne "" && [file exists $sdc_file]} {
    puts "FLOW: Reading SDC constraints: $sdc_file"
    read_sdc $sdc_file
}

flow::source_hook POST_ELABORATE_SCRIPT

puts "FLOW: Completed Stage 02: Elaborate"
