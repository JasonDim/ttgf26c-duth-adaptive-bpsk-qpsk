# Authors and attribution

## Original student designers and authors
**Adaptive BPSK/QPSK Modulator with RRC Pulse Shaping** (`tt_um_adaptive_bpsk_qpsk`) was originally designed and developed by students of the
Integrated Circuit Design course at the Democritus University of Thrace (DUTh), Greece:

- Fani Tsompani

Source of the names: info.yaml and README: "Fani Tsompani".

GitHub accounts of the original authors (taken from the original repository and its commit history):
- [@fanitsob](https://github.com/fanitsob): repository owner and author of the original design commits

## Original repository
- Original repository: **[fanitsob/adaptive-bpsk-qpsk-tinytapeout](https://github.com/fanitsob/adaptive-bpsk-qpsk-tinytapeout)** (owner: [@fanitsob](https://github.com/fanitsob))
- Original commit that this adaptation is based on: `f0c31c7dacb1f9ccfcd35f8013418bcc73e3b16c`
- Original contribution: Adaptive BPSK/QPSK modulator with error monitoring, adaptive controller, two-channel RRC pulse shaping, symbol buffering and stream scheduling (nine SystemVerilog modules), unit and regression testbenches, BER/Monte-Carlo analysis scripts and the final technical report.

The original design, RTL, testbenches, documentation and all intellectual contributions belong to the credited student
authors. The complete original Git history, with the students' genuine commit authorship, is preserved in this repository.
The original repository was created from the Tiny Tapeout template; template commits by its authors (Tiny Tapeout)
are part of the preserved history where present.

## GF180MCU / TTGF26c adaptation
- GF180MCU (`gf180mcuD`) technology migration for the Tiny Tapeout TTGF26c shuttle, physical implementation (LibreLane),
  timing closure and verification: **Iason Dimopoulos**, DUTh-FET Lab, Democritus University of Thrace (DUTh).
- The student RTL was preserved without functional modifications (byte-identical to the original commit).
- Final operating frequency: **20 MHz**; one 1x1 GF180 tile. Local sign-off status: **GO**.

## Institutional context
DUTh-FET Lab, Democritus University of Thrace (DUTh), Greece: Integrated Circuit Design course,
IEEE-sponsored open-silicon educational fabrication programme (Tiny Tapeout TTGF26c).

## Licence and modifications
The original project is licensed under the Apache License 2.0 (see `LICENSE`, unchanged). All original copyright and
licence notices are preserved. In accordance with Apache-2.0 section 4(b), the following files were modified (or added)
by Iason Dimopoulos for the GF180MCU/TTGF26c adaptation (commit `1776450`; see the Git history for details):

- `.github/workflows/docs.yaml`
- `.github/workflows/fpga.yaml`
- `.github/workflows/gds.yaml`
- `.github/workflows/test.yaml`
- `.gitignore`
- `README.md`
- `docs/info.md`
- `info.yaml`
- `src/config.json`
- `test/Makefile`
- `test/requirements.txt`
- `test/tb.v`
- `test/tb_rrc_symbol_buffer.sv`
- `test/test.py`
- `AUTHORS.md`, the attribution section of `README.md`, `verification/` (publication documentation)
