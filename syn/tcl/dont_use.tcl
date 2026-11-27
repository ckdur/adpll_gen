##############################################################################
## Cells the PDK excludes from synthesis (LibreLane SYNTH_EXCLUDED_CELL_FILE)
##############################################################################
# Sets DONT_USE_ARGS: "-dont_use <cell> ..." for dfflibmap and abc (glob patterns are allowed).
# The file is defined by the LibreLane config of the PDK, read the same way as in pnr.tcl.
# The LibreLane configs of the PDK (sky130/gf180mcu do not ship one)
# PDK names the installed folder while they are read (see pnr.tcl)
set flow_pdk $env(PDK)
if {[info exists PDK_NAME]} { set ::env(PDK) $PDK_NAME }
if {[file exists $env(PDK_ROOT)/$env(PDK)/libs.tech/librelane/config.tcl]} {
  source $env(PDK_ROOT)/$env(PDK)/libs.tech/librelane/config.tcl
}
if {[info exists ::env(STD_CELL_LIBRARY)] && [file exists $env(PDK_ROOT)/$env(PDK)/libs.tech/librelane/$::env(STD_CELL_LIBRARY)/config.tcl]} {
  source $env(PDK_ROOT)/$env(PDK)/libs.tech/librelane/$::env(STD_CELL_LIBRARY)/config.tcl
}
set ::env(PDK) $flow_pdk

set DONT_USE_ARGS ""
if {[info exists ::env(SYNTH_EXCLUDED_CELL_FILE)] && [file exists $::env(SYNTH_EXCLUDED_CELL_FILE)]} {
  set fp [open $::env(SYNTH_EXCLUDED_CELL_FILE)]
  # .gitignore style like LibreLane reads it: lines starting with # are comments
  set excluded [regexp -all -inline {\S+} [regsub -all -line {^\s*#.*$} [read $fp] ""]]
  close $fp
  foreach cell $excluded {
    append DONT_USE_ARGS "-dont_use $cell "
  }
  puts "Excluding cells from $::env(SYNTH_EXCLUDED_CELL_FILE): $excluded"
}
