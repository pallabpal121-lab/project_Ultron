# ==============================================================================
# Step 03: Clock Tree Synthesis and Balancing (IC Compiler II)
# ==============================================================================

proc flow::run_cts {continuing} {
    if {!$continuing} {
        flow::open_checkpoint place
    }
    set _opt_cells [get_lib_cells -quiet {scl180_ss_ff/* scl180_ref/*}]
    if {[sizeof_collection $_opt_cells] > 0} {
        catch { set_lib_cell_purpose -include {optimization cts} $_opt_cells }
    }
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
