# GlobalFoundries GF180MCU D variant (open PDK): 5 V core (gf180mcu_fd_sc_mcu7t5v0), BSIM4 level 54 (sm141064)
# Only GF180 flavor kept: variants A-C are incomplete in the PDK. The ISF phase noise in the outputs was
# transplanted from an earlier, identical gf180mcuC run before C was dropped (same decks and cell models).
# Electrically identical to gf180mcuC in this image (same sm141064/design.ngspice models, same liberty/LEF/CDL/
# SPICE/Verilog of the standard cells): only the metal stack views (GDS/MAG) and the tool data differ (see CLAUDE.md)
# Only exists inside the docker image (like the IHP ones): fall back to its PDK_ROOT when it is not local
PDK_ROOT?=$(if $(wildcard /opt/ext/OpenPDKs/gf180mcuD),/opt/ext/OpenPDKs,/usr/local/share/OpenPDKs)

# Standard cell library
SCL?=gf180mcu_fd_sc_mcu7t5v0
SCL_DIR=$(PDK_ROOT)/$(PDK)/libs.ref/$(SCL)

define PDK_MODELS_INC
.INCLUDE "$(PDK_ROOT)/$(PDK)/libs.tech/ngspice/design.ngspice"
.LIB "$(PDK_ROOT)/$(PDK)/libs.tech/ngspice/sm141064.ngspice" typical
.INCLUDE "$(SCL_DIR)/spice/$(SCL).spice"
.PARAM lvdd=5.0
* Load used by the testbenches (same mapping as in pll_cells_gf180mcuD.v)
.SUBCKT PLL_CELL_BUFFX0 VDD VSS I Z
Ximpl I Z VDD VNW VPW VSS gf180mcu_fd_sc_mcu7t5v0__buf_1
.ENDS
endef

define PDK_SPICEINIT
set num_threads=$(NGSPICE_THREADS)
endef

# The gf180 MC devices (nfet_05v0/pfet_05v0) are deterministic by default
# (design.ngspice sets sw_stat_global=0 and sw_stat_mismatch=0), so no other switch is needed

CELLS_SRC=$(SCL_DIR)/verilog/primitives.v $(SCL_DIR)/verilog/$(SCL).v
CELLS_ADD_DEF=-D FUNCTIONAL=1 -D UNIT_DELAY=\#1

# Design target (from pll_target, see CLAUDE.md porting): slow cells (tuning range 0.108 - 0.330 GHz)
# need a reference below the default: 49.8e6 gives N = 4, f_OUT = 0.1992 GHz, beta_p ~ 0.5 % T.
# The reference is detuned from 50e6 on purpose. In test_pll_digital the frequency-lock counter needs
# LOCK_LIMIT (64) REF cycles without a captured-count error before LOCKED. The hunt dithers around the
# target when the nearest DCO codes are at the wrong distance of T_OUT/N (= T_REF here): each code change
# of the delay lines kicks the ring phase by ~7 code steps (~0.23 ns, the mux transition glitch), and the
# settled codes (T = 4.979/5.008 ns) re-approach the counter boundary in 56 REF (fast side) / 7 REF (slow
# side), so cnt_done never got past 9. With f_OUT/N = T_REF/4 = 5.02 ns the nearest fast-side code sits
# 12 ps below the target and re-approaches in ~99 REF: the loop locks in a few hundred REF cycles and
# LOCKED holds (both test_pll_digital and _inj PASS). Every alternative design point that was swept
# (f_REF 49.8/49.92 MHz with N=4, and N=3/5 at 50 MHz) locks; exactly 50 MHz with N=4 is the only failure
PLL_F_REF?=49.8e6
PLL_FCW?=2

ISF_NPHASE?=64
ISF_NPER?=2
ISF_TMAX?=5p
ISF_DQ?=200e-18

PDK_FILE?=none
PDK_KLAYOUT_TECHFILE?=$(PDK_ROOT)/$(PDK)/libs.tech/klayout/tech/gf180mcu.lyt
PDK_KLAYOUT_MAPFILE?=$(PDK_ROOT)/$(PDK)/libs.tech/klayout/tech/gf180mcu.map
