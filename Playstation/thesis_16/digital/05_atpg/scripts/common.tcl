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
        error "Required configuration variable $name is empty or undefined"
    }
    return $value
}

proc flow::source_hook {variable_name} {
    set hook_file [flow::global_value $variable_name]
    if {$hook_file eq ""} {
        return
    }
    if {![file isfile $hook_file]} {
        error "$variable_name does not point to a file: $hook_file"
    }
    puts "FLOW: sourcing $variable_name: $hook_file"
    uplevel #0 [list source $hook_file]
}

proc flow::write_reports {label} {
    set report_dir [file join $::FLOW_RUN_DIR reports $label]
    file mkdir $report_dir
    catch {
        redirect -file [file join $report_dir rules.rpt] {
            ::report_rules -all
        }
    }
    catch {
        redirect -file [file join $report_dir faults.rpt] {
            ::report_faults -summary
        }
    }
    catch {
        redirect -file [file join $report_dir summaries.rpt] {
            ::report_summaries
        }
    }
}
