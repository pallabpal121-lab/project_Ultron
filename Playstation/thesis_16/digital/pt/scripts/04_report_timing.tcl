# ==============================================================================
# Stage 04: Generate STA Timing Reports & Deliverables
# ==============================================================================

puts "FLOW: ===== Stage 04: Generate STA Reports ====="

set report_dir [flow::require_value REPORT_DIR]
set output_dir [flow::require_value OUTPUT_DIR]
set design_name [flow::require_value DESIGN_NAME]

puts "FLOW: Reporting setup timing (max delay)..."
report_timing -delay_type max -max_paths 10 > [file join $report_dir 04_setup_timing.rpt]

puts "FLOW: Reporting hold timing (min delay)..."
report_timing -delay_type min -max_paths 10 > [file join $report_dir 04_hold_timing.rpt]

puts "FLOW: Reporting QoR summary..."
report_analysis_coverage > [file join $report_dir 04_analysis_coverage.rpt]
report_global_slack > [file join $report_dir 04_global_slack.rpt]

puts "FLOW: Exporting annotated SDC deliverable..."
write_sdc [file join $output_dir "${design_name}_pt.sdc"]

puts "FLOW: Completed Stage 04: Report Timing"
