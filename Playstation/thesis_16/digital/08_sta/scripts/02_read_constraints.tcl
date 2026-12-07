# ==============================================================================
# Stage 02: Read Constraints, Enforce Propagated Clock & OCV Derating
# ==============================================================================

puts "FLOW: ===== Stage 02: Read Constraints & OCV Setup ====="

set sta_corner $::ACTIVE_STA_CORNER
set report_dir [flow::require_value REPORT_DIR]
set sdc_file   [flow::require_value SDC_FILE]

if {[info exists ::ACTIVE_STA_MODE] && $::ACTIVE_STA_MODE eq "signoff"} {
    set signoff_sdc [flow::global_value SIGNOFF_SDC_FILE]
    if {$signoff_sdc ne "" && [file exists $signoff_sdc]} {
        set sdc_file $signoff_sdc
    }
}

if {$sdc_file ne "" && [file exists $sdc_file]} {
    puts "FLOW: Reading SDC constraints: $sdc_file"
    read_sdc $sdc_file
}

if {[info exists ::ACTIVE_STA_MODE] && $::ACTIVE_STA_MODE eq "signoff"} {
    # Clear ICC2 ideal IO latency override so PrimeTime computes true extracted
    # CTS+RC clock arrival across all pins without reverting to ideal clock.
    remove_clock_latency [all_clocks]
    set_propagated_clock [all_clocks]
    set_propagated_clock [get_ports clk]
}

# On-Chip Variation (OCV) +/-10% timing derate on chosen PVT corner
puts "FLOW: Applying OCV (-early 0.90, -late 1.10) on $::ACTIVE_CORNER_DESC..."
set_operating_conditions -analysis_type on_chip_variation \
    -min $::ACTIVE_CORNER_OPCOND -min_library $::ACTIVE_CORNER_LIB \
    -max $::ACTIVE_CORNER_OPCOND -max_library $::ACTIVE_CORNER_LIB
set_timing_derate -early 0.90
set_timing_derate -late  1.10

puts "FLOW: Checking timing constraints integrity..."
check_timing -verbose > [file join $report_dir "02_check_timing_${sta_corner}.rpt"]
if {$sta_corner eq "ss"} {
    file copy -force [file join $report_dir "02_check_timing_${sta_corner}.rpt"] \
                     [file join $report_dir "02_check_timing.rpt"]
}

puts "FLOW: Completed Stage 02: Read Constraints ($sta_corner)"
