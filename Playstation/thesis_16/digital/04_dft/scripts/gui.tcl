# ==============================================================================
# GUI Interactive Startup Script for TestMAX DFT / Design Vision
# ==============================================================================

set FLOW_ROOT   $::env(FLOW_ROOT)
set FLOW_CONFIG $::env(FLOW_CONFIG)

source [file join [file dirname [info script]] common.tcl]
source $FLOW_CONFIG

set design_name    [flow::require_value DESIGN_NAME]
set target_library [flow::require_value TARGET_LIBRARY_FILES]
set link_library   [flow::require_value LINK_LIBRARY_FILES]
set rtl_files      [flow::require_value RTL_FILES]
set sdc_file       [flow::require_value SDC_FILE]

set_app_var target_library $target_library
set_app_var link_library   $link_library

puts "GUI Setup: Analyzing RTL files..."
foreach rtl $rtl_files {
    catch { analyze -format verilog $rtl }
}

puts "GUI Setup: Elaborating top module '$design_name'..."
catch { elaborate $design_name }
catch { current_design $design_name }
catch { link }

if {$sdc_file ne "" && [file exists $sdc_file]} {
    puts "GUI Setup: Reading SDC constraints..."
    catch { read_sdc $sdc_file }
}

puts "GUI Setup: Design '$design_name' loaded ready for interactive DFT operations."
