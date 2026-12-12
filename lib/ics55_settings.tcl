# icsprout55-openpdk (see lib/ics55.mk)
if { [info exists ::env(PDK_ROOT)]} {
  set PDK_ROOT $::env(PDK_ROOT)
} else {
  set PDK_ROOT "$::env(HOME)/Documents/SymbioticEDA/ics55/icsprout55-openpdk"
}

# The installed PDK folder in PDK_ROOT, when it is not named like the PDK of this flow
# (the scripts that source the LibreLane configs of the PDK use it, see pnr.tcl / dont_use.tcl)
set PDK_NAME "icsprout55"
set PDK $PDK_NAME

# Standard cell library (SCL in settings.mk)
if { [info exists ::env(STD_CELL_LIBRARY)] } {
  set SCL $::env(STD_CELL_LIBRARY)
} else {
  set SCL "ICsprout55_9TSVT_basic"
}

set ROOT_DIR $env(ROOT_DIR)
set SCL_DIR "${PDK_ROOT}/${PDK}/libs.ref/${SCL}"

if { [regexp {^ICsprout55_9T(S|H|L)VT_basic$} $SCL] } {
  # The liberty files are named without the "_basic", which comes after the corner
  set lib_base [regsub {_basic$} $SCL ""]
  set SCL_LIB "${SCL_DIR}/liberty/${lib_base}_tt_v1p2_25c_basic_nldm.lib"
  set SCL_LIB_BC "${SCL_DIR}/liberty/${lib_base}_ff_v1p32_-40c_basic_nldm.lib"
  set SCL_LIB_WC "${SCL_DIR}/liberty/${lib_base}_ss_v1p08_125c_basic_nldm.lib"
  # A single cell LEF / GDS pair, with the signal pins on MET1
  set SCL_LEF "${SCL_DIR}/lef/${SCL}.lef"
  set SCL_GDS "${SCL_DIR}/gds/${SCL}.gds"
  set libdbname "${SCL}"
  # The well bias pins (VNW / VPW) go to the supplies too (syn/tcl/netlist.tcl)
  set POWER_PINS {^(VDD|VNW)$}
  set GROUND_PINS {^(VSS|VPW)$}
} elseif { [regexp {^ics55t[79]$} $SCL] } {
  # Generated libraries (stdcell-gen): only VDD / VSS, the wells are tied by TAPCELL
  set SCL_LIB "${SCL_DIR}/liberty/${SCL}_tt_1p20v_25c.lib"
  set SCL_LIB_BC "${SCL_DIR}/liberty/${SCL}_ff_1p32v_m40c.lib"
  set SCL_LIB_WC "${SCL_DIR}/liberty/${SCL}_ss_1p08v_125c.lib"
  set SCL_LEF "${SCL_DIR}/lef/${SCL}.lef"
  set SCL_GDS "${SCL_DIR}/gds/${SCL}.gds"
  set libdbname "${SCL}"
  set POWER_PINS {^VDD$}
  set GROUND_PINS {^VSS$}
} else {
  error "Unknown standard cell library $SCL for ics55"
}

set LIB_PATHS "${SCL_DIR}/liberty"
set LIBS "${SCL_LIB}"
set LEFS "${PDK_ROOT}/${PDK}/libs.tech/librelane/N551P6M_ecos.lef ${SCL_LEF}"
set GDSS "${SCL_GDS}"
set CDLS "${SCL_DIR}/cdl/${SCL}.cdl"
set SPICES "${SCL_DIR}/spice/${SCL}.spice"

# TODO: Do the characterization of the lib
set LIBS_BC "${SCL_LIB_BC}"
set LIBS_WC "${SCL_LIB_WC}"

set RCX_RULES "${PDK_ROOT}/${PDK}/libs.tech/librelane/rcx/ics55_typ.rules"

set techname "${PDK}"
set techdbname "N551P6M_ecos"

####################################
## Cells declaration
####################################

if { [regexp {^ics55t[79]$} $SCL] } {
  # Generated libraries: site obssite (0.2 x cell height), cells named like ND3D1
  set techsite "obssite"
  set BUFCells [lmap x {0 1 2 3 4 6 8 12 16 20 24} {string cat BUFFD $x}]
  set INVCells [lmap x {0 1 2 3 4 6 8 12 16 20 24} {string cat INVD $x}]
  set FILLERCells [lmap x {1 2 4 8 16 32 64} {string cat FILL $x}]
  # TAPCELL ties the wells to VDD / VSS (the cells have no bulk contacts)
  set TAPCells [list TAPCELL]
  set DCAPCells {}
  set DIODECells [list ANTENNA]
} else {
  # The 9-track libraries: same cells in every Vt flavour, only the suffix changes
  regexp {^ICsprout55(_9T[A-Z]+)_basic$} $SCL -> sfx
  set techsite "SC9T_site"
  set BUFCells [lmap x {0P5 1 2 3 4 5 6 8 10 12 16 24} {string cat BUFX $x $sfx}]
  set INVCells [lmap x {0P5 1 2 3 4 5 6 8 10 12 16 24} {string cat INVX $x $sfx}]
  set FILLERCells [lmap x {1 2 4 8 16 32} {string cat FILL $x $sfx}]
  # TAPX1 ties the wells to VDD / VSS (TAPVNPWX1 brings them out for separate biasing)
  set TAPCells [list TAPX1${sfx}]
  set DCAPCells [lmap x {4 8 16 32} {string cat FILLCAP $x $sfx}]
  set DIODECells [list ANTENNAX1${sfx}]
}

# These libraries define DIODE_CELL, so the detailed routing repairs antennas (librelane defaults)
set ::env(DRT_ANTENNA_REPAIR_ITERS) 3
set ::env(DRT_ANTENNA_REPAIR_JUMPER_ONLY) 0
set ::env(GRT_ANTENNA_REPAIR_MARGIN) 10

proc make_routing {} {
  make_tracks MET1 -x_offset 0.0 -x_pitch 0.2 -y_offset 0.0 -y_pitch 0.2
  make_tracks MET2 -x_offset 0.0 -x_pitch 0.2 -y_offset 0.0 -y_pitch 0.2
  make_tracks MET3 -x_offset 0.0 -x_pitch 0.2 -y_offset 0.0 -y_pitch 0.2
  make_tracks MET4 -x_offset 0.0 -x_pitch 0.2 -y_offset 0.0 -y_pitch 0.2
  make_tracks MET5 -x_offset 0.0 -x_pitch 0.2 -y_offset 0.0 -y_pitch 0.2
  make_tracks T4M2 -x_offset 0.0 -x_pitch 0.8 -y_offset 0.0 -y_pitch 0.8
  make_tracks RDL  -x_offset 0.0 -x_pitch 5.0 -y_offset 0.0 -y_pitch 5.0
}

# Additional librelane-related stuff
set ::env(PDN_ENABLE_RAILS) 1
set ::env(PDN_ENABLE_PINS) 1
set ::env(PDN_EXTEND_TO) "boundary"
set ::env(PDN_CORE_RING_ALLOW_OUT_OF_DIE) 1
set ::env(PDN_CORE_RING_CONNECT_TO_PADS) 0
set ::env(PDN_ENABLE_GLOBAL_CONNECTIONS) 1
set ::env(PL_SKIP_INITIAL_PLACEMENT) 0
set ::env(PL_WIRE_LENGTH_COEF) 0.25
set ::env(PL_MAX_DISPLACEMENT_X) 500
set ::env(PL_MAX_DISPLACEMENT_Y) 100
set ::env(GRT_ADJUSTMENT) 0.3
set ::env(SET_RC_VERBOSE) 0
set ::env(CLOCK_NET) "REF"
set ::env(CTS_DISTANCE_BETWEEN_BUFFERS) 0
set ::env(CTS_CLK_MAX_WIRE_LENGTH) 0
set ::env(DRT_THREADS) 1
set ::env(DRT_SAVE_SNAPSHOTS) 0
set ::env(DRT_OPT_ITERS) 64
set ::env(RCX_MERGE_VIA_WIRE_RES) 1
