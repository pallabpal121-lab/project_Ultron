# ==============================================================================
# Design Compiler GUI Startup Script
# ==============================================================================

source [file join [file dirname [info script]] common.tcl]
source $::env(FLOW_CONFIG)

set target_library [flow::require_value TARGET_LIBRARY_FILES]
set link_library   [flow::require_value LINK_LIBRARY_FILES]
set rtl_files      [flow::require_value RTL_FILES]

set_app_var target_library $target_library
set_app_var link_library   $link_library

foreach rtl $rtl_files {
    puts "GUI Setup: Analyzing Verilog file: $rtl"
    catch { analyze -format verilog $rtl }
}

set design_name [flow::require_value DESIGN_NAME]
puts "GUI Setup: Elaborating top module $design_name..."
catch { elaborate $design_name }
catch { current_design $design_name }

puts "GUI Setup: Design loaded for GUI exploration."
