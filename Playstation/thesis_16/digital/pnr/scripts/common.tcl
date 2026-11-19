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

proc flow::design_lib {} {
    set design_name [flow::require_value DESIGN_NAME]
    return [file join $::FLOW_RUN_DIR work "${design_name}.nlib"]
}

proc flow::checkpoint_name {label} {
    set design_name [flow::require_value DESIGN_NAME]
    return "${design_name}/${label}"
}

proc flow::apply_app_options {variable_name} {
    set option_pairs [flow::global_value $variable_name [list]]
    foreach option_pair $option_pairs {
        if {[llength $option_pair] != 2} {
            error "$variable_name entry must be an {option_name value} pair: $option_pair"
        }
        set option_name  [lindex $option_pair 0]
        set option_value [lindex $option_pair 1]
        puts "FLOW: set_app_options $option_name = $option_value"
        set_app_options -name $option_name -value $option_value
    }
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

proc flow::open_checkpoint {label} {
    set library [flow::design_lib]
    if {![file exists $library]} {
        error "Design library does not exist: $library. Run the preceding stage first."
    }
    puts "FLOW: opening [flow::checkpoint_name $label]"
    open_lib $library
    open_block [flow::checkpoint_name $label]
}

proc flow::save_checkpoint {label} {
    puts "FLOW: saving [flow::checkpoint_name $label]"
    save_block -as [flow::checkpoint_name $label]
}

proc flow::configure_routing_layers {} {
    set minimum [flow::global_value MIN_ROUTING_LAYER]
    set maximum [flow::global_value MAX_ROUTING_LAYER]
    if {$minimum ne ""} {
        set_ignored_layers -min_routing_layer $minimum
    }
    if {$maximum ne ""} {
        set_ignored_layers -max_routing_layer $maximum
    }
}

proc flow::write_reports {label} {
    set report_dir [file join $::FLOW_RUN_DIR reports $label]
    file mkdir $report_dir
    redirect -file [file join $report_dir qor.rpt] {
        report_qor
    }
    redirect -file [file join $report_dir timing.rpt] {
        report_timing -max_paths 50
    }
    redirect -file [file join $report_dir area.rpt] {
        report_utilization
    }
    redirect -file [file join $report_dir power.rpt] {
        report_power
    }
}
