# ==============================================================================
# Step 01: PnR Initialization and Floorplanning (IC Compiler II)
# ==============================================================================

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
    set tlu_file     [flow::global_value TLUPLUS_FILE]
    set layermap_file [flow::global_value TLUPLUS_MAP_FILE]
    if {$tlu_file ne "" && $layermap_file ne "" && [file exists $tlu_file] && [file exists $layermap_file]} {
        catch { read_parasitic_tech -tlup $tlu_file -layermap $layermap_file -name default }
        catch { set_parasitic_parameters -early_spec default -late_spec default }
    }
    catch { set_app_options -name opt.common.allow_missing_parasitic -value true }
    catch { connect_pg_net -automatic }

    # Set library cell purposes for optimization and CTS (exclude physical fillers)
    set _opt_cells [get_lib_cells -quiet {scl180_ss_ff/* scl180_ref/*}]
    if {[sizeof_collection $_opt_cells] > 0} {
        catch { set_lib_cell_purpose -include {optimization cts} $_opt_cells }
    }

    # Configure SCL180 foundry antenna rules (from scl18fs120_tech.lef)
    set _clib [current_lib]
    catch {
        define_antenna_rule $_clib -mode 4 -diode_mode 4 -metal_ratio 400 -cut_ratio 20
        foreach _m {M1 M2 M3} {
            define_antenna_layer_rule $_clib -mode 4 -layer $_m -ratio 400 -diode_ratio {0.203 0 400 2200}
        }
        define_antenna_layer_rule $_clib -mode 4 -layer TOP_M -ratio 400 -diode_ratio {0.203 0 8000 30000}
        foreach _v {V2 V3 TOP_V} {
            define_antenna_layer_rule $_clib -mode 4 -layer $_v -ratio 20 -diode_ratio {0.203 0 83.33 75}
        }
    }

    # Define redundant double-cut via mappings for DFM yield hardening
    catch {
        add_via_mapping -from {VIA12A 1x1} -to {VIA12A 1x2} -weight 2
        add_via_mapping -from {VIA12A 1x1} -to {VIA12A 2x1} -weight 2
        add_via_mapping -from {VIA12B 1x1} -to {VIA12B 1x2} -weight 1
        add_via_mapping -from {VIA12B 1x1} -to {VIA12B 2x1} -weight 1
        add_via_mapping -from {VIA23  1x1} -to {VIA23  1x2} -weight 2
        add_via_mapping -from {VIA23  1x1} -to {VIA23  2x1} -weight 2
        add_via_mapping -from {VIA34  1x1} -to {VIA34  1x2} -weight 2
        add_via_mapping -from {VIA34  1x1} -to {VIA34  2x1} -weight 2
    }

    # Configure Dual-Corner MCMM Scenarios (SS 1.62V/125C Setup+DRC, FF 1.98V/-40C Hold)
    if {[sizeof_collection [get_lib_cells -quiet scl180_ss_ff/*]] > 0} {
        puts "FLOW: Configuring MCMM scenarios: func_ss (1.62V/125C) & func_ff (1.98V/-40C)..."
        catch { remove_scenarios -all }
        catch { remove_corners -all }
        catch { remove_modes -all }

        create_mode func_ss_m
        create_mode func_ff_m
        create_corner ss_125c
        create_corner ff_m40c

        set_process_number 1.20 -corners ss_125c
        set_temperature    125  -corners ss_125c
        set_voltage        1.62 -corners ss_125c
        if {$tlu_file ne "" && $layermap_file ne "" && [file exists $tlu_file] && [file exists $layermap_file]} {
            catch { set_parasitic_parameters -early_spec default -late_spec default -corners ss_125c }
        }

        set_process_number 0.80 -corners ff_m40c
        set_temperature    -40  -corners ff_m40c
        set_voltage        1.98 -corners ff_m40c
        if {$tlu_file ne "" && $layermap_file ne "" && [file exists $tlu_file] && [file exists $layermap_file]} {
            catch { set_parasitic_parameters -early_spec default -late_spec default -corners ff_m40c }
        }

        create_scenario -mode func_ss_m -corner ss_125c -name func_ss
        create_scenario -mode func_ff_m -corner ff_m40c -name func_ff

        current_scenario func_ss
        foreach sdc_file $sdc_files { read_sdc $sdc_file }
        set_scenario_status func_ss -active true -setup true -hold false -max_transition true -max_capacitance true -min_capacitance false -leakage_power true -dynamic_power true
        set_timing_derate -early 0.88 -corners ss_125c
        set_timing_derate -late  1.12 -corners ss_125c

        current_scenario func_ff
        foreach sdc_file $sdc_files { read_sdc $sdc_file }
        set_scenario_status func_ff -active true -setup false -hold true -max_transition true -max_capacitance true -min_capacitance false -leakage_power false -dynamic_power false
        set_timing_derate -early 0.88 -corners ff_m40c
        set_timing_derate -late  1.12 -corners ff_m40c

        current_scenario func_ss
        catch { create_routing_rule clock_ndr -widths {M2 0.5 M3 0.5} }
        foreach sc {func_ss func_ff} {
            current_scenario $sc
            catch { set_clock_routing_rules -clocks [get_clocks clk] -rules clock_ndr -min_routing_layer M2 -max_routing_layer M3 }
        }
        current_scenario func_ss
    } else {
        foreach sdc_file $sdc_files {
            read_sdc $sdc_file
        }
        catch { create_routing_rule clock_ndr -widths {M2 0.5 M3 0.5} }
        catch { set_clock_routing_rules -clocks [get_clocks clk] -rules clock_ndr -min_routing_layer M2 -max_routing_layer M3 }
    }

    set floorplan_script [flow::global_value FLOORPLAN_SCRIPT]
    if {$floorplan_script ne ""} {
        flow::source_hook FLOORPLAN_SCRIPT
    } else {
        set utilization [flow::global_value CORE_UTILIZATION 0.65]
        set core_offset [flow::global_value CORE_OFFSET 10.0]
        initialize_floorplan -core_utilization $utilization -core_offset $core_offset
    }

    set scandef_file [flow::global_value SCANDEF_FILE]
    if {$scandef_file ne "" && [file exists $scandef_file] && [string match "*_scan.v*" $netlist_files]} {
        puts "FLOW: Reading SCANDEF file: $scandef_file"
        catch { read_def -include scanchains $scandef_file }
        catch { check_scan_chain }
    }

    catch { set_attribute [get_layers {M1 M3}] routing_direction horizontal }
    catch { set_attribute [get_layers {M2 TOP_M}] routing_direction vertical }

    # Place I/O pins along core boundaries
    catch { place_pins -self }

    flow::source_hook POWER_PLAN_SCRIPT

    # Create hard placement blockages under vertical M2 straps to prevent cell pins from shorting with PG vias
    set core_bbox [get_attribute [get_core_area] bbox]
    set c_llx [lindex [lindex $core_bbox 0] 0]
    set c_lly [lindex [lindex $core_bbox 0] 1]
    set c_urx [lindex [lindex $core_bbox 1] 0]
    set c_ury [lindex [lindex $core_bbox 1] 1]
    set m2_straps [get_shapes -quiet -of_objects [get_nets {VDD VSS}] -filter "layer_name == M2 && shape_type == path"]
    foreach_in_collection s $m2_straps {
        set bbox [get_attribute $s bbox]
        set s_llx [lindex [lindex $bbox 0] 0]
        set s_urx [lindex [lindex $bbox 1] 0]
        if {$s_llx > [expr {$c_llx + 2.0}] && $s_urx < [expr {$c_urx - 2.0}]} {
            set blk_llx [expr {$s_llx - 1.2}]
            set blk_urx [expr {$s_urx + 1.2}]
            catch { create_placement_blockage -type hard -boundary [list [list $blk_llx $c_lly] [list $blk_urx $c_ury]] }
        }
    }

    flow::configure_routing_layers
    flow::source_hook POST_INIT_SCRIPT
    flow::save_checkpoint init
    flow::write_reports init
}
