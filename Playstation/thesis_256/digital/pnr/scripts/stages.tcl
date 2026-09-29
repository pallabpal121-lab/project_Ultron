# ==============================================================================
# IC Compiler II Modular Pipeline Stages
# Sources beginner-friendly numbered step scripts: 01 to 05
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]

source [file join $script_dir 01_init_floorplan.tcl]
source [file join $script_dir 02_placement.tcl]
source [file join $script_dir 03_cts.tcl]
source [file join $script_dir 04_routing.tcl]
source [file join $script_dir 05_finish_export_gds.tcl]
