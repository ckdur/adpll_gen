# ICsprout 55 nm (ics55): 1.2 V, BSIM4 (HSPICE-format libraries)
# The open PDK is icsprout55-openpdk (ICS55 v2, public 9-track libraries). PDK_ROOT is its folder
# and PDK_DIR the installed PDK in it ("bash install.sh" there). When this repository is its
# submodule (icsprout55-openpdk/adpll_gen), it is found by itself.
ifeq ($(origin PDK_ROOT),undefined)
ifneq ($(wildcard $(ROOT_DIR)/../icsprout55/libs.tech),)
PDK_ROOT=$(abspath $(ROOT_DIR)/..)
else
PDK_ROOT=$(HOME)/Documents/SymbioticEDA/ics55/icsprout55-openpdk
endif
endif
PDK_DIR=$(PDK_ROOT)/icsprout55
# Standard cell library: SCL (settings.mk), the vendor 9-track libraries (SVT, HVT, LVT: the same cells, only the
# threshold of the devices changes).
SCL_DIR=$(PDK_DIR)/libs.ref/$(SCL)

ifneq ($(filter $(SCL),ICsprout55_9TSVT_basic ICsprout55_9THVT_basic ICsprout55_9TLVT_basic),)
SCL_VT=$(patsubst ICsprout55_9T%_basic,9T%,$(SCL))
PLL_CELLS_V=$(ROOT_DIR)/src/pll_cells_$(SCL).v
# Every cell has the well bias pins VNW / VPW, tied to the supplies here
SCL_SPICE=$(SCL_DIR)/spice/$(SCL).spice
SCL_BUFFX0=Ximpl I VDD VSS Z VDD VSS BUFX0P5_$(SCL_VT)
# A single cell LEF / GDS pair, with the signal pins on MET1
SCL_LEF=$(SCL_DIR)/lef/$(SCL).lef
SCL_GDS=$(SCL_DIR)/gds/$(SCL).gds
else ifneq ($(filter $(SCL),ics55t9 ics55t7),)
# Generated libraries (stdcell-gen): TSMC-style names, only VDD / VSS pins, SVT devices
PLL_CELLS_V=$(ROOT_DIR)/src/pll_cells_$(SCL).v
SCL_SPICE=$(SCL_DIR)/spice/$(SCL).spice
SCL_BUFFX0=Ximpl I VDD VSS Z BUFFD0
SCL_LEF=$(SCL_DIR)/lef/$(SCL).lef
SCL_GDS=$(SCL_DIR)/gds/$(SCL).gds
ifeq ($(SCL),ics55t9)
# 38 % utilization instead of 40 % (settings.mk): the default placement makes TritonRoute leave a
# same-net M2 loop with a dense line end (DRC M2_S_5, a router miss, not a library or PDK defect)
PR=0.38
endif
else
$(error Unknown standard cell library SCL=$(SCL) for $(PDK))
endif

define PDK_MODELS_INC
.LIB "$(PDK_DIR)/libs.tech/ngspice/ICsprout_55LLULP1225_V1p1_hsp.lib" tt_mos
.INCLUDE "$(SCL_SPICE)"
.PARAM lvdd=1.2
* Load used by the testbenches (same mapping as in $(notdir $(PLL_CELLS_V)))
.SUBCKT PLL_CELL_BUFFX0 VDD VSS I Z
$(SCL_BUFFX0)
.ENDS
endef

define PDK_SPICEINIT
set ngbehavior=hsa
set num_threads=$(NGSPICE_THREADS)
endef

# Gate-level models (post-synthesis simulations). "functional" removes the specify delays
CELLS_SRC=$(SCL_DIR)/verilog/$(SCL).v
CELLS_ADD_DEF=-D functional=1

# Design target (src/pll_target.py): the reference design of the repository, 1 GHz
# HVT is ~2.5x slower (tuning 0.4-0.8 GHz): no fixed reference design, pll_target chooses N and the gains.
# 60 MHz: 0.78 GHz locks and passes the glitch check; 45-55 MHz (0.77 GHz) do not lock (frequency-lock limit cycle),
# 40-50 MHz with N chosen at 0.72 GHz neither, and 50 MHz (0.8 GHz, top of the band) glitches with injection.
ifeq ($(SCL),ICsprout55_9THVT_basic)
PLL_F_REF?=60e6
else
PLL_FCW?=8
PLL_KP?=3967
PLL_KI?=257
endif

#PDK_FILE ?= $(PDK_DIR)/libs.tech/magic/ics55.magicrc
PDK_FILE?=none
PDK_KLAYOUT_TECHFILE?=$(PDK_DIR)/libs.tech/klayout/tech/ics55.lyt
PDK_KLAYOUT_MAPFILE?=$(PDK_DIR)/libs.tech/klayout/tech/ics55.map
LEFS?=$(PDK_DIR)/libs.tech/librelane/N551P6M_ecos.lef $(SCL_LEF)
GDSS?=$(SCL_GDS)
# Cell netlists for the LVS schematic (pnr writes only the top subcircuit)
CDLS?=$(SCL_DIR)/cdl/$(SCL).cdl
