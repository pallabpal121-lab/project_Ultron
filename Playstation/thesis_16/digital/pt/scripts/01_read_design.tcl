# ==============================================================================
# Stage 01: Read Design & Libraries into PrimeTime
# ==============================================================================

puts "FLOW: ===== Stage 01: Read Design & Libraries ====="

set target_library [flow::require_value TARGET_LIBRARY_FILES]
set link_library   [flow::require_value LINK_LIBRARY_FILES]
set netlist_files  [flow::require_value NETLIST_FILES]
set design_name    [flow::require_value DESIGN_NAME]

set_app_var target_library $target_library
set_app_var link_library   $link_library

foreach netlist $netlist_files {
    puts "FLOW: Reading Verilog netlist: $netlist"
    read_verilog $netlist
}

puts "FLOW: Linking design '$design_name'..."
current_design $design_name
link_design

puts "FLOW: Completed Stage 01: Read Design"
