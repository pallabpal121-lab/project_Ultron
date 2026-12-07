# ==============================================================================
# Stage 03: Update Timing & SI Crosstalk Noise Analysis
# ==============================================================================

puts "FLOW: ===== Stage 03: Update Timing & Noise ($::ACTIVE_STA_CORNER) ====="

puts "FLOW: Updating timing graphs with OCV + SI propagation..."
update_timing -full

if {[info exists ::ACTIVE_STA_MODE] && $::ACTIVE_STA_MODE eq "signoff"} {
    puts "FLOW: Updating crosstalk noise graph..."
    update_noise
}

puts "FLOW: Completed Stage 03: Update Timing"
