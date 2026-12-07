# ==============================================================================
# Stage 03: TestMAX DFT / Scan Setup & Pre-DFT DRC
# ==============================================================================

puts "FLOW: ===== Stage 03: TestMAX DFT / Scan Setup & Pre-DFT DRC ====="

flow::source_hook PRE_DFT_SETUP_SCRIPT

set scan_style       [flow::global_value SCAN_STYLE "multiplexed_flip_flop"]
set chain_count      [flow::global_value SCAN_CHAIN_COUNT 1]
set clock_ports      [flow::global_value CLOCK_PORTS [list "clk"]]
set reset_ports      [flow::global_value RESET_PORTS [list "rst"]]
set scan_enable_port [flow::global_value SCAN_ENABLE_PORT "test_se"]
set scan_in_ports    [flow::global_value SCAN_IN_PORTS [list "test_si"]]
set scan_out_ports   [flow::global_value SCAN_OUT_PORTS [list "test_so"]]
set test_mode_port   [flow::global_value TEST_MODE_PORT ""]
set report_dir       [file join [flow::require_value REPORT_DIR] "03_dft_setup"]

file mkdir $report_dir

puts "FLOW: Configuring scan architecture (style: $scan_style, chain count: $chain_count)..."
set_scan_configuration -style $scan_style
set_scan_configuration -chain_count $chain_count

# Exclude clock gating latches from scan insertion
catch { set_scan_element false [get_cells -hier -filter "ref_name =~ *lat* || name =~ *latch* || name =~ *CLK_GATE*"] }

# Define DFT test signals
foreach clk_p $clock_ports {
    if {[sizeof_collection [get_ports -quiet $clk_p]] > 0} {
        puts "FLOW: Specifying ScanClock DFT signal on port: $clk_p"
        catch { set_dft_signal -view existing_dft -type ScanClock -port $clk_p -timing [list 45 55] }
    }
}

foreach rst_p $reset_ports {
    if {[sizeof_collection [get_ports -quiet $rst_p]] > 0} {
        puts "FLOW: Specifying Reset DFT signal on port: $rst_p (active high)"
        catch { set_dft_signal -view existing_dft -type Reset -port $rst_p -active_state 1 }
    }
}

if {$scan_enable_port ne ""} {
    if {[sizeof_collection [get_ports -quiet $scan_enable_port]] == 0} {
        create_port -direction in $scan_enable_port
    }
    puts "FLOW: Specifying ScanEnable DFT signal on port: $scan_enable_port"
    set_dft_signal -view spec -type ScanEnable -port $scan_enable_port -active_state 1
}

foreach sin_p $scan_in_ports {
    if {[sizeof_collection [get_ports -quiet $sin_p]] == 0} {
        create_port -direction in $sin_p
    }
    puts "FLOW: Specifying ScanDataIn DFT signal on port: $sin_p"
    set_dft_signal -view spec -type ScanDataIn -port $sin_p
}

foreach sout_p $scan_out_ports {
    if {[sizeof_collection [get_ports -quiet $sout_p]] == 0} {
        create_port -direction out $sout_p
    }
    puts "FLOW: Specifying ScanDataOut DFT signal on port: $sout_p"
    set_dft_signal -view spec -type ScanDataOut -port $sout_p
}

if {$test_mode_port ne ""} {
    if {[sizeof_collection [get_ports -quiet $test_mode_port]] == 0} {
        create_port -direction in $test_mode_port
    }
    puts "FLOW: Specifying TestMode DFT signal on port: $test_mode_port"
    set_dft_signal -view spec -type TestMode -port $test_mode_port -active_state 1
    if {[llength $reset_ports] > 0} {
        set primary_rst [lindex $reset_ports 0]
        puts "FLOW: Enabling DFT AutoFix for internally generated resets (control: $test_mode_port, reset: $primary_rst)..."
        set_dft_configuration -fix_reset enable
        set_autofix_configuration -type reset -method mux -control_signal $test_mode_port -test_data $primary_rst
    }
}

puts "FLOW: Creating test protocol..."
create_test_protocol

puts "FLOW: Running Pre-DFT Design Rule Checking (DRC)..."
redirect -file [file join $report_dir "pre_dft_drc.rpt"] {
    dft_drc -verbose
}

flow::source_hook POST_DFT_SETUP_SCRIPT

puts "FLOW: Completed Stage 03: DFT Setup"
