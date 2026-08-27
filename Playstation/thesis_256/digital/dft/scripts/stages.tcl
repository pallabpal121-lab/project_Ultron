# ==============================================================================
# Procedural Stage Wrappers for TestMAX DFT Flow
# ==============================================================================

set DFT_SCRIPT_DIR [file normalize [file dirname [info script]]]

proc flow::run_import {continuing} {
    variable DFT_SCRIPT_DIR
    source [file join [file dirname [info script]] 01_import.tcl]
}

proc flow::run_elaborate {continuing} {
    source [file join [file dirname [info script]] 02_elaborate.tcl]
}

proc flow::run_dft_setup {continuing} {
    source [file join [file dirname [info script]] 03_dft_setup.tcl]
}

proc flow::run_insert_dft {continuing} {
    source [file join [file dirname [info script]] 04_insert_dft.tcl]
}

proc flow::run_finish {continuing} {
    source [file join [file dirname [info script]] 05_finish.tcl]
}
