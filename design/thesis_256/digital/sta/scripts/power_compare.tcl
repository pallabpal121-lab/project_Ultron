# Read liberty library
read_liberty /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Read post-synthesis gate-level netlist
read_verilog synth/work/asic_256_synth.v

# Link design
link_design asic_256

# Read timing constraints SDC
read_sdc sta/constraints/asic_256.sdc

# Helper to print power for a specific mode
proc run_mode {name mode0 mode1 freeze_val} {
    puts "===================================================="
    puts " CONFIGURATION: $name"
    puts "   Inputs: mode_in[0]=$mode0, mode_in[1]=$mode1, freeze=$freeze_val"
    puts "===================================================="

    # Apply static case analysis to inputs
    set_case_analysis $freeze_val [get_ports freeze]
    set_case_analysis $mode0 [get_ports {mode_in[0]}]
    set_case_analysis $mode1 [get_ports {mode_in[1]}]

    # Propagate input activity for the PWM clock unless freeze is enabled.
    if {$freeze_val == 1} {
        set_power_activity -input_ports clk_pwm -activity 0.0
    } else {
        set_power_activity -input_ports clk_pwm -activity 0.02
    }

    report_power
    puts ""
}

run_mode "Mode 0: 16x16 sensor scan, full updates" 0 0 0
run_mode "Mode 1: 32x8 sensor scan, 8 active lanes" 1 0 0
run_mode "Mode 2: 64x4 sensor scan, 4 active lanes" 0 1 0
run_mode "Mode 3: 128x2 sensor scan, 2 active lanes" 1 1 0
run_mode "Freeze Mode: Clock gated, PWM outputs disabled" 0 0 1

exit
