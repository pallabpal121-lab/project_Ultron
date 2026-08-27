# ==============================================================================
# Fast, License-Free Static Preflight Validation for TestMAX DFT
# ==============================================================================

if {$argc != 1} {
    puts stderr "Usage: tclsh preflight.tcl /path/to/design_setup.tcl"
    exit 2
}

set config_file [lindex $argv 0]
if {![file isfile $config_file]} {
    puts stderr "ERROR: Configuration file not found: $config_file"
    exit 2
}

if {[catch {source $config_file} message]} {
    puts stderr "ERROR: Cannot load $config_file: $message"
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

# Required configuration variables
foreach variable_name {DESIGN_NAME TARGET_LIBRARY_FILES LINK_LIBRARY_FILES RTL_FILES SDC_FILE} {
    if {![configured_value $variable_name]} {
        lappend problems "$variable_name is not configured"
    }
}

# Scalar file existence checks
foreach scalar_file_variable {SDC_FILE} {
    if {[configured_value $scalar_file_variable]} {
        upvar #0 $scalar_file_variable scalar_path
        if {![file exists $scalar_path]} {
            lappend problems "$scalar_file_variable does not exist: $scalar_path"
        }
    }
}

# List file existence checks
foreach file_list_variable {TARGET_LIBRARY_FILES RTL_FILES} {
    if {[configured_value $file_list_variable]} {
        upvar #0 $file_list_variable file_list
        foreach path $file_list {
            if {![file exists $path]} {
                lappend problems "$file_list_variable entry does not exist: $path"
            }
        }
    }
}

# Check link libraries (excluding "*")
if {[configured_value LINK_LIBRARY_FILES]} {
    foreach lib_entry $LINK_LIBRARY_FILES {
        if {$lib_entry ne "*" && ![file exists $lib_entry]} {
            lappend problems "LINK_LIBRARY_FILES entry does not exist: $lib_entry"
        }
    }
}

# Optional hook file checks
foreach hook_variable {
    PRE_IMPORT_SCRIPT POST_IMPORT_SCRIPT PRE_ELABORATE_SCRIPT POST_ELABORATE_SCRIPT
    PRE_DFT_SETUP_SCRIPT POST_DFT_SETUP_SCRIPT PRE_INSERT_DFT_SCRIPT POST_INSERT_DFT_SCRIPT
    PRE_FINISH_SCRIPT EXPORT_SCRIPT
} {
    upvar #0 $hook_variable hook_path
    if {[info exists hook_path] && $hook_path ne "" && ![file isfile $hook_path]} {
        lappend problems "$hook_variable does not exist: $hook_path"
    }
}

if {[llength $problems] > 0} {
    puts stderr "Preflight check FAILED:"
    foreach problem $problems {
        puts stderr "  - $problem"
    }
    exit 2
}

puts "Preflight validation PASSED for TestMAX DFT design: $DESIGN_NAME"
exit 0
