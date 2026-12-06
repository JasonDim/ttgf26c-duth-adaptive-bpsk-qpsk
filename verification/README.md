# Verification summary: Adaptive BPSK/QPSK Modulator with RRC Pulse Shaping (`tt_um_adaptive_bpsk_qpsk`)

GF180MCU (`gf180mcuD`, `gf180mcu_fd_sc_mcu7t5v0`), Tiny Tapeout TTGF26c, 1x1 tile, **20 MHz**.
Local sign-off (DUTh-FET Lab, 2026-12-07): **GO**. Verified design commit: `1776450104026dc63a6ac9c25eb745af5eb53e4d`
(this publication commit adds documentation only).

| Check | Result |
|---|---|
| RTL vs original student RTL | byte-identical (no functional modification) |
| Synthesis / place & route (LibreLane 3.0.14, as used by `tt-gds-action@ttgf26c`) | PASS: 1457 logic cells, 81 % utilisation |
| Setup timing, all 9 corners (TT/SS/FF × nom/min/max RC) | worst +0.56 ns (reg→reg +0.56 ns, in→reg +22.43 ns, reg→out +27.78 ns, in→out +16.21 ns) |
| Hold timing, all corners | worst +0.44 ns |
| DRC / LVS / antenna | clean (route DRC 0, Magic DRC 0, LVS 0, antenna 0) |
| Official Tiny Tapeout precheck (local) | 13/13 PASS (incl. GF180 KLayout DRC) |
| RTL simulation (student cocotb tests) | PASS |
| Gate-level simulation (GF180 cells) | PASS |
| Formal equivalence RTL ↔ final netlist (Yosys) | proven 128/128 |
| Datasheet | [datasheet.pdf](datasheet.pdf) |

Files: `STA_AUDIT.md` (path groups per corner, DRV, clock skew), `IO_REQUIREMENTS.md` (external setup/hold per pin),
`precheck_results.md`, `*_results.xml` (cocotb), `supplemental_tests/` (focused sign-off tests, where used),
`VERIFY_local.md` (local run record; paths refer to the verification workstation).

Official GitHub Actions results for the published commit are shown in the repository's **Actions** tab.

**Operating conditions:** Operating frequency 20 MHz (reduced from the original 50 MHz so that timing closes at all GF180 corners); maximum input rate 2.5 Msym/s, unchanged in clock cycles.
