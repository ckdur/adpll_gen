if { [info exists ::env(PDK_ROOT)]} {
  set PDK_ROOT $::env(PDK_ROOT)
} else {
  set PDK_ROOT "/opt/ext/OpenPDKs"
}

set SCL gf180mcu_fd_sc_mcu7t5v0
set SC "${PDK_ROOT}/gf180mcuD/libs.ref/${SCL}"

set LIB_PATHS "${SC}/lib"
set LIBS "${SC}/lib/gf180mcu_fd_sc_mcu7t5v0__tt_025C_5v00.lib"
set LEFS "${SC}/techlef/gf180mcu_fd_sc_mcu7t5v0__nom.tlef ${SC}/lef/gf180mcu_fd_sc_mcu7t5v0.lef"
set GDSS "${SC}/gds/gf180mcu_fd_sc_mcu7t5v0.gds"
set CDLS "${SC}/cdl/gf180mcu_fd_sc_mcu7t5v0.cdl"
set SPICES "${SC}/spice/gf180mcu_fd_sc_mcu7t5v0.spice"

set LIBS_BC "${SC}/lib/gf180mcu_fd_sc_mcu7t5v0__ff_n40C_5v50.lib"
set LIBS_WC "${SC}/lib/gf180mcu_fd_sc_mcu7t5v0__ss_125C_4v50.lib"

set RCX_RULES "${PDK_ROOT}/gf180mcuD/libs.tech/openlane/rules.openrcx.gf180mcuD.nom"

# Supply and well pins of the standard cells (gf180 is triple-well), see syn/tcl/netlist.tcl
set POWER_PINS {^(VDD|VNW)$}
set GROUND_PINS {^(VSS|VPW)$}

set techsite "GF018hv5v_mcu_sc7"
set techname "gf180mcuD"

set BUFCells [list gf180mcu_fd_sc_mcu7t5v0__buf_1 gf180mcu_fd_sc_mcu7t5v0__buf_2 gf180mcu_fd_sc_mcu7t5v0__buf_4 gf180mcu_fd_sc_mcu7t5v0__buf_8]
set INVCells [list gf180mcu_fd_sc_mcu7t5v0__inv_1 gf180mcu_fd_sc_mcu7t5v0__inv_2 gf180mcu_fd_sc_mcu7t5v0__inv_4 gf180mcu_fd_sc_mcu7t5v0__inv_8]
set FILLERCells [list gf180mcu_fd_sc_mcu7t5v0__fill_1 gf180mcu_fd_sc_mcu7t5v0__fill_2 gf180mcu_fd_sc_mcu7t5v0__fill_4 gf180mcu_fd_sc_mcu7t5v0__fill_8 gf180mcu_fd_sc_mcu7t5v0__fill_16 gf180mcu_fd_sc_mcu7t5v0__fill_32]
set TAPCells [list ]
set DCAPCells [list gf180mcu_fd_sc_mcu7t5v0__fillcap_4 gf180mcu_fd_sc_mcu7t5v0__fillcap_8 gf180mcu_fd_sc_mcu7t5v0__fillcap_16]
set DIODECells [list gf180mcu_fd_sc_mcu7t5v0__antenna]

proc make_routing {} {
  make_tracks Metal1 -x_offset 0.0 -x_pitch 0.56 -y_offset 0.0 -y_pitch 0.56
  make_tracks Metal2 -x_offset 0.0 -x_pitch 0.56 -y_offset 0.0 -y_pitch 0.56
  make_tracks Metal3 -x_offset 0.0 -x_pitch 0.56 -y_offset 0.0 -y_pitch 0.56
  make_tracks Metal4 -x_offset 0.0 -x_pitch 0.56 -y_offset 0.0 -y_pitch 0.56
  make_tracks Metal5 -x_offset 0.0 -x_pitch 0.90 -y_offset 0.0 -y_pitch 0.90
}
