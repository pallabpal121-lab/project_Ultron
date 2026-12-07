# ==============================================================================
# Stage 04: Compile with Scan & Insert DFT / Scan Chains
# ==============================================================================

puts "FLOW: ===== Stage 04: Compile with Scan & Insert DFT ====="

flow::source_hook PRE_INSERT_DFT_SCRIPT

set report_dir [file join [flow::require_value REPORT_DIR] "04_insert_dft"]
file mkdir $report_dir

puts "FLOW: Compiling design with scan cell replacement (compile -scan)..."
# Avoid QN-only flip-flops so reset AutoFix rewires every async reset cleanly across all 210 cells
catch { set_dont_use [get_lib_cells */sdcrn*] }
catch { set_dont_use [get_lib_cells */dfcrn*] }
compile -scan

puts "FLOW: Previewing DFT scan chain architecture..."
redirect -file [file join $report_dir "preview_dft.rpt"] {
    preview_dft -show all
}

puts "FLOW: Inserting DFT / stitching scan chains (insert_dft)..."
insert_dft

puts "FLOW: Running Post-DFT DRC with test coverage estimation..."
redirect -file [file join $report_dir "post_dft_drc.rpt"] {
    dft_drc -coverage_estimate -verbose
}

flow::write_dft_reports "04_insert_dft"

flow::source_hook POST_INSERT_DFT_SCRIPT

puts "FLOW: Completed Stage 04: Insert DFT"
