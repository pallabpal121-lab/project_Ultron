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
