# ==============================================================================
# Stage 04: Export Deliverables
# ==============================================================================

puts "FLOW: ===== Stage 04: Export Deliverables ====="

set design_name [flow::require_value DESIGN_NAME]
set output_dir  [flow::require_value OUTPUT_DIR]

set netlist_out [file join $output_dir "${design_name}_synth.v"]
set sdc_out     [file join $output_dir "${design_name}_synth.sdc"]
set ddc_out     [file join $output_dir "${design_name}_synth.ddc"]

puts "FLOW: Writing gate-level Verilog netlist: $netlist_out"
write -format verilog -hierarchy -output $netlist_out

puts "FLOW: Writing output SDC constraints: $sdc_out"
write_sdc $sdc_out

puts "FLOW: Writing DDC design database: $ddc_out"
write -format ddc -hierarchy -output $ddc_out

puts "FLOW: Completed Stage 04: Finish"
