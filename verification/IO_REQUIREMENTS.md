# External I/O timing requirements: tt_um_adaptive_bpsk_qpsk (clock period 50 ns)

Setup req = how long before the capturing rising clk edge (at the tile pin) the input must be stable; hold req = how long after (negative = may change before the edge). Values are worst over 9 corners; also shown for TT.

| Input | Setup req worst (ns) [corner] | Setup req TT (ns) | Hold req worst (ns) | Setup endpoint |
|---|---|---|---|---|
| ena | unconnected / no register path | | | |
| rst_n | 19.98 [max_ss_125C_3v00] | 9.97 | -1.39 | _2327_/RN |
| ui_in[0] | 3.90 [max_ss_125C_3v00] | 1.93 | 0.16 | _2288_/D |
| ui_in[1] | 3.89 [max_ss_125C_3v00] | 1.94 | 0.11 | _2287_/D |
| ui_in[2] | 17.57 [max_ss_125C_3v00] | 8.83 | -0.37 | _2296_/D |
| ui_in[3] | 17.37 [max_ss_125C_3v00] | 8.72 | -0.34 | _2296_/D |
| ui_in[4] | 5.81 [max_ss_125C_3v00] | 2.93 | -0.06 | _2288_/D |
| ui_in[5] | 9.68 [max_ss_125C_3v00] | 5.04 | 0.01 | _2310_/D |
| ui_in[6] | 8.05 [max_ss_125C_3v00] | 4.22 | 0.55 | _2310_/D |
| ui_in[7] | 23.79 [max_ss_125C_3v00] | 17.05 | -1.60 | uo_out[4] |
| uio_in[0] | unconnected / no register path | | | |
| uio_in[1] | unconnected / no register path | | | |
| uio_in[2] | unconnected / no register path | | | |
| uio_in[3] | unconnected / no register path | | | |
| uio_in[4] | unconnected / no register path | | | |
| uio_in[5] | unconnected / no register path | | | |
| uio_in[6] | unconnected / no register path | | | |
| uio_in[7] | unconnected / no register path | | | |

| Output | clk→out max (ns, worst corner) | clk→out min (ns, best corner) |
|---|---|---|
| uio_oe[0] | comb./none |  |
| uio_oe[1] | comb./none |  |
| uio_oe[2] | comb./none |  |
| uio_oe[3] | comb./none |  |
| uio_oe[4] | comb./none |  |
| uio_oe[5] | comb./none |  |
| uio_oe[6] | comb./none |  |
| uio_oe[7] | comb./none |  |
| uio_out[0] | 12.29 | 1.61 |
| uio_out[1] | 12.37 | 1.62 |
| uio_out[2] | 12.47 | 1.66 |
| uio_out[3] | 12.63 | 1.70 |
| uio_out[4] | 12.60 | 1.70 |
| uio_out[5] | 12.41 | 1.65 |
| uio_out[6] | 12.29 | 1.73 |
| uio_out[7] | 12.12 | 1.73 |
| uo_out[0] | 8.06 | 1.49 |
| uo_out[1] | 8.03 | 1.48 |
| uo_out[2] | 8.30 | 1.53 |
| uo_out[3] | 9.10 | 1.75 |
| uo_out[4] | 13.79 | 1.57 |
| uo_out[5] | 12.81 | 1.64 |
| uo_out[6] | 12.32 | 1.51 |
| uo_out[7] | 11.87 | 1.68 |
