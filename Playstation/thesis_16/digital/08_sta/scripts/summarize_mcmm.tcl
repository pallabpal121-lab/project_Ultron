#!/usr/bin/env tclsh
# ==============================================================================
# Multi-Corner Multi-Mode (SS + FF) PrimeTime STA Summary Aggregator
# Aggregates setup/hold/recovery/removal/SI/DRC checks across SS_125C & FF_-40C
# ==============================================================================

set run_dir $::env(FLOW_RUN_DIR)
set rpt_dir [file join $run_dir "reports"]

proc read_txt {path} {
    if {![file exists $path]} { return "" }
    set fp [open $path r]
    set txt [read $fp]
    close $fp
    return $txt
}

proc parse_coverage_all_checks {txt} {
    if {[regexp -line {All Checks\s+(\d+)\s+(\d+)\s+\(\s*\d+%\)\s+(\d+)} $txt -> tot cov viol]} {
        return [list $tot $cov $viol]
    }
    return [list 0 0 0]
}

proc parse_worst_slack {txt} {
    set worst ""
    foreach line [split $txt "\n"] {
        if {[regexp {slack\s+\((?:MET|VIOLATED)\)\s+([-\d\.]+)} $line -> val]} {
            set v [expr {double($val)}]
            if {$worst eq "" || $v < $worst} {
                set worst $v
            }
        }
    }
    return $worst
}

proc count_drc_violators {txt} {
    set cnt 0
    foreach line [split $txt "\n"] {
        if {[regexp {(?:max_transition|max_capacitance|min_capacitance|min_period)} $line]} {
            incr cnt
        }
    }
    return $cnt
}

set ss_cov_txt [read_txt [file join $rpt_dir "04_analysis_coverage_ss.rpt"]]
set ff_cov_txt [read_txt [file join $rpt_dir "04_analysis_coverage_ff.rpt"]]
lassign [parse_coverage_all_checks $ss_cov_txt] ss_tot ss_cov ss_viol
lassign [parse_coverage_all_checks $ff_cov_txt] ff_tot ff_cov ff_viol

set ss_drc_viol [count_drc_violators [read_txt [file join $rpt_dir "04_constraint_violators_ss.rpt"]]]
set ff_drc_viol [count_drc_violators [read_txt [file join $rpt_dir "04_constraint_violators_ff.rpt"]]]

set total_checks [expr {$ss_tot + $ff_tot}]
set total_cov    [expr {$ss_cov + $ff_cov}]
set total_viol   [expr {$ss_viol + $ff_viol}]
set total_drc    [expr {$ss_drc_viol + $ff_drc_viol}]
set pct          [expr {$total_checks > 0 ? int(round(100.0 * $total_cov / $total_checks)) : 0}]

# Write merged 04_analysis_coverage.rpt preserving PrimeTime column structure
set cov_fp [open [file join $rpt_dir "04_analysis_coverage.rpt"] w]
puts $cov_fp "****************************************"
puts $cov_fp "Report : multi_corner_analysis_coverage (SS 125C/1.62V + FF -40C/1.98V OCV+SI)"
puts $cov_fp "****************************************"
puts $cov_fp ""
puts $cov_fp [format "%-22s %-8s %-14s %-8s" "Type of Check" "Total" "Covered" "Violated"]
puts $cov_fp "------------------------------------------------------------"
puts $cov_fp [format "%-22s %-8d %-8d (%3d%%) %-8d" "SS Corner Checks" $ss_tot $ss_cov [expr {$ss_tot>0?int(round(100.0*$ss_cov/$ss_tot)):0}] $ss_viol]
puts $cov_fp [format "%-22s %-8d %-8d (%3d%%) %-8d" "FF Corner Checks" $ff_tot $ff_cov [expr {$ff_tot>0?int(round(100.0*$ff_cov/$ff_tot)):0}] $ff_viol]
puts $cov_fp "------------------------------------------------------------"
puts $cov_fp [format "%-22s %-8d %-8d (%3d%%) %-8d" "All Checks" $total_checks $total_cov $pct $total_viol]
puts $cov_fp ""
puts $cov_fp "=== Detailed SS Corner Report ==="
puts $cov_fp $ss_cov_txt
puts $cov_fp "=== Detailed FF Corner Report ==="
puts $cov_fp $ff_cov_txt
close $cov_fp

set ss_setup [parse_worst_slack [read_txt [file join $rpt_dir "04_setup_ss.rpt"]]]
set ss_hold  [parse_worst_slack [read_txt [file join $rpt_dir "04_hold_ss.rpt"]]]
set ff_setup [parse_worst_slack [read_txt [file join $rpt_dir "04_setup_ff.rpt"]]]
set ff_hold  [parse_worst_slack [read_txt [file join $rpt_dir "04_hold_ff.rpt"]]]

set overall_pass [expr {$total_viol == 0 && $total_drc == 0 && $ss_setup ne "" && $ff_hold ne "" && $ss_setup >= 0.0 && $ff_hold >= 0.0}]

set sum_fp [open [file join $rpt_dir "04_signoff_mcmm_summary.rpt"] w]
puts $sum_fp "========================================================================"
puts $sum_fp " MULTI-CORNER OCV + SI SIGNOFF STA SUMMARY (Synopsys PrimeTime)"
puts $sum_fp "========================================================================"
puts $sum_fp [format "SS Corner (1.62V, 125C, OCV +/-10%%, SI): Setup WNS = %.4f ns | Hold WNS = %.4f ns | Timing Viol = %d/%d | DRC Viol = %d" \
    [expr {$ss_setup eq "" ? 0.0 : $ss_setup}] [expr {$ss_hold eq "" ? 0.0 : $ss_hold}] $ss_viol $ss_tot $ss_drc_viol]
puts $sum_fp [format "FF Corner (1.98V, -40C, OCV +/-10%%, SI): Setup WNS = %.4f ns | Hold WNS = %.4f ns | Timing Viol = %d/%d | DRC Viol = %d" \
    [expr {$ff_setup eq "" ? 0.0 : $ff_setup}] [expr {$ff_hold eq "" ? 0.0 : $ff_hold}] $ff_viol $ff_tot $ff_drc_viol]
puts $sum_fp [format "Combined Checks Covered / Violated     : %d / %d timing viol, %d DRC viol across %d total checks" $total_cov $total_viol $total_drc $total_checks]
puts $sum_fp [format "Overall Status                         : %s" [expr {$overall_pass ? "PASS" : "FAIL"}]]
puts $sum_fp "========================================================================"
close $sum_fp

puts [read_txt [file join $rpt_dir "04_signoff_mcmm_summary.rpt"]]
if {!$overall_pass} {
    error "FLOW ERROR: Signoff MCMM STA found $total_viol timing violations and $total_drc DRC violations!"
}
exit 0
