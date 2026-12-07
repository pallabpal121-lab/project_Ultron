# ==============================================================================
# Main Flow Driver for Real Synopsys StarRC (StarXtract) Parasitic Extraction
# Runs coupled multi-temperature RC extraction against compiled SCL180 NXTGRD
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
set report_dir  [file join $::FLOW_RUN_DIR reports]
set work_dir    [file join $::FLOW_RUN_DIR work]
set cfg_dir     [file join $::FLOW_RUN_DIR config]
set log_dir     [file join $::FLOW_RUN_DIR logs]

file mkdir $output_dir $report_dir $work_dir $log_dir

set ndm_db      [file join $FLOW_ROOT "06_pnr" "work" "${design_name}.nlib"]
set pnr_def     [file join $FLOW_ROOT "06_pnr" "outputs" "${design_name}.def"]
set nxtgrd_file [file join $cfg_dir "scl180_4m1l.nxtgrd"]
set map_file    [file join $cfg_dir "scl180_4m1l.map"]

flow::check_file_exists $ndm_db      "ICC2 finish NDM database"
flow::check_file_exists $nxtgrd_file "Compiled StarRC NXTGRD techfile"
flow::check_file_exists $map_file    "StarRC layer mapping file"

puts "FLOW: ===== Synopsys StarRC (StarXtract) Extraction for $design_name ====="
puts "FLOW: NDM Database : $ndm_db (BLOCK: ${design_name}/finish)"
puts "FLOW: NXTGRD Model : $nxtgrd_file"
puts "FLOW: Mapping File : $map_file"

proc parse_spef_counts {spef_path} {
    set net_count 0
    set cc_count 0
    set cg_count 0
    set res_count 0
    set section ""
    set fp [open $spef_path r]
    while {[gets $fp line] >= 0} {
        if {[string match "*D_NET *" $line]} {
            incr net_count
            set section ""
        } elseif {$line eq "*CAP"} {
            set section "CAP"
        } elseif {$line eq "*RES"} {
            set section "RES"
        } elseif {$line eq "*END"} {
            set section ""
        } elseif {$section eq "CAP" && $line ne ""} {
            set fields [split [string trim $line]]
            if {[llength $fields] == 4} {
                incr cc_count
            } elseif {[llength $fields] == 3} {
                incr cg_count
            }
        } elseif {$section eq "RES" && $line ne ""} {
            incr res_count
        }
    }
    close $fp
    return [list $net_count $cc_count $cg_count $res_count]
}

proc run_starxtract_corner {corner_tag temp_c ndm_db design_name nxtgrd_file map_file work_dir output_dir log_dir} {
    set star_tmp   [file join $work_dir "star_${corner_tag}"]
    set cmd_file   [file join $work_dir "starrc_${corner_tag}.cmd"]
    set spef_file  [file join $output_dir "${design_name}_${corner_tag}.spef"]
    set run_log    [file join $log_dir "starxtract_${corner_tag}.log"]

    file delete -force $star_tmp
    file mkdir $star_tmp

    set fp [open $cmd_file w]
    puts $fp "* Synopsys StarXtract Command File ($corner_tag @ ${temp_c}C)"
    puts $fp "BLOCK: ${design_name}/finish"
    puts $fp "NDM_DATABASE: $ndm_db"
    puts $fp "TCAD_GRD_FILE: $nxtgrd_file"
    puts $fp "MAPPING_FILE: $map_file"
    puts $fp "EXTRACTION: RC"
    puts $fp "COUPLE_TO_GROUND: NO"
    puts $fp "OPERATING_TEMPERATURE: $temp_c"
    puts $fp "NETLIST_FORMAT: SPEF"
    puts $fp "NETLIST_FILE: $spef_file"
    puts $fp "STAR_DIRECTORY: $star_tmp"
    close $fp

    puts "FLOW: Executing StarXtract corner=$corner_tag (${temp_c}C)..."
    exec StarXtract -clean $cmd_file >& $run_log

    if {![file exists $spef_file] || [file size $spef_file] == 0} {
        error "FLOW ERROR: StarXtract failed to generate $spef_file (see $run_log)"
    }

    set shorts_file [file join $star_tmp "shorts_all.sum"]
    set opens_file  [file join $star_tmp "opens.sum"]
    set short_cnt 0
    if {[file exists $shorts_file]} {
        set sfp [open $shorts_file r]
        while {[gets $sfp line] >= 0} {
            if {[string match "Short between*" $line]} { incr short_cnt }
        }
        close $sfp
    }
    set open_cnt 0
    if {[file exists $opens_file]} {
        set ofp [open $opens_file r]
        while {[gets $ofp line] >= 0} {
            if {[string match "OPEN net:*" $line]} { incr open_cnt }
        }
        close $ofp
    }
    if {$short_cnt > 0 || $open_cnt > 0} {
        error "FLOW ERROR: StarXtract $corner_tag found $short_cnt shorts and $open_cnt opens!"
    }

    return [list $spef_file $short_cnt $open_cnt]
}

lassign [run_starxtract_corner "ss_125c" 125 $ndm_db $design_name $nxtgrd_file $map_file $work_dir $output_dir $log_dir] ss_spef ss_shorts ss_opens
lassign [run_starxtract_corner "ff_m40c" -40 $ndm_db $design_name $nxtgrd_file $map_file $work_dir $output_dir $log_dir] ff_spef ff_shorts ff_opens

set spef_out [file join $output_dir "${design_name}.spef"]
file copy -force $ss_spef $spef_out

lassign [parse_spef_counts $ss_spef] net_count cc_count cg_count res_count
lassign [parse_spef_counts $ff_spef] ff_net_count ff_cc_count ff_cg_count ff_res_count

file mkdir [file join $FLOW_ROOT "12_outputs"]
file copy -force $spef_out [file join $FLOW_ROOT "12_outputs" "${design_name}.spef"]
file copy -force $ss_spef  [file join $FLOW_ROOT "12_outputs" "${design_name}_ss_125c.spef"]
file copy -force $ff_spef  [file join $FLOW_ROOT "12_outputs" "${design_name}_ff_m40c.spef"]

puts "FLOW: Exported signoff coupled SPEF (ss_125c): $spef_out ([file size $spef_out] bytes, $net_count nets, $cc_count Cc, $cg_count Cg)"
puts "FLOW: Exported min-temp coupled SPEF (ff_m40c): $ff_spef ([file size $ff_spef] bytes, $ff_net_count nets, $ff_cc_count Cc, $ff_cg_count Cg)"

set status_str [expr {($net_count > 0 && $cc_count > 0 && $ss_shorts == 0 && $ss_opens == 0 && $ff_shorts == 0 && $ff_opens == 0) ? "PASS" : "FAIL"}]

set rpt [open [file join $report_dir "extraction_summary.rpt"] w]
puts $rpt "========================================================================"
puts $rpt " PARASITIC RC EXTRACTION SUMMARY (StarRC StarXtract): $design_name"
puts $rpt "========================================================================"
puts $rpt "Design:             $design_name"
puts $rpt "Technology Node:    SCL 180nm CMOS (4 Metal, 1 Poly)"
puts $rpt "Extractor Engine:   Synopsys StarXtract W-2024.09-SP1"
puts $rpt "NXTGRD Model:       $nxtgrd_file"
puts $rpt "Source Database:    $ndm_db (BLOCK: ${design_name}/finish)"
puts $rpt "Source DEF Ref:     $pnr_def"
puts $rpt "Coupling Mode:      COUPLE_TO_GROUND: NO (Full 3D Coupled RC)"
puts $rpt "SPEF (SS 125C):     $spef_out ([file size $spef_out] bytes)"
puts $rpt "SPEF (FF -40C):     $ff_spef ([file size $ff_spef] bytes)"
puts $rpt "Extracted Nets:     $net_count"
puts $rpt "Coupling Caps (Cc): $cc_count (SS) / $ff_cc_count (FF)"
puts $rpt "Ground Caps (Cg):   $cg_count (SS) / $ff_cg_count (FF)"
puts $rpt "Resistors (R):      $res_count (SS) / $ff_res_count (FF)"
puts $rpt "Shorts / Opens:     $ss_shorts / $ss_opens (SS), $ff_shorts / $ff_opens (FF)"
puts $rpt "Status:             $status_str"
close $rpt

if {$status_str ne "PASS"} {
    error "FLOW ERROR: StarRC extraction verification failed ($status_str)."
}

puts "FLOW: Synopsys StarRC parasitic extraction finished cleanly."
exit 0
