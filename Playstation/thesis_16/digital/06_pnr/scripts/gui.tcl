# script/gui.tcl - GUI Startup script for ICC2
foreach required_var {FLOW_ROOT FLOW_CONFIG FLOW_RUN_DIR} {
    if {[info exists ::env($required_var)]} {
        set ::$required_var $::env($required_var)
    }
}

if {[info exists ::FLOW_ROOT] && [info exists ::FLOW_CONFIG]} {
    source [file join [file dirname [info script]] common.tcl]
    source $::FLOW_CONFIG

    set library [flow::design_lib]
    if {[file exists $library]} {
        puts "FLOW: Opening library $library"
        open_lib $library
        foreach stage {finish route cts place init} {
            set chkpoint [flow::checkpoint_name $stage]
            if {[catch { open_block $chkpoint }] == 0} {
                puts "FLOW: Opened design block $chkpoint in GUI"
                gui_start
                break
            }
        }
    } else {
        puts "FLOW WARNING: Design library $library does not exist. Run 'make all' first."
    }
}
