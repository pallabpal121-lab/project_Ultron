# ==============================================================================
# Main Flow Driver for TestMAX ATPG Execution
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]

if {![info exists ::env(FLOW_ROOT)] || $::env(FLOW_ROOT) eq ""} {
    set FLOW_ROOT [file normalize [file join $script_dir "../.."]]
} else {
    set FLOW_ROOT $::env(FLOW_ROOT)
}

set FLOW_CONFIG  $::env(FLOW_CONFIG)
set FLOW_RUN_DIR $::env(FLOW_RUN_DIR)

if {[info exists ::env(FLOW_STAGE)]} {
    set FLOW_STAGE $::env(FLOW_STAGE)
} else {
    set FLOW_STAGE "all"
}

source [file join $script_dir common.tcl]
source [file join $script_dir stages.tcl]
source $FLOW_CONFIG

set all_stages {build drc atpg finish}

if {$FLOW_STAGE eq "all"} {
    set stages $all_stages
} else {
    set target_idx [lsearch -exact $all_stages $FLOW_STAGE]
    if {$target_idx >= 0} {
        set stages [lrange $all_stages 0 $target_idx]
    } else {
        error "Unknown stage: $FLOW_STAGE. Allowed stages: all build drc atpg finish"
    }
}

puts "FLOW: Running TestMAX ATPG pipeline stages: $stages"

if {[catch {
    foreach stage $stages {
        puts "FLOW: ===== starting $stage ====="
        set command_name "flow::run_${stage}"
        $command_name 1
        puts "FLOW: ===== completed $stage ====="
    }
    puts "FLOW: TestMAX ATPG pipeline completed successfully."
} result]} {
    puts stderr "FLOW ERROR: $result"
    if {[info exists ::errorInfo]} {
        puts stderr $::errorInfo
    }
    catch { quit -force }
    exit 1
}

catch { quit -force }
exit 0
