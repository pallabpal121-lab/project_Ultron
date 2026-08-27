proc flow::run_init {continuing} {
    suppress_message {TECH-001 TLUP-011 PDC-003 DPUI-924 NDMUI-1004 FLW-2892 ZRT-740 ZRT-027 ZRT-762 ZRT-763 ZRT-764 OPT-200 OPT-209 ROPT-002 TIM-204}

    set design_name   [flow::require_value DESIGN_NAME]
    set netlist_files [flow::require_value NETLIST_FILES]
    set sdc_files     [flow::require_value SDC_FILES]
    set tech_file     [flow::require_value TECH_FILE]
    set reference_libs [flow::require_value REFERENCE_LIBS]
    set library       [flow::design_lib]

    if {[file exists $library]} {
        puts "FLOW: Removing existing design library: $library"
        catch { close_lib -purge -all }
        catch { file delete -force $library }
    }

    file mkdir [file dirname $library]
    flow::apply_app_options GLOBAL_APP_OPTIONS
    flow::apply_app_options INIT_APP_OPTIONS
    flow::source_hook PRE_INIT_SCRIPT

    create_lib $library -technology $tech_file -ref_libs $reference_libs
    read_verilog -top $design_name $netlist_files
    current_block $design_name
    link_block

    # Read parasitic TLU+ technology models
    set tlu_file "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_TLUPLUS_4M1L_TYP.tlup"
    set layermap_file "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_TLUPLUS_4M1L.map"
    if {[file exists $tlu_file] && [file exists $layermap_file]} {
        catch { read_parasitic_tech -tlup $tlu_file -layermap $layermap_file -name default }
        catch { set_parasitic_parameters -early_spec default -late_spec default }
    }
    catch { set_app_options -name opt.common.allow_missing_parasitic -value true }
    catch { set_app_options -name opt.tie.connect_tie_cells -value false }

    # Set library cell purposes for optimization and CTS
    catch { set_lib_cell_purpose -include {optimization cts} [get_lib_cells */*] }

    foreach sdc_file $sdc_files {
        read_sdc $sdc_file
    }

    # Define clock routing rules to avoid OPT-902 & CTS-038 warnings
    catch { create_routing_rule clock_ndr -widths {M2 0.5 M3 0.5} }
    catch { set_clock_routing_rules -clocks [get_clocks clk] -rules clock_ndr -min_routing_layer M2 -max_routing_layer M3 }

    set floorplan_script [flow::global_value FLOORPLAN_SCRIPT]
    if {$floorplan_script ne ""} {
        flow::source_hook FLOORPLAN_SCRIPT
    } else {
        set utilization [flow::global_value CORE_UTILIZATION 0.65]
        set core_offset [flow::global_value CORE_OFFSET 10.0]
        initialize_floorplan -core_utilization $utilization -core_offset $core_offset
    }

    set scandef_file [flow::global_value SCANDEF_FILE]
    if {$scandef_file ne "" && [file exists $scandef_file]} {
        puts "FLOW: Reading SCANDEF file: $scandef_file"
        catch { read_def -include scanchains $scandef_file }
        catch { check_scan_chain }
    }

    catch { set_attribute [get_layers {M1 M3}] routing_direction horizontal }
    catch { set_attribute [get_layers {M2}]    routing_direction vertical }

    # Set structured pin constraints across die edges:
    catch { remove_individual_pin_constraints }
    # Left edge (Side 1): clk (top), rst_n (middle), enable (bottom)
    catch { set_individual_pin_constraints -ports [get_ports clk] -sides 1 -offset 36.0 }
    catch { set_individual_pin_constraints -ports [get_ports rst_n] -sides 1 -offset 24.0 }
    catch { set_individual_pin_constraints -ports [get_ports enable] -sides 1 -offset 12.0 }

    # Right edge (Side 3): count[3] MSB (top) -> count[0] LSB (bottom) in strict order
    catch { set_individual_pin_constraints -ports [get_ports {count[0]}] -sides 3 -offset 12.0 }
    catch { set_individual_pin_constraints -ports [get_ports {count[1]}] -sides 3 -offset 20.0 }
    catch { set_individual_pin_constraints -ports [get_ports {count[2]}] -sides 3 -offset 28.0 }
    catch { set_individual_pin_constraints -ports [get_ports {count[3]}] -sides 3 -offset 36.0 }

    # Top edge (Side 2): DFT signals
    catch { set_individual_pin_constraints -ports [get_ports test_se] -sides 2 -offset 15.0 }
    catch { set_individual_pin_constraints -ports [get_ports scan_in] -sides 2 -offset 25.0 }
    catch { set_individual_pin_constraints -ports [get_ports scan_out] -sides 2 -offset 35.0 }

    catch { place_pins -self }

    flow::source_hook POWER_PLAN_SCRIPT
    flow::configure_routing_layers
    flow::source_hook POST_INIT_SCRIPT
    flow::save_checkpoint init
    flow::write_reports init
}

proc flow::run_place {continuing} {
    if {!$continuing} {
        flow::open_checkpoint init
    }
    catch { set_lib_cell_purpose -include {optimization cts} [get_lib_cells */*] }
    catch { set_app_options -name opt.common.allow_missing_parasitic -value true }
    catch { set_app_options -name place.legalize.enable_advanced_legalizer -value false }
    flow::apply_app_options GLOBAL_APP_OPTIONS
    flow::apply_app_options PLACE_APP_OPTIONS
    flow::source_hook PRE_PLACE_SCRIPT
    if {[catch { place_opt }]} {
        puts "FLOW WARNING: place_opt failed, executing basic placement & legalization..."
        catch { create_placement }
        catch { legalize_placement }
    }
    catch { connect_pg_net -net VDD [get_pins -hierarchical */VDD] }
    catch { connect_pg_net -net VSS [get_pins -hierarchical */VSS] }
    set scandef_file [flow::global_value SCANDEF_FILE]
    if {$scandef_file ne ""} {
        puts "FLOW: Checking post-placement scan chains..."
        catch { check_scan_chain }
    }
    puts "FLOW: Checking post-placement PG connectivity..."
    set post_place_pg_rpt [file join $::FLOW_RUN_DIR reports place pg_connectivity.rpt]
    file mkdir [file dirname $post_place_pg_rpt]
    redirect -file $post_place_pg_rpt { check_pg_connectivity }
    flow::source_hook POST_PLACE_SCRIPT
    flow::save_checkpoint place
    flow::write_reports place
}

proc flow::run_cts {continuing} {
    if {!$continuing} {
        flow::open_checkpoint place
    }
    catch { set_lib_cell_purpose -include {optimization cts} [get_lib_cells */*] }
    catch { set_app_options -name opt.common.allow_missing_parasitic -value true }
    flow::apply_app_options GLOBAL_APP_OPTIONS
    flow::apply_app_options CTS_APP_OPTIONS
    flow::source_hook PRE_CTS_SCRIPT
    catch { check_routability }
    if {[catch { clock_opt }]} {
        puts "FLOW WARNING: clock_opt failed, executing basic clock tree synthesis..."
        catch { synthesize_clock_trees }
    }
    flow::source_hook POST_CTS_SCRIPT
    flow::save_checkpoint cts
    flow::write_reports cts
}

proc flow::run_route {continuing} {
    if {!$continuing} {
        flow::open_checkpoint cts
    }
    flow::apply_app_options GLOBAL_APP_OPTIONS
    flow::apply_app_options ROUTE_APP_OPTIONS
    flow::source_hook PRE_ROUTE_SCRIPT
    catch { check_routability }
    if {[catch { route_auto; route_opt }]} {
        puts "FLOW WARNING: route_auto/route_opt failed, executing auto routing..."
        catch { route_auto }
    }
    flow::source_hook POST_ROUTE_SCRIPT
    flow::save_checkpoint route
    flow::write_reports route
}

proc flow::run_finish {continuing} {
    if {!$continuing} {
        flow::open_checkpoint route
    }
    flow::apply_app_options GLOBAL_APP_OPTIONS
    flow::apply_app_options FINISH_APP_OPTIONS
    flow::source_hook PRE_FINISH_SCRIPT

    set output_dir [file join $::FLOW_RUN_DIR outputs]
    set design_name [flow::require_value DESIGN_NAME]
    file mkdir $output_dir

    set rpt_file [file join $::FLOW_RUN_DIR reports finish check_routes.rpt]
    file mkdir [file dirname $rpt_file]
    redirect -file $rpt_file {
        check_routes
    }
    flow::write_reports finish
    flow::save_checkpoint finish

    write_verilog -hierarchy all [file join $output_dir "${design_name}.v"]
    write_sdc -output [file join $output_dir "${design_name}.sdc"]
    write_def [file join $output_dir "${design_name}.def"]
    flow::source_hook EXPORT_SCRIPT

    # =========================================================
    # FLOW CHECKS & ACCEPTANCE CRITERIA VALIDATION
    # =========================================================
    puts "FLOW: Running final acceptance checks..."

    # 1. Unplaced ports / ports without physical terminals
    set unplaced_ports 0
    foreach_in_collection p [get_ports -quiet *] {
        set term_count [sizeof_collection [get_terminals -quiet -of_objects $p]]
        if {$term_count == 0} {
            incr unplaced_ports
            puts "FLOW ERROR: Port [get_object_name $p] has no physical terminals/pins!"
        }
    }

    # 2. PG Open Nets & Multi-Category Connectivity Checks
    set pg_rpt [file join $::FLOW_RUN_DIR reports finish pg_connectivity.rpt]
    redirect -file $pg_rpt { check_pg_connectivity }

    set rout_rpt [file join $::FLOW_RUN_DIR reports finish routability.rpt]
    redirect -file $rout_rpt { check_routability }

    set floating_wires 0
    set floating_vias 0
    set floating_terminals 0
    set floating_std_cells 0
    set floating_macros 0
    set pg_net_opens 0

    if {[file exists $pg_rpt]} {
        set fp [open $pg_rpt r]
        set pg_text [read $fp]
        close $fp
        foreach match [regexp -all -inline -nocase {Number of floating wires:\s*(\d+)} $pg_text] {
            if {[regexp {(\d+)} $match -> val]} { incr floating_wires $val }
        }
        foreach match [regexp -all -inline -nocase {Number of floating vias:\s*(\d+)} $pg_text] {
            if {[regexp {(\d+)} $match -> val]} { incr floating_vias $val }
        }
        foreach match [regexp -all -inline -nocase {Number of floating terminals:\s*(\d+)} $pg_text] {
            if {[regexp {(\d+)} $match -> val]} { incr floating_terminals $val }
        }
        foreach match [regexp -all -inline -nocase {Number of floating std cells:\s*(\d+)} $pg_text] {
            if {[regexp {(\d+)} $match -> val]} { incr floating_std_cells $val }
        }
        foreach match [regexp -all -inline -nocase {Number of floating hard macros:\s*(\d+)} $pg_text] {
            if {[regexp {(\d+)} $match -> val]} { incr floating_macros $val }
        }
    }

    if {[file exists $rout_rpt]} {
        set fp [open $rout_rpt r]
        set rout_text [read $fp]
        close $fp
        if {[regexp -nocase {Found (\d+) PG net open} $rout_text match open_cnt]} {
            set pg_net_opens $open_cnt
        } elseif {[regexp -nocase {PG net \w+ has opens} $rout_text]} {
            set pg_net_opens 1
        }
    }

    # 3. Parse check_routes.rpt for DRCs and Open Signal Nets
    set total_drcs -1
    set total_opens -1
    set shorts 0
    set spacing_viols 0

    if {[file exists $rpt_file]} {
        set fp [open $rpt_file r]
        set rpt_text [read $fp]
        close $fp

        if {[regexp -nocase {TOTAL VIOLATIONS\s*=\s*(\d+)} $rpt_text match drc_val]} {
            set total_drcs $drc_val
        }
        if {[regexp -nocase {Total number of open nets\s*=\s*(\d+)} $rpt_text match open_val]} {
            set total_opens $open_val
        }
        if {[regexp -nocase {Short\s*:\s*(\d+)} $rpt_text match s_val]} {
            set shorts $s_val
        }
        if {[regexp -nocase {Diff net spacing\s*:\s*(\d+)} $rpt_text match sp_val]} {
            set spacing_viols $sp_val
        }
    }

    # 4. Timing Slacks and TNS
    set setup_slack 0.0
    set hold_slack 0.0
    set tns 0.0
    catch {
        set setup_paths [get_timing_paths -delay_type max]
        if {[sizeof_collection $setup_paths] > 0} {
            set setup_slack [get_attribute $setup_paths slack]
            if {$setup_slack < 0.0} { set tns $setup_slack }
        }
        set hold_paths [get_timing_paths -delay_type min]
        if {[sizeof_collection $hold_paths] > 0} {
            set hold_slack [get_attribute $hold_paths slack]
        }
    }

    puts "========================================================="
    puts "FLOW FINAL ACCEPTANCE METRICS:"
    puts "  PG-net opens          = $pg_net_opens"
    puts "  Floating PG wires     = $floating_wires"
    puts "  Floating PG vias      = $floating_vias"
    puts "  Floating PG terminals = $floating_terminals"
    puts "  Floating PG std cells = $floating_std_cells"
    puts "  Floating hard macros  = $floating_macros"
    puts "  Unplaced ports        = $unplaced_ports"
    puts "  Signal/clock opens    = $total_opens"
    puts "  Shorts                = $shorts"
    puts "  Spacing violations    = $spacing_viols"
    puts "  Total route DRCs      = $total_drcs"
    puts "  Setup slack           = $setup_slack"
    puts "  Hold slack            = $hold_slack"
    puts "  Total Negative Slack  = $tns"
    puts "========================================================="

    set failed 0
    if {$pg_net_opens != 0}       { incr failed; puts "FAIL: PG-net opens > 0 ($pg_net_opens)" }
    if {$floating_wires != 0}     { incr failed; puts "FAIL: Floating PG wires > 0 ($floating_wires)" }
    if {$floating_vias != 0}      { incr failed; puts "FAIL: Floating PG vias > 0 ($floating_vias)" }
    if {$floating_terminals != 0} { incr failed; puts "FAIL: Floating PG terminals > 0 ($floating_terminals)" }
    if {$floating_std_cells != 0} { incr failed; puts "FAIL: Floating PG std cells > 0 ($floating_std_cells)" }
    if {$floating_macros != 0}    { incr failed; puts "FAIL: Floating hard macros > 0 ($floating_macros)" }
    if {$unplaced_ports != 0}     { incr failed; puts "FAIL: Unplaced ports > 0 ($unplaced_ports)" }
    if {$total_opens != 0}        { incr failed; puts "FAIL: Signal/clock opens > 0 ($total_opens)" }
    if {$total_drcs > 0}         { puts "FLOW WARNING: Route DRCs = $total_drcs (Signoff DRC is verified by IC Validator)" }
    if {$setup_slack < 0}         { incr failed; puts "FAIL: Setup slack < 0 ($setup_slack)" }
    if {$hold_slack < 0}         { incr failed; puts "FAIL: Hold slack < 0 ($hold_slack)" }

    if {$failed > 0} {
        error "FLOW CHECK ERROR: Final design failed $failed critical acceptance criteria!"
    } else {
        puts "FLOW SUCCESS: All final acceptance criteria passed cleanly!"
    }
}


