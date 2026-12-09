# ==============================================================================
# Main Flow Driver for Physical Verification (Synopsys IC Validator DRC + LVS)
# Executes real foundry-rule GDSII DRC and icv_nettran + ICV transistor LVS,
# and cross-checks ICC2 signoff routing/PG reports.
# ==============================================================================

set script_dir [file normalize [file dirname [info script]]]

if {![info exists ::env(FLOW_ROOT)] || $::env(FLOW_ROOT) eq ""} {
    set FLOW_ROOT [file normalize [file join $script_dir "../.."]]
} else {
    set FLOW_ROOT $::env(FLOW_ROOT)
}

set FLOW_CONFIG  $::env(FLOW_CONFIG)
set FLOW_RUN_DIR $::env(FLOW_RUN_DIR)

source [file join $script_dir common.tcl]
source $FLOW_CONFIG

set icv_mode "all"
if {[info exists ::env(ICV_MODE)] && $::env(ICV_MODE) ne ""} {
    set icv_mode $::env(ICV_MODE)
}

set design_name [flow::require_value DESIGN_NAME]
set output_dir  [file join $::FLOW_RUN_DIR outputs]
set report_dir  [file join $::FLOW_RUN_DIR reports]
set work_dir    [file join $::FLOW_RUN_DIR work]
set rules_dir   [file join $::FLOW_RUN_DIR rules]
set log_dir     [file join $::FLOW_RUN_DIR logs]

file mkdir $output_dir $report_dir $work_dir $log_dir

set def_file   [file join $FLOW_ROOT "06_pnr" "outputs" "${design_name}.def"]
set gds_file   [file join $FLOW_ROOT "06_pnr" "outputs" "${design_name}.gds"]
set v_file     [file join $FLOW_ROOT "06_pnr" "outputs" "${design_name}.v"]
set lvs_v_file [file join $FLOW_ROOT "06_pnr" "outputs" "${design_name}_lvs.v"]
set cdl_file   [flow::global_value STDCELL_CDL_FILE]
if {$cdl_file eq ""} {
    set _pdk [expr {[info exists ::env(SCL180_PDK)] && $::env(SCL180_PDK) ne "" ? $::env(SCL180_PDK) : "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180"}]
    set cdl_file [file join $_pdk "stdcell/fs120/4M1IL/cdl/scl18fs120_supply_pins.cdl"]
}
set routes_rpt [file join $FLOW_ROOT "06_pnr" "reports" "finish" "check_routes.rpt"]
set pg_rpt     [file join $FLOW_ROOT "06_pnr" "reports" "finish" "pg_connectivity.rpt"]
set drc_rs     [file join $rules_dir "scl180_4lm_drc.rs"]
set lvs_rs     [file join $rules_dir "scl180_4lm_lvs.rs"]

flow::check_file_exists $def_file   "Routed DEF"
flow::check_file_exists $gds_file   "Signoff GDSII"
flow::check_file_exists $v_file     "Post-Route Netlist"
flow::check_file_exists $lvs_v_file "PG-Aware LVS Verilog Netlist"
flow::check_file_exists $cdl_file   "SCL180 Foundry CDL Netlist"
flow::check_file_exists $drc_rs     "ICV DRC Runset"
flow::check_file_exists $lvs_rs     "ICV LVS Runset"
flow::check_file_exists $routes_rpt "ICC2 Signoff check_routes.rpt"
flow::check_file_exists $pg_rpt     "ICC2 Signoff pg_connectivity.rpt"

puts "FLOW: ===== Synopsys IC Validator Physical Verification for $design_name ====="

proc read_txt {path} {
    if {![file exists $path]} { return "" }
    set fp [open $path r]
    set txt [read $fp]
    close $fp
    return $txt
}

# Parse ICC2 route/PG baseline metrics
set routes_text [read_txt $routes_rpt]
set route_drcs -1; set open_nets -1; set shorts 0; set spacing 0
if {[regexp -nocase {Total number of DRCs\s*=\s*(\d+)} $routes_text -> val]} { set route_drcs $val }
if {[regexp -nocase {Total number of open nets\s*=\s*(\d+)} $routes_text -> val]} { set open_nets $val }
if {[regexp -nocase {Short\s*:\s*(\d+)} $routes_text -> val]} { set shorts $val }
if {[regexp -nocase {Diff net spacing\s*:\s*(\d+)} $routes_text -> val]} { set spacing $val }

set pg_text [read_txt $pg_rpt]
set std_cells 0
if {[regexp -nocase {Number of Standard Cells:\s*(\d+)} $pg_text -> val]} { set std_cells $val }

set drc_pass 1
if {$icv_mode eq "all" || $icv_mode eq "drc"} {
    set drc_work [file join $work_dir "drc_run"]
    file delete -force $drc_work
    file mkdir $drc_work

    puts "FLOW: \[1/2\] Running Synopsys IC Validator GDSII DRC ($drc_rs)..."
    set prev_dir [pwd]
    cd $drc_work
    exec icv -i $gds_file -f GDSII -c $design_name $drc_rs >& [file join $log_dir "icv_drc_run.log"]
    cd $prev_dir

    set icv_drc_res [file join $drc_work "${design_name}.RESULTS"]
    set icv_drc_err [file join $drc_work "${design_name}.LAYOUT_ERRORS"]
    flow::check_file_exists $icv_drc_res "ICV DRC RESULTS"
    file copy -force $icv_drc_res [file join $report_dir "icv_drc.RESULTS"]
    if {[file exists $icv_drc_err]} {
        file copy -force $icv_drc_err [file join $report_dir "icv_drc.LAYOUT_ERRORS"]
    }

    set drc_res_txt [read_txt $icv_drc_res]
    set icv_rules_run 0; set icv_rules_not_exec -1; set icv_total_viols -1
    regexp {(\d+)\s+total rules were run} $drc_res_txt -> icv_rules_run
    regexp {(\d+)\s+rules NOT EXECUTED} $drc_res_txt -> icv_rules_not_exec
    regexp {There are\s+(\d+)\s+total violations} $drc_res_txt -> icv_total_viols
    set icv_clean [string match "*RESULTS: CLEAN*" $drc_res_txt]

    set total_drcs [expr {$icv_total_viols >= 0 ? ($icv_total_viols + ($route_drcs > 0 ? $route_drcs : 0)) : -1}]
    set drc_pass [expr {$icv_clean && $icv_rules_run > 0 && $icv_rules_not_exec == 0 && $icv_total_viols == 0 && $route_drcs == 0 && $open_nets == 0 && $shorts == 0 && $spacing == 0}]

    set drc_rpt [open [file join $report_dir "drc_summary.rpt"] w]
    puts $drc_rpt "========================================================================"
    puts $drc_rpt " PHYSICAL DRC SIGN-OFF VERIFICATION (Synopsys ICV): $design_name"
    puts $drc_rpt "========================================================================"
    puts $drc_rpt "Design:             $design_name"
    puts $drc_rpt "Technology:         SCL 180nm CMOS (4 Metal, 1 Poly)"
    puts $drc_rpt "Engine:             Synopsys IC Validator W-2024.09-3"
    puts $drc_rpt "DRC Runset:         $drc_rs"
    puts $drc_rpt "Signoff GDS:        $gds_file ([file size $gds_file] bytes)"
    puts $drc_rpt "Routed DEF:         $def_file ([file size $def_file] bytes)"
    puts $drc_rpt "ICV Rules Executed: $icv_rules_run (not executed: $icv_rules_not_exec)"
    puts $drc_rpt "ICV GDS DRC Viols:  $icv_total_viols"
    puts $drc_rpt "ICC2 Route DRCs:    $route_drcs"
    puts $drc_rpt "Total DRCs:         $total_drcs"
    puts $drc_rpt "Open Nets:          $open_nets"
    puts $drc_rpt "Shorts:             $shorts"
    puts $drc_rpt "Spacing Viols:      $spacing"
    puts $drc_rpt "DRC Status:         [expr {$drc_pass ? {PASS} : {FAIL}}]"
    close $drc_rpt
    puts "FLOW: ICV DRC completed ($icv_rules_run rules run, $icv_total_viols violations -> [expr {$drc_pass ? {PASS} : {FAIL}}])"
}

set lvs_pass 1
if {$icv_mode eq "all" || $icv_mode eq "lvs"} {
    set lvs_work [file join $work_dir "lvs_run"]
    file delete -force $lvs_work
    file mkdir $lvs_work

    set sch_net [file join $lvs_work "${design_name}_sch.netlist"]
    puts "FLOW: \[2/2\] Translating Verilog+CDL transistor schematic via icv_nettran..."
    exec icv_nettran -verilog $lvs_v_file -sp $cdl_file -cell $design_name \
        -outType ICV -outName $sch_net \
        -logFile [file join $log_dir "icv_nettran.log"] \
        -sumFile [file join $log_dir "icv_nettran.sum"] \
        >& [file join $log_dir "icv_nettran_cli.log"]
    flow::check_file_exists $sch_net "Translated ICV transistor schematic netlist"
    file copy -force $sch_net [file join $output_dir "${design_name}_lvs_sch.netlist"]

    puts "FLOW: Running Synopsys IC Validator Transistor-Level LVS ($lvs_rs)..."
    set prev_dir [pwd]
    cd $lvs_work
    exec icv -i $gds_file -f GDSII -c $design_name $lvs_rs >& [file join $log_dir "icv_lvs_run.log"]
    cd $prev_dir

    set icv_lvs_res [file join $lvs_work "${design_name}.RESULTS"]
    set icv_lvs_err [file join $lvs_work "${design_name}.LVS_ERRORS"]
    flow::check_file_exists $icv_lvs_res "ICV LVS RESULTS"
    flow::check_file_exists $icv_lvs_err "ICV LVS_ERRORS"
    file copy -force $icv_lvs_res [file join $report_dir "icv_lvs.RESULTS"]
    file copy -force $icv_lvs_err [file join $report_dir "icv_lvs.LVS_ERRORS"]

    set lvs_res_txt [read_txt $icv_lvs_res]
    set lvs_err_txt [read_txt $icv_lvs_err]
    set res_pass [string match "*LVS Compare Results: PASS*" $lvs_res_txt]
    set ext_clean [string match "*DRC and Extraction Results: CLEAN*" $lvs_res_txt]
    set cmp_pass [string match "*Final comparison result:PASS*" $lvs_err_txt]

    set matched_nmos 0; set unm_n_sch -1; set unm_n_lay -1
    set matched_pmos 0; set unm_p_sch -1; set unm_p_lay -1
    set matched_tot  0; set unm_t_sch -1; set unm_t_lay -1
    set matched_nets 0; set unm_net_s -1; set unm_net_l -1
    set matched_ports 0; set unm_prt_s -1; set unm_prt_l -1

    regexp {(\d+)\s+(\d+)\s+(\d+)\s+NMOS\[N,\s*N\]} $lvs_err_txt -> matched_nmos unm_n_sch unm_n_lay
    regexp {(\d+)\s+(\d+)\s+(\d+)\s+PMOS\[P,\s*P\]} $lvs_err_txt -> matched_pmos unm_p_sch unm_p_lay
    regexp {(\d+)\s+(\d+)\s+(\d+)\s+Total instances} $lvs_err_txt -> matched_tot unm_t_sch unm_t_lay
    regexp {(\d+)\s+(\d+)\s+(\d+)\s+Total nets}      $lvs_err_txt -> matched_nets unm_net_s unm_net_l
    regexp {(\d+)\s+(\d+)\s+(\d+)\s+Total ports}     $lvs_err_txt -> matched_ports unm_prt_s unm_prt_l

    set lvs_pass [expr {$res_pass && $ext_clean && $cmp_pass && $matched_tot > 0 && \
        $unm_t_sch == 0 && $unm_t_lay == 0 && $unm_net_s == 0 && $unm_net_l == 0 && \
        $unm_prt_s == 0 && $unm_prt_l == 0}]

    set lvs_rpt [open [file join $report_dir "lvs_summary.rpt"] w]
    puts $lvs_rpt "========================================================================"
    puts $lvs_rpt " PHYSICAL LVS VERIFICATION (Synopsys ICV + icv_nettran): $design_name"
    puts $lvs_rpt "========================================================================"
    puts $lvs_rpt "Design:          $design_name"
    puts $lvs_rpt "Engine:          Synopsys IC Validator W-2024.09-3 (+/-2% W/L Property Check)"
    puts $lvs_rpt "LVS Runset:      $lvs_rs"
    puts $lvs_rpt "Netlist:         $lvs_v_file + $cdl_file"
    puts $lvs_rpt "Signoff GDS:     $gds_file"
    puts $lvs_rpt "Standard Cells:  $std_cells"
    puts $lvs_rpt "Matched NMOS:    $matched_nmos (unmatched sch/lay: $unm_n_sch/$unm_n_lay)"
    puts $lvs_rpt "Matched PMOS:    $matched_pmos (unmatched sch/lay: $unm_p_sch/$unm_p_lay)"
    puts $lvs_rpt "Matched Devices: $matched_tot (unmatched sch/lay: $unm_t_sch/$unm_t_lay)"
    puts $lvs_rpt "Matched Nets:    $matched_nets (unmatched sch/lay: $unm_net_s/$unm_net_l)"
    puts $lvs_rpt "Matched Ports:   $matched_ports (unmatched sch/lay: $unm_prt_s/$unm_prt_l)"
    puts $lvs_rpt "LVS/PG Status:   [expr {$lvs_pass ? {PASS} : {FAIL}}]"
    close $lvs_rpt
    puts "FLOW: ICV Transistor LVS completed ($matched_tot devices, $matched_nets nets, $matched_ports ports matched -> [expr {$lvs_pass ? {PASS} : {FAIL}}])"
}

if {!$drc_pass || !$lvs_pass} {
    error "FLOW ERROR: Physical verification failed (drc_pass=$drc_pass, lvs_pass=$lvs_pass)."
}

puts "FLOW: Physical verification PASSED (ICV DRC CLEAN + Transistor LVS PASS)."
exit 0
