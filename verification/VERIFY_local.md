# Verification: adaptive-bpsk-qpsk-tinytapeout

- upstream commit: `f0c31c7dacb1f9ccfcd35f8013418bcc73e3b16c`
- migration commit: `5ea701e3955965d5c286b2d88e2fc5b7a18381ab` (branch ttgf26c-migration)
- flow: LibreLane 3.0.14, PDK gf180mcuD 54435919abffb937387ec956209f9cf5fd2dfbee (harden/GL), precheck PDK e8daeda7, tt-support-tools 53ac72e
- RTL changes vs upstream: none (byte-identical)

| Step | Result |
|---|---|
| Harden (synth→PnR→signoff, GDS/LEF) | PASS |
| RTL cocotb | PASS — RESULT: PASS  testcases=1 failures=0  (/foss/designs/DUTh_TT |
| Gate-level cocotb (GF180 cells) | PASS — RESULT: PASS  testcases=1 failures=0  (/foss/designs/DUTh_TT |
| Standalone SV testbenches | PASS — 12 pass / 0 fail |
| Official precheck | PASS — PRECHECK exit=0 testcases=13 failures=0  (/foss/designs/DUTh_TTGF26c_students/builds/adaptive-bpsk-qpsk-proposed/final/precheck/precheck/reports/results.md) |
| Docs check + datasheet PDF (typst 0.13.1) | PASS |

## Physical / timing

| Metric | Value |
|---|---|
| stdcell_count (excl. fill/tap/endcap via synth) | 1891 |
| synth_cell_count | 1891 |
| stdcell_area_um2 | 42183 |
| die_bbox | 0.0 0.0 346.64 160.72 |
| utilization_stdcell | 0.811726 |
| setup_ws_worst_ns | 0.5550973171570873 |
| setup_tns_worst_ns | 0 |
| hold_ws_worst_ns | 0.4363826090663701 |
| hold_tns_worst_ns | 0 |
| setup_vio_count | 0 |
| hold_vio_count | 0 |
| setup_r2r_ws_worst_ns | 0.555097 |
| max_slew_vio | 237 |
| max_cap_vio | 1 |
| max_fanout_vio | 1 |
| route_drc_errors | 0 |
| route_wirelength_um | 55325 |
| magic_drc_errors | 0 |
| klayout_drc_errors | n/a |
| lvs_errors | 0 |
| lvs_unmatched | 0 |
| antenna_violating_nets | 0 |
| antenna_violating_pins | 0 |
| illegal_overlaps | 0 |
| xor_diff | n/a |
| lint_errors | 0 |
| lint_warnings | 5 |
| inferred_latches | 0 |
| power_total_W | 0.01147332601249218 |
| setup_ws[max_ff_n40C_3v60] | 25.83403075695341 |
| hold_ws[max_ff_n40C_3v60] | 0.4448821437163762 |
| setup_ws[max_ss_125C_3v00] | 0.5550973171570873 |
| hold_ws[max_ss_125C_3v00] | 2.21224200775402 |
| setup_ws[max_tt_025C_3v30] | 22.947425942293492 |
| hold_ws[max_tt_025C_3v30] | 0.9663026208258527 |
| setup_ws[min_ff_n40C_3v60] | 25.97566857354878 |
| hold_ws[min_ff_n40C_3v60] | 0.4363826090663701 |
| setup_ws[min_ss_125C_3v00] | 1.6783623854652263 |
| hold_ws[min_ss_125C_3v00] | 2.1852860139983585 |
| setup_ws[min_tt_025C_3v30] | 23.177739494819644 |
| hold_ws[min_tt_025C_3v30] | 0.952029038106075 |
| setup_ws[nom_ff_n40C_3v60] | 25.910147649674443 |
| hold_ws[nom_ff_n40C_3v60] | 0.4401387157095119 |
| setup_ws[nom_ss_125C_3v00] | 1.1661996143307147 |
| hold_ws[nom_ss_125C_3v00] | 2.1971241004001354 |
| setup_ws[nom_tt_025C_3v30] | 23.072779895281542 |
| hold_ws[nom_tt_025C_3v30] | 0.9583530906778012 |

Artifacts: `/foss/designs/DUTh_TTGF26c_students/builds/adaptive-bpsk-qpsk-proposed/final/harden/tt_submission/`
    a2658299b72b753873cad222beacb0d1b0fab4b64af89d4f548b48bd4293f43c  tt_um_adaptive_bpsk_qpsk.gds
    7a384b0673a4c6685449c09131e1f79adff1f3c6f87610f9ab77cedd646d50e8  tt_um_adaptive_bpsk_qpsk.lef
    ff0c474047681d604a636e4b05eb80a172f1f02ffdab8c2177267f4c2ab2acf6  tt_um_adaptive_bpsk_qpsk.v

## Timing classification

| Item | Result |
|---|---|
| Official TT flow acceptance (setup gate = TT corners, hold = all) | PASS |
| Typical-corner (TT) setup closure @ 20.000 MHz | PASS (WNS +22.95 ns) |
| All-corner setup closure (TT/SS/FF x nom/min/max) | PASS (worst +0.56 ns) |
| All-corner hold closure | PASS (worst +0.44 ns) |
| Estimated max frequency at TT / at all corners (from WNS) | 37.0 MHz / 20.2 MHz |
| Electrical DRV warnings (max slew / cap / fanout) | 237 / 1 / 1 |

| Corner | Setup WS (ns) | Hold WS (ns) |
|---|---|---|
| max_ff_n40C_3v60 | +25.83 | +0.44 |
| max_ss_125C_3v00 | +0.56 | +2.21 |
| max_tt_025C_3v30 | +22.95 | +0.97 |
| min_ff_n40C_3v60 | +25.98 | +0.44 |
| min_ss_125C_3v00 | +1.68 | +2.19 |
| min_tt_025C_3v30 | +23.18 | +0.95 |
| nom_ff_n40C_3v60 | +25.91 | +0.44 |
| nom_ss_125C_3v00 | +1.17 | +2.20 |
| nom_tt_025C_3v30 | +23.07 | +0.96 |

## Timing classification

| Item | Result |
|---|---|
| Official TT flow acceptance (setup gate = TT corners, hold = all) | PASS |
| Typical-corner (TT) setup closure @ 20.000 MHz | PASS (WNS +22.95 ns) |
| All-corner setup closure (TT/SS/FF x nom/min/max) | PASS (worst +0.56 ns) |
| All-corner hold closure | PASS (worst +0.44 ns) |
| Estimated max frequency at TT / at all corners (from WNS) | 37.0 MHz / 20.2 MHz |
| Electrical DRV warnings (max slew / cap / fanout) | 237 / 1 / 1 |

| Corner | Setup WS (ns) | Hold WS (ns) |
|---|---|---|
| max_ff_n40C_3v60 | +25.83 | +0.44 |
| max_ss_125C_3v00 | +0.56 | +2.21 |
| max_tt_025C_3v30 | +22.95 | +0.97 |
| min_ff_n40C_3v60 | +25.98 | +0.44 |
| min_ss_125C_3v00 | +1.68 | +2.19 |
| min_tt_025C_3v30 | +23.18 | +0.95 |
| nom_ff_n40C_3v60 | +25.91 | +0.44 |
| nom_ss_125C_3v00 | +1.17 | +2.20 |
| nom_tt_025C_3v30 | +23.07 | +0.96 |
