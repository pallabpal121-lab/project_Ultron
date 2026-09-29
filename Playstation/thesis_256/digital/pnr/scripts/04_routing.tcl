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
    catch { check_routability }
    if {[catch { route_auto; route_opt }]} {
        puts "FLOW WARNING: route_auto/route_opt failed, executing auto routing..."
        catch { route_auto }
    }
    flow::source_hook POST_ROUTE_SCRIPT
    flow::save_checkpoint route
    flow::write_reports route
}
