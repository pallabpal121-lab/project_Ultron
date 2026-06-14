# Read liberty library
read_liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Read post-synthesis gate-level netlist
read_verilog synth/results/asic_synth.v

# Link design
link_design asic

# Read timing constraints SDC
read_sdc sta/constraints/asic.sdc

# Helper to print power for a specific mode
proc run_mode {name mode_val freeze_val} {
    puts "===================================================="
    puts " CONFIGURATION: $name"
    puts "   Inputs: mode_in=$mode_val, freeze=$freeze_val"
    puts "===================================================="

    # Apply static case analysis to inputs
    set_case_analysis $freeze_val [get_ports freeze]
    set_case_analysis $mode_val [get_ports mode_in]

    # Propagate input activity for the PWM clock unless freeze is enabled.
    if {$freeze_val == 1} {
        set_power_activity -input_ports clk_pwm -activity 0.0
    } else {
        set_power_activity -input_ports clk_pwm -activity 0.02
    }

    report_power
    puts ""
}

run_mode "Mode 0: 4x4 sensor scan, full updates" 0 0
run_mode "Mode 1: 2x8 sensor scan, bank-switching updates" 1 0
run_mode "Freeze Mode: Clock gated, PWM outputs disabled" 0 1

exit
