# ==============================================================================
# Synopsys Formality GUI Session Launcher
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]
source [file join $script_dir "common.tcl"]

set flow_root   [flow::require_env "FLOW_ROOT"]
set flow_config [flow::require_env "FLOW_CONFIG"]
set lec_mode    "rtl_vs_pnr"
if {[info exists ::env(LEC_MODE)] && [string trim $::env(LEC_MODE)] ne ""} {
    set lec_mode $::env(LEC_MODE)
}

source $flow_config

set design_name [flow::require_value DESIGN_NAME]
flow::setup_lec_session $lec_mode $flow_root $design_name

match
verify
