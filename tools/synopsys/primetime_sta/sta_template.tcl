# ==============================================================================
# Synopsys PrimeTime Signoff STA Script Template (SCL 180nm)
# File: sta_template.tcl
# ==============================================================================

set DESIGN_NAME "asic_256"
set SCL_LIB_DIR "/home/user17/project_Ultron/Playstation/thesis_256/digital/lib"

set target_library [list [file join $SCL_LIB_DIR "tsl18fs120_scl_ss.db"]]
set link_library   [concat "*" $target_library [list [file join $SCL_LIB_DIR "tsl18fs120_scl_ff.db"] [file join $SCL_LIB_DIR "tsl18fs120_typ.db"]]]

read_verilog "/home/user17/project_Ultron/Playstation/thesis_256/digital/outputs/asic_256_synth.v"
current_design $DESIGN_NAME
link

read_sdc "/home/user17/project_Ultron/Playstation/thesis_256/digital/outputs/asic_256_synth.sdc"

check_timing > reports/pt_check_timing.rpt
update_timing

# Timing Reports
report_timing -delay_type max -max_paths 20 > reports/pt_setup_timing.rpt
report_timing -delay_type min -max_paths 20 > reports/pt_hold_timing.rpt
report_analysis_coverage                   > reports/pt_analysis_coverage.rpt
report_global_slack                         > reports/pt_global_slack.rpt

exit
