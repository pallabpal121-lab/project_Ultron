# ==============================================================================
# ICC2 Main Flow Driver Script
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]

foreach required_environment_variable {FLOW_ROOT FLOW_CONFIG FLOW_RUN_DIR FLOW_STAGE} {
    if {![info exists ::env($required_environment_variable)] ||
        $::env($required_environment_variable) eq ""} {
        puts stderr "ERROR: environment variable $required_environment_variable is required"
        exit 2
    }
}

set ::FLOW_ROOT    $::env(FLOW_ROOT)
set ::FLOW_CONFIG  $::env(FLOW_CONFIG)
set ::FLOW_RUN_DIR $::env(FLOW_RUN_DIR)
set requested_stage $::env(FLOW_STAGE)

source [file join $script_dir common.tcl]
source $::FLOW_CONFIG
source [file join $script_dir stages.tcl]

catch { set_svf -off }

set valid_stages {init place cts route finish all}
if {[lsearch -exact $valid_stages $requested_stage] < 0} {
    puts stderr "ERROR: FLOW_STAGE must be one of: $valid_stages"
    exit 2
}

file mkdir [file join $::FLOW_RUN_DIR logs]
file mkdir [file join $::FLOW_RUN_DIR reports finish]
file mkdir [file join $::FLOW_RUN_DIR outputs]
file mkdir [file join $::FLOW_RUN_DIR work]

if {$requested_stage eq "all"} {
    set stages {init place cts route finish}
} else {
    set stages [list $requested_stage]
}

set continuing 0
if {[catch {
    foreach stage $stages {
        puts "FLOW: ===== starting $stage ====="
        set command_name "flow::run_${stage}"
        $command_name $continuing
        puts "FLOW: ===== completed $stage ====="
        set continuing 1
    }
} result]} {
    puts stderr "FLOW ERROR: $result"
    if {[info exists ::errorInfo]} {
        puts stderr $::errorInfo
    }
    exit 1
}

exit 0
