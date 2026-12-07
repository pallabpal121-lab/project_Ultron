source [file join [file dirname [info script]] common.tcl]
source $::env(FLOW_CONFIG)

set design_name [flow::require_value DESIGN_NAME]
set netlist_files [flow::require_value NETLIST_FILES]
set library_files [flow::require_value LIBRARY_FILES]
set spf_file [flow::global_value SPF_FILE]
set clock_ports [flow::global_value CLOCK_PORTS]
set reset_ports [flow::global_value RESET_PORTS]

puts "GUI Setup: Reading libraries..."
foreach lib_file $library_files {
    catch { read_netlist -library $lib_file }
}

puts "GUI Setup: Reading netlists..."
foreach netlist_file $netlist_files {
    catch { read_netlist $netlist_file }
}

puts "GUI Setup: Building design model for $design_name..."
catch { run_build_model $design_name }

foreach clock_port $clock_ports {
    puts "GUI Setup: Setting clock port: $clock_port"
    catch { ::add_clocks 0 $clock_port }
}
foreach reset_port $reset_ports {
    puts "GUI Setup: Setting reset port (off=0): $reset_port"
    catch { ::add_clocks 0 $reset_port }
}

if {$spf_file ne "" && [file exists $spf_file]} {
    puts "GUI Setup: Running DRC..."
    catch { ::run_drc $spf_file }
}

