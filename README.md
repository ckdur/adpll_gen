# adpll_gen

An all-digital PLL (ADPLL) generator. The PLL is written in Verilog (`src/`) on top of a small set of technology
cells (`PLL_CELL_*`), so it ports to a new technology by mapping those cells. The flow synthesizes it with yosys, turns
the netlists into SPICE with OpenROAD, characterizes the analog blocks (delay lines, injection, symmetric mux, DCO) in
ngspice, and converts those results into Verilog delay models for fast digital simulations of the whole PLL. It also
estimates the DCO phase noise (ISF method), picks a design target (f_OUT = N × f_REF and loop gains), writes a design
report (Jupyter notebook), and runs place and route, GDS, KLayout DRC and LVS (ics55).

## Supported technologies

| PDK (`PDK=`) | Node | Standard cells (`SCL=`) |
|---|---|---|
| `ics55` | 55 nm, 1.2 V | `ICsprout55_9TSVT_basic` (default), `ICsprout55_9THVT_basic`, `ICsprout55_9TLVT_basic`, and the stdcell-gen libraries `ics55t9`, `ics55t7` |
| `ihp-sg13g2`, `ihp-sg13cmos5l` | 130 nm, 1.2 V | default |
| `sky130A` | 130 nm, 1.8 V | `sky130_fd_sc_hd` |
| `gf180mcuD` | 180 nm, 5 V | `gf180mcu_fd_sc_mcu7t5v0` |

Results for every technology are in [`docs/technology_comparison.md`](docs/technology_comparison.md). On ics55 only
the SVT library has a tuning curve whose fine range covers the mid step (coverage > 1). All ics55 libraries lock
without glitches. The ics55 SVT, LVT, `ics55t7` and `ics55t9` builds pass block-level DRC and LVS.

## Requirements

- `make`, `git`, and either the tools installed natively (yosys, OpenROAD, OpenSTA, ngspice, iverilog, KLayout) or
  docker with the image `factory.symbioticeda.com/asic-all:dev`. Tools missing locally run in the image
  automatically (force with `USE_DOCKER=1` or `0`). The IHP PDKs only exist inside the image.
- Python 3 with `requirements.txt` (numpy, scipy, matplotlib, pandas) for the post-processing and the report.
- A PDK. ics55 uses icsprout55-openpdk (this repository is also its submodule, so `PDK_ROOT` is found by itself).

## Quick start

```sh
make PDK=ics55                                  # syn -> pnr -> signoff (GDS, KLayout DRC and LVS)
make PDK=ics55 SCL=ics55t9                      # same, with another standard cell library
make -C sim PDK=ics55 report                    # characterization, noise, RTL tests, design report
make -C sim compare                             # table of every technology with a report
```

Single steps: `make -C sim PDK=ics55 test_fine_delay`, `test_dco_noise`, `test_pll_digital`, `test_pll_digital_inj`,
`pll_target`. Outputs go to `syn/`, `pnr/`, `sim/` and `signoff/` under `outputs/<PDK>` (or `<PDK>-<SCL>` for a
non-default library). The design report is `sim/outputs/<PDK>/report/pll_design.html`.

Useful knobs:

- `DOCKER_CPUSET=0-3` confines every tool container to those CPUs. Add `NGSPICE_THREADS=1 ISF_JOBS=4` to keep a whole
  run within 4 cores. The ISF noise run is the long one (about an hour on 10 cores).
- `DRC_CHIP_LEVEL` (default `off`) and `DRC_DENSITY` (default `false`) skip the full-chip DRC rules (seal ring, chip
  edge, density) because this is a block. For a full-chip check: `make DRC_CHIP_LEVEL=on DRC_DENSITY=true`.
- `PLL_F_REF`, `PLL_FCW`, `PLL_KP`, `PLL_KI` fix the design target in `lib/<PDK>.mk` instead of the automatic one.

## Layout

- `src/`: RTL, testbenches, per-PDK cell maps (`pll_cells_*.v`), design notebook and Python post-processing.
- `syn/`, `pnr/`, `signoff/`: yosys, OpenROAD and KLayout flows. `sim/`: ngspice and iverilog targets.
- `lib/<PDK>.mk`, `lib/<PDK>_settings.tcl`: everything specific to a PDK. `settings.mk`: shared options and tools.
- `docs/`: technology comparison.

[`CLAUDE.md`](CLAUDE.md) has the details: porting a new technology, the analog flow, the injection and phase
detector, and the known pitfalls of the Makefiles.

## Known limitations

- `test_pll_rcx` (post-layout ngspice) needs Calibre extraction outputs. The OpenRCX SPEF and SDF from PnR are available.
- ics55 fine/mid coverage is below 1 for HVT, LVT, `ics55t9` and `ics55t7`. HVT free-running shows a large slow limit
  cycle for that reason (the injected loop is fine).

## License

Apache 2.0, see [`LICENSE`](LICENSE).
