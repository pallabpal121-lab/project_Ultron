# ==============================================================================
# Stage 03: Compile / Synthesis
# ==============================================================================

puts "FLOW: ===== Stage 03: Compile / Synthesis ====="

set report_dir [flow::require_value REPORT_DIR]

puts "FLOW: Running logic synthesis..."
compile -map_effort medium

puts "FLOW: Generating synthesis reports..."
report_qor          > [file join $report_dir 03_qor.rpt]
report_timing       > [file join $report_dir 03_timing.rpt]
report_area         > [file join $report_dir 03_area.rpt]
report_power        > [file join $report_dir 03_power.rpt]

puts "FLOW: Completed Stage 03: Compile"
