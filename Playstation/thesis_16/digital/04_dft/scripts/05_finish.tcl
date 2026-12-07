# ==============================================================================
# Stage 05: Export DFT Deliverables & Final Reports
# ==============================================================================

puts "FLOW: ===== Stage 05: Export DFT Deliverables & Final Reports ====="

flow::source_hook PRE_FINISH_SCRIPT

set design_name [flow::require_value DESIGN_NAME]
set output_dir  [flow::require_value OUTPUT_DIR]
set report_dir  [file join [flow::require_value REPORT_DIR] "05_finish"]

file mkdir $output_dir
file mkdir $report_dir

set netlist_out [file join $output_dir "${design_name}_scan.v"]
set spf_out     [file join $output_dir "${design_name}_scan.spf"]
set scandef_out [file join $output_dir "${design_name}_scan.scandef"]
set sdc_out     [file join $output_dir "${design_name}_scan.sdc"]
set ddc_out     [file join $output_dir "${design_name}_scan.ddc"]

puts "FLOW: Eliminating Verilog assign/feedthrough statements before scan netlist export..."
set_fix_multiple_port_nets -all -buffer_constants -feedthroughs
change_names -rules verilog -hierarchy
set_app_var verilogout_no_tri true
set_app_var verilogout_equation false

puts "FLOW: Constrain DFT boundary ports for clean downstream STA..."
set _dft_in_ports [get_ports -quiet {test_se test_si test_mode}]
if {[sizeof_collection $_dft_in_ports] > 0} {
    catch { set_driving_cell -lib_cell buffd2 -pin Z $_dft_in_ports }
    catch { set_input_delay 2.0 -clock clk $_dft_in_ports }
}
set _dft_out_ports [get_ports -quiet {test_so}]
if {[sizeof_collection $_dft_out_ports] > 0} {
    catch { set_load 0.05 $_dft_out_ports }
    catch { set_output_delay 2.0 -clock clk $_dft_out_ports }
}

puts "FLOW: Writing scan-inserted Verilog netlist: $netlist_out"
write -format verilog -hierarchy -output $netlist_out

puts "FLOW: Writing STIL Procedure File (SPF) for TestMAX ATPG: $spf_out"
write_test_protocol -output $spf_out

puts "FLOW: Writing ScanDEF file for ICC2 physical place & route: $scandef_out"
catch { write_scan_def -output $scandef_out }

puts "FLOW: Writing updated post-DFT SDC constraints: $sdc_out"
write_sdc $sdc_out

puts "FLOW: Writing synthesized DFT design database (DDC): $ddc_out"
write -format ddc -hierarchy -output $ddc_out

# Generate final reports
flow::write_dft_reports "05_finish"

flow::source_hook EXPORT_SCRIPT

puts "FLOW: Completed Stage 05: Finish"
puts "FLOW: Deliverables saved to: $output_dir"
