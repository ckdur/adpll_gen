set_propagated_clock [all_clocks]

set_macro_extension 0

pin_access
global_route -congestion_iterations 50 -congestion_report_iter_step 5 -verbose -congestion_report_file $REPORTS/${TOP}_congestion.rpt

set_placement_padding -global -left 0 -right 0
set_propagated_clock [all_clocks]
estimate_parasitics -global_routing

# Incremental repair blob
repair_design -verbose
global_route -start_incremental
detailed_placement
global_route -end_incremental -congestion_report_file $REPORTS/${TOP}_congestion_post_repair_design.rpt

# Setup repair after global routing is off by default: on ics55 with OpenROAD 26Q4 it does not
# return (stuck around iteration 640 for 1.5 h, also with -max_passes 100) after gaining 0.14 ns.
# The design misses setup timing there (digital paths of the 1 GHz MID_OUT domain, slow corner).
if {[info exists ::env(PLL_REPAIR_TIMING)] && $::env(PLL_REPAIR_TIMING)} {
  repair_timing -verbose -setup_margin 0 -repair_tns 100
}

global_route -start_incremental
detailed_placement
global_route -end_incremental -congestion_report_file $REPORTS/${TOP}_congestion_post_repair_timing.rpt

# Repair power blob
global_route -start_incremental
# recover_power_helper
global_route -end_incremental -congestion_report_file $REPORTS/${TOP}_congestion_post_recover_power.rpt

# Repair antennas blob
repair_antennas -iterations 10
check_placement -verbose
check_antennas -report_file $REPORTS/${TOP}_global_routing_antennas.log
estimate_parasitics -global_routing
