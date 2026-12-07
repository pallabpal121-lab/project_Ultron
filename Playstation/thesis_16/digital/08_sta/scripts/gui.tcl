# ==============================================================================
# PrimeTime GUI Startup Script
# ==============================================================================

source [file join [file dirname [info script]] common.tcl]
source $::env(FLOW_CONFIG)

set target_library [flow::require_value TARGET_LIBRARY_FILES]
set link_library   [flow::require_value LINK_LIBRARY_FILES]
set netlist_files  [flow::require_value NETLIST_FILES]
set design_name    [flow::require_value DESIGN_NAME]
set sdc_file       [flow::require_value SDC_FILE]

set_app_var target_library $target_library
set_app_var link_library   $link_library

foreach netlist $netlist_files {
    catch { read_verilog $netlist }
}

catch { current_design $design_name }
catch { link_design }

if {$sdc_file ne "" && [file exists $sdc_file]} {
    catch { read_sdc $sdc_file }
}

catch { update_timing -full }

puts "GUI Setup: PrimeTime STA design loaded."
