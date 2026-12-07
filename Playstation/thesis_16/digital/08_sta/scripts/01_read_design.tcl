# ==============================================================================
# Stage 01: Read Design, Corner Library & StarRC Coupled SPEF into PrimeTime
# ==============================================================================

puts "FLOW: ===== Stage 01: Read Design & Corner Libraries ====="

set scl_lib_dir [flow::require_value SCL_LIB_DIR]
set design_name [flow::require_value DESIGN_NAME]

set sta_mode "signoff"
if {[info exists ::env(STA_MODE)] && $::env(STA_MODE) ne ""} {
    set sta_mode $::env(STA_MODE)
}

set sta_corner "ss"
if {[info exists ::env(STA_CORNER)] && $::env(STA_CORNER) ne ""} {
    set sta_corner $::env(STA_CORNER)
}

if {$sta_corner eq "ff"} {
    set corner_db      [file join $scl_lib_dir "tsl18fs120_scl_ff.db"]
    set corner_lib     "tsl18fs120_scl_ff"
    set corner_opcond  "tsl18fs120_scl_ff"
    set corner_desc    "FF (1.98 V, -40 C)"
    set corner_spef    [file join $::FLOW_ROOT "07_extraction" "outputs" "${design_name}_ff_m40c.spef"]
} elseif {$sta_corner eq "ss"} {
    set corner_db      [file join $scl_lib_dir "tsl18fs120_scl_ss.db"]
    set corner_lib     "tsl18fs120_scl_ss"
    set corner_opcond  "tsl18fs120_scl_ss"
    set corner_desc    "SS (1.62 V, 125 C)"
    set corner_spef    [file join $::FLOW_ROOT "07_extraction" "outputs" "${design_name}.spef"]
} else {
    error "FLOW ERROR: Unsupported STA_CORNER '$sta_corner' (expected 'ss' or 'ff')."
}

flow::check_file_exists $corner_db "Corner liberty DB ($sta_corner)"

set ::ACTIVE_STA_CORNER $sta_corner
set ::ACTIVE_CORNER_LIB $corner_lib
set ::ACTIVE_CORNER_OPCOND $corner_opcond
set ::ACTIVE_CORNER_DESC $corner_desc

set signoff_netlists [flow::global_value SIGNOFF_NETLIST_FILES]
set synth_netlists   [flow::require_value NETLIST_FILES]

if {$sta_mode eq "signoff" && $signoff_netlists ne "" && [file exists [lindex $signoff_netlists 0]]} {
    set netlist_files $signoff_netlists
    puts "FLOW: STA Mode = Post-Layout Signoff | Corner = $corner_desc"
} else {
    set netlist_files $synth_netlists
    set sta_mode "prelayout"
    puts "FLOW: STA Mode = Pre-Layout (Synthesis Netlist) | Corner = $corner_desc"
}
set ::ACTIVE_STA_MODE $sta_mode

set_app_var target_library [list $corner_db]
set_app_var link_library   [list "*" $corner_db]

if {$sta_mode eq "signoff"} {
    set_app_var si_enable_analysis true
    puts "FLOW: PrimeTime-SI Crosstalk Analysis ENABLED (si_enable_analysis = true)"
} else {
    set_app_var si_enable_analysis false
}

foreach netlist $netlist_files {
    puts "FLOW: Reading Verilog netlist: $netlist"
    read_verilog $netlist
}

puts "FLOW: Linking design '$design_name' against $corner_lib..."
current_design $design_name
link_design

if {$sta_mode eq "signoff"} {
    if {![file exists $corner_spef]} {
        set corner_spef [flow::global_value SIGNOFF_SPEF_FILE]
    }
    if {$corner_spef ne "" && [file exists $corner_spef]} {
        puts "FLOW: Reading StarRC coupled parasitics (SPEF): $corner_spef"
        read_parasitics -format spef -keep_capacitive_coupling $corner_spef
    } else {
        error "FLOW ERROR: Signoff StarRC SPEF not found: '$corner_spef'"
    }
}

puts "FLOW: Completed Stage 01: Read Design ($sta_corner)"
