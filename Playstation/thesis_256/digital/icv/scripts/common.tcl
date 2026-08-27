# ==============================================================================
# Common helper utilities for ICValidator Physical Verification flow
# ==============================================================================

namespace eval flow {
    proc require_env {var_name} {
        if {![info exists ::env($var_name)] || [string trim $::env($var_name)] eq ""} {
            error "FLOW ERROR: Required environment variable '$var_name' is not set."
        }
        return $::env($var_name)
    }

    proc global_value {var_name} {
        if {[info exists ::$var_name]} {
            return [set ::$var_name]
        }
        return ""
    }

    proc require_value {var_name} {
        set val [global_value $var_name]
        if {$val eq ""} {
            error "FLOW ERROR: Required Tcl configuration variable '$var_name' is not set."
        }
        return $val
    }

    proc check_file_exists {file_path description} {
        if {![file exists $file_path]} {
            error "FLOW ERROR: $description path does not exist: '$file_path'"
        }
    }
}
