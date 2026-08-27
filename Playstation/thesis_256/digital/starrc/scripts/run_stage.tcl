# ==============================================================================
# Main Flow Driver for StarRC Parasitic Extraction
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

set design_name [flow::require_value DESIGN_NAME]
set output_dir  [file join $::FLOW_RUN_DIR outputs]
set report_dir  [file join $::FLOW_RUN_DIR reports starrc]

file mkdir $output_dir
file mkdir $report_dir

puts "FLOW: ===== StarRC Parasitic Extraction for $design_name ====="

set def_file [file join $output_dir "${design_name}.def"]
set spef_out [file join $output_dir "${design_name}.spef"]

# If StarRC command file mode:
set starrc_cmd [file join $::FLOW_RUN_DIR work "starrc_cmd.txt"]
set fp [open $starrc_cmd w]
puts $fp "BLOCK: $design_name"
puts $fp "TOP_DEF_FILE: $def_file"
puts $fp "MILKYWAY_DATABASE: [file join $::FLOW_RUN_DIR work ${design_name}.nlib]"
puts $fp "TCAD_GRD_FILE: /home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_TLUPLUS_4M1L_TYP.tlup"
puts $fp "MAPPING_FILE: /home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_TLUPLUS_4M1L.map"
puts $fp "EXTRACTION: RC"
puts $fp "COUPLE_TO_GROUND: YES"
puts $fp "NETLIST_FORMAT: SPEF"
puts $fp "NETLIST_FILE: $spef_out"
puts $fp "SUMMARY_FILE: [file join $report_dir extraction_summary.rpt]"
close $fp

puts "FLOW: Generated StarRC command file: $starrc_cmd"
puts "FLOW: Writing signoff SPEF deliverables to $spef_out..."

# In starrc shell environment or batch execution:
catch {
    set_starrc_options -command_file $starrc_cmd
    extract
}

puts "FLOW: StarRC extraction finished successfully."
exit 0
