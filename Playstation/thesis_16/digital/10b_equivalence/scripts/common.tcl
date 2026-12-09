# ==============================================================================
# Common helper utilities for Formality Logical Equivalence Checking (LEC)
# ==============================================================================

namespace eval flow {
    proc require_env {var_name} {
        if {![info exists ::env($var_name)] || [string trim $::env($var_name)] eq ""} {
            error "FLOW ERROR: Required environment variable '$var_name' is not set."
        }
        return $::env($var_name)
    }

    proc global_value {var_name {default_val ""}} {
        if {[info exists ::$var_name]} {
            return [set ::$var_name]
        }
        return $default_val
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

    # Resolve implementation netlist list, SVF guidance, and DFT flag for LEC_MODE
    proc resolve_lec_inputs {lec_mode flow_root design_name} {
        if {$lec_mode eq "rtl_vs_synth"} {
            return [list \
                $::SYNTH_NETLIST_FILES \
                [file join $flow_root "03_synthesis" "work" "${design_name}_syn.svf"] \
                0 \
            ]
        } elseif {$lec_mode eq "rtl_vs_dft"} {
            return [list \
                [list $::SCAN_NETLIST_FILE] \
                [file join $flow_root "04_dft" "work" "${design_name}_dft.svf"] \
                1 \
            ]
        } elseif {$lec_mode eq "rtl_vs_pnr"} {
            return [list \
                $::SIGNOFF_NETLIST_FILES \
                [file join $flow_root "04_dft" "work" "${design_name}_dft.svf"] \
                1 \
            ]
        } else {
            error "FLOW ERROR: Unsupported LEC_MODE '$lec_mode' (expected rtl_vs_synth, rtl_vs_dft, or rtl_vs_pnr)."
        }
    }

    # Load SVF, technology DBs, RTL reference, implementation netlist, and DFT constants
    proc setup_lec_session {lec_mode flow_root design_name} {
        lassign [resolve_lec_inputs $lec_mode $flow_root $design_name] impl_files svf_file is_dft

        foreach rtl_f $::RTL_FILES {
            check_file_exists $rtl_f "Reference RTL"
        }
        foreach impl_f $impl_files {
            check_file_exists $impl_f "Implementation Netlist ($lec_mode)"
        }
        foreach lib_f $::TARGET_LIBRARY_FILES {
            check_file_exists $lib_f "Technology Library (.db)"
        }

        if {[file exists $svf_file]} {
            puts "FLOW: Loading SVF guidance: $svf_file"
            set_svf $svf_file
        } else {
            puts "FLOW: Warning - SVF guidance not found ($svf_file); proceeding without SVF."
        }

        foreach lib_f $::TARGET_LIBRARY_FILES {
            read_db -technology_library $lib_f
        }

        read_verilog -r $::RTL_FILES
        set_top r:/WORK/${design_name}

        read_verilog -i $impl_files
        set_top i:/WORK/${design_name}

        if {$is_dft} {
            set scan_en   [global_value SCAN_ENABLE_PORT ""]
            set test_mode [global_value TEST_MODE_PORT ""]
            set scan_outs [global_value SCAN_OUT_PORTS [list]]

            if {$scan_en ne ""} {
                puts "FLOW: Constraining ScanEnable port '$scan_en' = 0 on implementation"
                set_constant -type port i:/WORK/${design_name}/${scan_en} 0
            }
            if {$test_mode ne ""} {
                puts "FLOW: Constraining TestMode port '$test_mode' = 0 on implementation"
                set_constant -type port i:/WORK/${design_name}/${test_mode} 0
            }
            foreach sout $scan_outs {
                puts "FLOW: Excluding DFT-only ScanOut port '$sout' from functional verify"
                set_dont_verify_points -type port i:/WORK/${design_name}/${sout}
            }
        }
    }
}
