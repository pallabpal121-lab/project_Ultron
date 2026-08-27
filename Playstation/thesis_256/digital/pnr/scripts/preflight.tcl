if {$argc != 1} {
    puts stderr "Usage: tclsh preflight.tcl /path/to/design_setup.tcl"
    exit 2
}

set config_file [lindex $argv 0]
if {![file isfile $config_file]} {
    puts stderr "ERROR: configuration file not found: $config_file"
    exit 2
}

if {[catch {source $config_file} message]} {
    puts stderr "ERROR: cannot load $config_file: $message"
    exit 2
}

set problems [list]

proc configured_value {name} {
    upvar #0 $name value
    if {![info exists value] || $value eq ""} {
        return 0
    }
    if {[string match "*REPLACE_ME*" $value] || [string match "*/path/to/*" $value]} {
        return 0
    }
    return 1
}

foreach variable_name {DESIGN_NAME TECH_FILE NETLIST_FILES SDC_FILES REFERENCE_LIBS} {
    if {![configured_value $variable_name]} {
        lappend problems "$variable_name is not configured"
    }
}

foreach scalar_file_variable {TECH_FILE} {
    if {[configured_value $scalar_file_variable]} {
        upvar #0 $scalar_file_variable scalar_path
        if {![file exists $scalar_path]} {
            lappend problems "$scalar_file_variable does not exist: $scalar_path"
        }
    }
}

if {[info exists SCANDEF_FILE] && $SCANDEF_FILE ne ""} {
    if {![file exists $SCANDEF_FILE]} {
        lappend problems "SCANDEF_FILE does not exist: $SCANDEF_FILE"
    }
}

foreach file_list_variable {NETLIST_FILES SDC_FILES REFERENCE_LIBS} {
    if {[configured_value $file_list_variable]} {
        upvar #0 $file_list_variable file_list
        foreach path $file_list {
            if {![file exists $path]} {
                lappend problems "$file_list_variable entry does not exist: $path"
            }
        }
    }
}

foreach hook_variable {
    PRE_INIT_SCRIPT FLOORPLAN_SCRIPT POWER_PLAN_SCRIPT POST_INIT_SCRIPT
    PRE_PLACE_SCRIPT POST_PLACE_SCRIPT PRE_CTS_SCRIPT POST_CTS_SCRIPT
    PRE_ROUTE_SCRIPT POST_ROUTE_SCRIPT PRE_FINISH_SCRIPT EXPORT_SCRIPT
} {
    upvar #0 $hook_variable hook_path
    if {[info exists hook_path] && $hook_path ne "" && ![file isfile $hook_path]} {
        lappend problems "$hook_variable does not exist: $hook_path"
    }
}

if {[llength $problems] > 0} {
    puts stderr "Preflight failed:"
    foreach problem $problems {
        puts stderr "  - $problem"
    }
    exit 2
}

puts "Preflight passed for design: $DESIGN_NAME"
exit 0
