# ==============================================================================
# Common Flow Utilities for TestMAX DFT / DFT Compiler
# ==============================================================================

namespace eval flow {}

proc flow::global_value {name {default_value ""}} {
    upvar #0 $name value
    if {[info exists value]} {
        return $value
    }
    return $default_value
}

proc flow::require_value {name} {
    set value [flow::global_value $name]
    if {$value eq ""} {
        error "Required configuration variable '$name' is empty or undefined."
    }
    return $value
}

proc flow::source_hook {variable_name} {
    set hook_file [flow::global_value $variable_name]
    if {$hook_file eq ""} {
        return
    }
    if {![file isfile $hook_file]} {
        error "Hook '$variable_name' specified but file not found: $hook_file"
    }
    puts "FLOW: Sourcing hook '$variable_name': $hook_file"
    uplevel #0 [list source $hook_file]
}

proc flow::write_dft_reports {stage_label} {
    set report_dir [file join [flow::require_value REPORT_DIR] $stage_label]
    file mkdir $report_dir

    puts "FLOW: Writing DFT and synthesis reports to $report_dir..."

    catch {
        redirect -file [file join $report_dir "dft_summary.rpt"] {
            report_dft -scan
        }
    }
    catch {
        redirect -file [file join $report_dir "scan_chains.rpt"] {
            report_scan_path -view existing_dft -chain all
        }
    }
    catch {
        redirect -file [file join $report_dir "scan_cells.rpt"] {
            report_scan_path -view existing_dft -cell all
        }
    }
    catch {
        redirect -file [file join $report_dir "dft_signals.rpt"] {
            report_dft_signal
        }
    }
    catch {
        redirect -file [file join $report_dir "qor.rpt"] {
            report_qor
        }
    }
    catch {
        redirect -file [file join $report_dir "timing.rpt"] {
            report_timing -delay_type max -max_paths 10
        }
    }
    catch {
        redirect -file [file join $report_dir "area.rpt"] {
            report_area -hierarchy
        }
    }
    catch {
        redirect -file [file join $report_dir "power.rpt"] {
            report_power
        }
    }
}
