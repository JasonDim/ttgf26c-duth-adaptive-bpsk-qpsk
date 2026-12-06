# All-corner STA audit: tt_um_adaptive_bpsk_qpsk

Netlist `/foss/designs/DUTh_TTGF26c_students/builds/adaptive-bpsk-qpsk-proposed/final/harden/runs/wokwi/final/nl/tt_um_adaptive_bpsk_qpsk.nl.v`, SDC `/foss/designs/DUTh_TTGF26c_students/builds/adaptive-bpsk-qpsk-proposed/final/harden/runs/wokwi/final/sdc/tt_um_adaptive_bpsk_qpsk.sdc` (LibreLane/TT generic constraints), propagated clocks, SPEF per RC corner.

Setup (max) worst slack ns [violating endpoints / endpoints] per path group:

| Corner | reg→reg | in→reg | reg→out | in→out | Hold worst | Hold TNS | DRV slew/cap/fanout | Unconstr. | Clk insertion min/max, skew |
|---|---|---|---|---|---|---|---|---|---|
| nom_tt_025C_3v30 | +25.74 [0/102] | +31.32 [0/30] | +33.81 [0/16] | +23.07 [0/12] | +0.96 | +0.00 | 0/1/1 | 0 | 1.03/1.18, 0.15 |
| min_tt_025C_3v30 | +26.08 [0/102] | +31.45 [0/30] | +33.93 [0/16] | +23.18 [0/12] | +0.95 | +0.00 | 0/1/1 | 0 | 1.01/1.16, 0.14 |
| max_tt_025C_3v30 | +25.33 [0/102] | +31.17 [0/30] | +33.66 [0/16] | +22.95 [0/12] | +0.97 | +0.00 | 0/1/1 | 0 | 1.05/1.20, 0.15 |
| nom_ss_125C_3v00 | +1.17 [0/102] | +22.72 [0/30] | +28.05 [0/16] | +16.43 [0/12] | +2.20 | +0.00 | 218/1/1 | 0 | 1.97/2.25, 0.28 |
| min_ss_125C_3v00 | +1.68 [0/102] | +22.97 [0/30] | +28.28 [0/16] | +16.63 [0/12] | +2.19 | +0.00 | 190/1/1 | 0 | 1.95/2.21, 0.27 |
| max_ss_125C_3v00 | +0.56 [0/102] | +22.43 [0/30] | +27.78 [0/16] | +16.21 [0/12] | +2.21 | +0.00 | 237/1/1 | 0 | 2.01/2.29, 0.29 |
| nom_ff_n40C_3v60 | +35.98 [0/102] | +34.95 [0/30] | +36.26 [0/16] | +25.91 [0/12] | +0.44 | +0.00 | 0/1/1 | 0 | 0.62/0.71, 0.09 |
| min_ff_n40C_3v60 | +36.19 [0/102] | +35.02 [0/30] | +36.33 [0/16] | +25.98 [0/12] | +0.44 | +0.00 | 0/1/1 | 0 | 0.61/0.70, 0.09 |
| max_ff_n40C_3v60 | +35.74 [0/102] | +34.86 [0/30] | +36.17 [0/16] | +25.83 [0/12] | +0.45 | +0.00 | 0/1/1 | 0 | 0.63/0.73, 0.10 |

Setup TNS (ns) per group, worst corner:

- reg2reg: +0.000
- in2reg: +0.000
- reg2out: +0.000
- in2out: +0.000

Critical paths (setup) at the worst corner per group:

- reg2reg: +0.555 ns @ max_ss_125C_3v00: `_2323_` → `_2358_`
- in2reg: +22.427 ns @ max_ss_125C_3v00: `ui_in[2]` → `_2296_`
- reg2out: +27.784 ns @ max_ss_125C_3v00: `_2379_` → `uo_out[4]`
- in2out: +16.208 ns @ max_ss_125C_3v00: `ui_in[7]` → `uo_out[4]`
