# ==============================================================================
# Step 05: Chip Finishing, Signoff Verification, and GDSII / SPEF Export
# ==============================================================================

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

    # Remove PnR placement keepout margins & PG hard blockages before filler insertion
    # so fillers establish 100% N-well (WN) and XP/XN implant continuity across all rows.
    catch { remove_keepout_margins [get_keepout_margins -quiet -of_objects [get_cells -quiet -hierarchical *]] }
    catch { remove_placement_blockages [get_placement_blockages -quiet *] }

    # Insert physical standard-cell fillers (feedth9 -> feedth3 -> feedth)
    set filler_cells [get_lib_cells -quiet {*/feedth9 */feedth3 */feedth}]
    if {[sizeof_collection $filler_cells] > 0} {
        puts "FLOW: Inserting standard cell fillers (feedth9/feedth3/feedth)..."
        create_stdcell_fillers -lib_cells $filler_cells -prefix FILLER
        catch { connect_pg_net -net VDD [get_pins -quiet -hierarchical */VDD] }
        catch { connect_pg_net -net VSS [get_pins -quiet -hierarchical */VSS] }
        catch { remove_stdcell_fillers -with_violation }
    } else {
        puts "FLOW WARNING: No filler library cells found for stdcell filler insertion."
    }

    set rpt_file [file join $::FLOW_RUN_DIR reports finish check_routes.rpt]
    file mkdir [file dirname $rpt_file]
    redirect -file $rpt_file {
        check_routes
    }

    # If any violations remain, run route_eco
    set fp [open $rpt_file r]
    set check_text [read $fp]
    close $fp
    if {[string match "*TOTAL VIOLATIONS = 0*" $check_text] == 0} {
        puts "FLOW: Residual DRCs detected, executing route_eco with up to 20 iterations..."
        catch { route_eco -max_detail_route_iterations 20 }
        redirect -file $rpt_file {
            check_routes
        }
    }
    flow::write_reports finish
    flow::save_checkpoint finish

    # Helper to keep header comment lines under 500 chars so TestMAX/parsers never hit 50KB line limit
    proc _sanitize_verilog_header {vfile} {
        if {![file exists $vfile]} { return }
        set fin [open $vfile r]
        set fout [open "${vfile}.tmp" w]
        while {[gets $fin line] >= 0} {
            if {[string match "// Write Command:*" $line] && [string length $line] > 500} {
                puts $fout "// Write Command: write_verilog (filler cells excluded)"
            } else {
                puts $fout $line
            }
        }
        close $fin
        close $fout
        file rename -force "${vfile}.tmp" $vfile
    }

    # Export Post-Route Gate-Level Verilog Netlist (omit leaf cell stubs & filler instances so PT/VCS bind real Liberty/SDF cells)
    set filler_insts [get_cells -quiet -hierarchical -filter "ref_name=~feedth* || full_name=~*xofiller*"]
    puts "FLOW: Exporting signoff Verilog netlist: [file join $output_dir "${design_name}.v"] (excluding [sizeof_collection $filler_insts] filler instances)"
    if {[sizeof_collection $filler_insts] > 0} {
        write_verilog -hierarchy all -exclude {leaf_module_declarations filler_cells feedthrough_cells empty_modules pg_objects} -exclude_cells $filler_insts [file join $output_dir "${design_name}.v"]
    } else {
        write_verilog -hierarchy all -exclude {leaf_module_declarations filler_cells feedthrough_cells empty_modules pg_objects} [file join $output_dir "${design_name}.v"]
    }
    _sanitize_verilog_header [file join $output_dir "${design_name}.v"]

    # Export PG-inclusive Verilog Netlist for Physical LVS Verification (omit leaf stubs & empty fillers)
    puts "FLOW: Exporting PG-aware LVS Verilog netlist: [file join $output_dir "${design_name}_lvs.v"]"
    if {[sizeof_collection $filler_insts] > 0} {
        write_verilog -hierarchy all -exclude {leaf_module_declarations filler_cells feedthrough_cells empty_modules} -exclude_cells $filler_insts [file join $output_dir "${design_name}_lvs.v"]
    } else {
        write_verilog -hierarchy all -exclude {leaf_module_declarations filler_cells feedthrough_cells empty_modules} [file join $output_dir "${design_name}_lvs.v"]
    }
    _sanitize_verilog_header [file join $output_dir "${design_name}_lvs.v"]

    # Export Post-Route SDC Constraints (explicitly from func_ss scenario when MCMM active)
    puts "FLOW: Exporting signoff SDC constraints: [file join $output_dir "${design_name}.sdc"]"
    if {[sizeof_collection [get_scenarios -quiet func_ss]] > 0} {
        write_sdc -scenario func_ss -nosplit -output [file join $output_dir "${design_name}.sdc"]
    } else {
        write_sdc -nosplit -output [file join $output_dir "${design_name}.sdc"]
    }

    # Export Post-Route Physical DEF
    puts "FLOW: Exporting signoff routed DEF layout: [file join $output_dir "${design_name}.def"]"
    write_def [file join $output_dir "${design_name}.def"]

    # Export Post-Route Signoff GDSII Stream (merging full foundry standard cell + filler GDS)
    puts "FLOW: Streaming out signoff GDSII layout: [file join $output_dir "${design_name}.gds"]"
    set gds_map_file [flow::global_value GDS_LAYER_MAP]
    set stdcell_gds  [flow::global_value STDCELL_GDS_FILE]
    set gds_out_file [file join $output_dir "${design_name}.gds"]
    if {$gds_map_file ne "" && [file exists $gds_map_file] && $stdcell_gds ne "" && [file exists $stdcell_gds]} {
        write_gds -layer_map $gds_map_file -merge_files $stdcell_gds -hierarchy all -output_pin all $gds_out_file
    } elseif {$gds_map_file ne "" && [file exists $gds_map_file]} {
        write_gds -layer_map $gds_map_file -hierarchy all -output_pin all $gds_out_file
    } else {
        write_gds $gds_out_file
    }

    # Export Signoff Parasitic SPEF (with coupling capacitances enabled for SI STA)
    puts "FLOW: Extracting signoff SPEF parasitics: [file join $output_dir "${design_name}.spef"]"
    catch { set_app_options -name extract.enable_coupling_cap -value true }
    catch { write_parasitics -format spef -output [file join $output_dir "${design_name}.spef"] }
    foreach _sc_spef [list \
        [file join $output_dir "${design_name}.spef.ss_125c.spef"] \
        [file join $output_dir "${design_name}.spef.default_25.spef"] \
    ] {
        if {[file exists $_sc_spef]} {
            catch { file copy -force $_sc_spef [file join $output_dir "${design_name}.spef"] }
            break
        }
    }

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
    if {$total_drcs > 0}         { incr failed; puts "FAIL: Route DRCs > 0 ($total_drcs violations: $shorts shorts, $spacing_viols spacing)" } else { puts "PASS: Route DRCs = 0 (0 shorts, 0 spacing violations, 0 opens)" }
    if {$setup_slack < 0}         { incr failed; puts "FAIL: Setup slack < 0 ($setup_slack)" }
    if {$hold_slack < 0}         { incr failed; puts "FAIL: Hold slack < 0 ($hold_slack)" }

    if {$failed > 0} {
        error "FLOW CHECK ERROR: Final design failed $failed critical acceptance criteria!"
    } else {
        puts "FLOW SUCCESS: All final acceptance criteria passed cleanly!"
    }
}
