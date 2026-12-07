# ==============================================================================
# Step 04: Detailed Signal and Power Routing (IC Compiler II)
# ==============================================================================

proc flow::run_route {continuing} {
    if {!$continuing} {
        flow::open_checkpoint cts
    }
    flow::apply_app_options GLOBAL_APP_OPTIONS
    flow::apply_app_options ROUTE_APP_OPTIONS
    flow::source_hook PRE_ROUTE_SCRIPT
    flow::configure_routing_layers
    catch { check_routability }

    # Detail routing convergence, DRC resolution, and antenna diode repair
    catch { set_app_options -name route.detail.drc_convergence_effort_level -value high }
    catch { set_app_options -name route.detail.max_number_iterations -value 40 }
    catch { set_app_options -name route.common.eco_route_fix_existing_drc -value true }
    catch { set_app_options -name route.detail.eco_route_use_soft_spacing_for_timing_optimization -value true }
    catch { set_app_options -name route.common.net_min_layer_mode -value allow_pin_connection }
    catch { set_app_options -name route.detail.insert_diodes_during_routing -value true }
    catch { set_app_options -name route.detail.diode_libcell_names -value {adiode} }

    puts "FLOW: Executing global and detailed routing (route_auto)..."
    route_auto

    puts "FLOW: Executing post-route timing and design rule optimization (route_opt)..."
    catch { route_opt }

    puts "FLOW: Inserting redundant multi-cut vias for yield/EM hardening..."
    catch { add_redundant_vias -effort high }

    puts "FLOW: Executing ECO detail routing to eliminate residual metal shorts and spacing violations..."
    catch { route_eco -max_detail_route_iterations 40 }
    catch { route_detail -incremental true -initial_drc_from_input true -max_number_iterations 40 }

    flow::source_hook POST_ROUTE_SCRIPT
    flow::save_checkpoint route
    flow::write_reports route
}
