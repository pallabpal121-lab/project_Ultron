# ==============================================================================
# Design Compiler Main Flow Driver Script
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]
source [file join $script_dir common.tcl]

set config_file [flow::require_env FLOW_CONFIG]
source $config_file

set stage [flow::require_env FLOW_STAGE]

set work_dir    [flow::require_value WORK_DIR]
set design_name [flow::require_value DESIGN_NAME]
set_svf [file join $work_dir "${design_name}_syn.svf"]

puts "FLOW: Running Design Compiler pipeline stage: $stage"

if {$stage eq "all" || $stage eq "import"} {
    source [file join $script_dir 01_import.tcl]
}
if {$stage eq "all" || $stage eq "elaborate"} {
    source [file join $script_dir 02_elaborate.tcl]
}
if {$stage eq "all" || $stage eq "compile"} {
    source [file join $script_dir 03_compile.tcl]
}
if {$stage eq "all" || $stage eq "finish"} {
    source [file join $script_dir 04_finish.tcl]
}

puts "FLOW: Design Compiler Stage '$stage' finished successfully."
exit 0
