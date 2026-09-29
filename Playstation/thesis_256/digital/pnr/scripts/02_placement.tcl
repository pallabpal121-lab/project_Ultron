# ==============================================================================
# Step 02: Standard Cell Placement and Optimization (IC Compiler II)
# ==============================================================================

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
