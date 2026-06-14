# =============================================================
# VCD-Based Power Comparison Script for OpenSTA
# Reads real switching activity from per-mode VCD files
# =============================================================

read_liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Find the latest PD run for SPEF parasitics and post-layout netlist.
set pd_base "pd/work/runs"
set runs [lsort [glob -nocomplain -directory $pd_base RUN_*]]
if {[llength $runs] > 0} {
    set latest_run [lindex $runs end]
    set netlist_file "$latest_run/final/nl/asic_256.nl.v"
    if {[file exists $netlist_file]} {
        puts "Reading post-layout netlist from: $netlist_file"
        read_verilog $netlist_file
    } else {
        puts "WARNING: Post-layout netlist not found at $netlist_file, using post-synthesis netlist"
        read_verilog synth/work/asic_256_synth.v
    }
} else {
    puts "WARNING: No PD run found, using post-synthesis netlist"
    read_verilog synth/work/asic_256_synth.v
}

link_design asic_256
read_sdc sta/constraints/asic_256.sdc

if {[llength $runs] > 0} {
    set spef_file "$latest_run/54-openroad-rcx/nom/asic_256.nom.spef"
    if {[file exists $spef_file]} {
        puts "Reading SPEF from: $spef_file"
        read_spef $spef_file
    } else {
        puts "WARNING: SPEF file not found, using netlist-only power estimate"
    }
}

proc run_vcd_power {mode_name vcd_file} {
    puts ""
    puts "===================================================="
    puts " $mode_name"
    puts " VCD: $vcd_file"
    puts "===================================================="

    if {[file exists $vcd_file]} {
        read_vcd -scope asic_256_power_tb/uut $vcd_file
        report_power
    } else {
        puts " ERROR: VCD file not found: $vcd_file"
        puts " Run 'make power-vcd-compare' to generate VCD files first."
    }
    puts ""
}

set vcd_dir "dv/work"

run_vcd_power "Mode 0: 16x16 - 16 parallel lanes (Full Performance)" "dv/work/power_mode0.vcd"
run_vcd_power "Mode 1: 32x8  - 8 parallel lanes (50% power save)"   "dv/work/power_mode1.vcd"
run_vcd_power "Mode 2: 64x4  - 4 parallel lanes (75% power save)"   "dv/work/power_mode2.vcd"
run_vcd_power "Mode 3: 128x2 - 2 parallel lanes (87.5% power save)" "dv/work/power_mode3.vcd"
run_vcd_power "Freeze Mode: All outputs disabled"                    "dv/work/power_freeze.vcd"

exit
