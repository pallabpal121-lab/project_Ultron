# ==============================================================================
# Procedural Stage Wrappers for TestMAX ATPG Flow
# ==============================================================================

proc flow::run_build {continuing} {
    set design_name   [flow::require_value DESIGN_NAME]
    set netlist_files [flow::global_value SCAN_NETLIST_FILE [file join $::FLOW_RUN_DIR "outputs" "${design_name}_scan.v"]]
    if {![file exists [lindex $netlist_files 0]]} {
        set netlist_files [list [file join $::FLOW_ROOT "04_dft" "outputs" "${design_name}_scan.v"]]
    }
    if {![file exists [lindex $netlist_files 0]]} {
        set netlist_files [flow::require_value NETLIST_FILES]
    }
    set library_files [flow::require_value LIBRARY_FILES]

    flow::source_hook PRE_BUILD_SCRIPT

    foreach lib_file $library_files {
        puts "FLOW: Loading library file: $lib_file"
        catch { ::read_netlist -library $lib_file }
    }

    foreach netlist_file $netlist_files {
        puts "FLOW: Loading netlist file: $netlist_file"
        ::read_netlist $netlist_file
    }

    puts "FLOW: Building ATPG logic model for $design_name..."
    ::run_build_model $design_name

    flow::source_hook POST_BUILD_SCRIPT
    flow::write_reports build
}

proc flow::run_drc {continuing} {
    set spf_file    [flow::global_value SPF_FILE]
    set clock_ports [flow::global_value CLOCK_PORTS]
    set reset_ports [flow::global_value RESET_PORTS]

    flow::source_hook PRE_DRC_SCRIPT

    foreach clock_port $clock_ports {
        puts "FLOW: Setting clock port: $clock_port"
        catch { ::add_clocks 0 $clock_port }
    }
    foreach reset_port $reset_ports {
        puts "FLOW: Setting reset port (off=0): $reset_port"
        catch { ::add_clocks 0 $reset_port }
    }

    if {$spf_file ne "" && [file exists $spf_file]} {
        puts "FLOW: Executing DRC with SPF file: $spf_file"
        ::run_drc $spf_file
    } else {
        puts "FLOW: Executing DRC..."
        ::run_drc
    }

    flow::source_hook POST_DRC_SCRIPT
    flow::write_reports drc
}

proc flow::run_atpg {continuing} {
    set fault_model [flow::global_value FAULT_MODEL "stuck"]
    flow::source_hook PRE_ATPG_SCRIPT

    puts "FLOW: Setting fault model to $fault_model..."
    ::set_faults -model $fault_model
    puts "FLOW: Adding faults..."
    ::add_faults -all

    puts "FLOW: Running ATPG pattern generation..."
    ::run_atpg -auto

    flow::source_hook POST_ATPG_SCRIPT
    flow::write_reports atpg
}

proc flow::run_finish {continuing} {
    flow::source_hook PRE_FINISH_SCRIPT

    set output_dir [file join $::FLOW_RUN_DIR outputs]
    set report_dir [file join $::FLOW_RUN_DIR reports finish]
    set design_name [flow::require_value DESIGN_NAME]

    file mkdir $output_dir
    file mkdir $report_dir

    puts "FLOW: Exporting ATPG deliverables to $output_dir..."
    set stil_out [file join $output_dir "${design_name}_patterns.stil"]
    catch { ::write_faults [file join $output_dir "${design_name}.faults"] -all -replace }
    catch { ::write_patterns $stil_out -format stil -replace }

    flow::write_reports finish
    flow::source_hook EXPORT_SCRIPT
}
