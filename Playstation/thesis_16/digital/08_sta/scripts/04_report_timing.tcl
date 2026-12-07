# ==============================================================================
# Stage 04: Generate Multi-Corner STA Timing, SI, Skew & SDF Deliverables
# ==============================================================================

puts "FLOW: ===== Stage 04: Generate STA Reports & SDF ($::ACTIVE_STA_CORNER) ====="

set report_dir  [flow::require_value REPORT_DIR]
set output_dir  [flow::require_value OUTPUT_DIR]
set design_name [flow::require_value DESIGN_NAME]
set corner      $::ACTIVE_STA_CORNER
set is_signoff  [expr {[info exists ::ACTIVE_STA_MODE] && $::ACTIVE_STA_MODE eq "signoff"}]

set rpt_flags [list -nosplit -slack_lesser_than 1000.0 -derate -path_type full_clock_expanded -transition_time -capacitance -input_pins -nets -significant_digits 4]
if {$is_signoff} {
    lappend rpt_flags -crosstalk_delta
}

puts "FLOW: Reporting setup/recovery timing ($corner, max delay)..."
eval report_timing -delay_type max -max_paths 10 $rpt_flags > [file join $report_dir "04_setup_${corner}.rpt"]

puts "FLOW: Reporting hold/removal timing ($corner, min delay)..."
eval report_timing -delay_type min -max_paths 10 $rpt_flags > [file join $report_dir "04_hold_${corner}.rpt"]

if {$corner eq "ss"} {
    file copy -force [file join $report_dir "04_setup_${corner}.rpt"] [file join $report_dir "04_setup_timing.rpt"]
}
if {$corner eq "ff"} {
    file copy -force [file join $report_dir "04_hold_${corner}.rpt"] [file join $report_dir "04_hold_timing.rpt"]
}

puts "FLOW: Reporting clock skew & latency ($corner)..."
report_clock_timing -type skew    -verbose -nosplit >  [file join $report_dir "04_clock_skew_${corner}.rpt"]
report_clock_timing -type latency -verbose -nosplit >> [file join $report_dir "04_clock_skew_${corner}.rpt"]

puts "FLOW: Reporting all constraint violators & coverage ($corner)..."
report_constraint -all_violators -verbose -nosplit > [file join $report_dir "04_constraint_violators_${corner}.rpt"]
report_analysis_coverage -nosplit > [file join $report_dir "04_analysis_coverage_${corner}.rpt"]
report_global_slack -nosplit      > [file join $report_dir "04_global_slack_${corner}.rpt"]

if {$corner eq "ss"} {
    file copy -force [file join $report_dir "04_global_slack_${corner}.rpt"] [file join $report_dir "04_global_slack.rpt"]
}

if {$is_signoff} {
    puts "FLOW: Reporting SI crosstalk bottleneck & noise ($corner)..."
    report_si_bottleneck -nosplit -all_nets -max_nets 20 > [file join $report_dir "04_si_bottleneck_${corner}.rpt"]
    report_noise -nosplit -all_violators                 > [file join $report_dir "04_noise_${corner}.rpt"]

    set sdf_out [file join $output_dir "${design_name}_${corner}.sdf"]
    puts "FLOW: Exporting signoff SDF ($corner): $sdf_out"
    write_sdf -version 3.0 -context verilog -significant_digits 4 -include {SETUPHOLD RECREM} $sdf_out
    if {$corner eq "ss"} {
        file copy -force $sdf_out [file join $output_dir "${design_name}.sdf"]
    }
}

puts "FLOW: Exporting PrimeTime SDC ($corner)..."
write_sdc [file join $output_dir "${design_name}_${corner}_pt.sdc"]
if {$corner eq "ss"} {
    file copy -force [file join $output_dir "${design_name}_${corner}_pt.sdc"] [file join $output_dir "${design_name}_pt.sdc"]
}

puts "FLOW: Completed Stage 04: Report Timing ($corner)"
