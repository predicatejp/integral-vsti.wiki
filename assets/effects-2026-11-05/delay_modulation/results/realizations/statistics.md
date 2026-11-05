# DM06 対応比較

48 kHz / 256 frames / f64 stereo、10 blocks、seed 2026110506。MXCSR=0x1f80（FTZ/DAZ off）。時間差はcandidate−reference。

| Reference | Candidate | Mean before ns | SD before | Mean after ns | SD after | Difference ns | Difference SD | 95% CI | t(9) | p | Holm p | Ratio |
|---|---|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|
| delay-fixed-lagrange3 | delay-fixed-lagrange3-direct | 2.6007 | 0.0158 | 1.5447 | 0.0142 | -1.0560 | 0.0241 | [-1.0732, -1.0388] | -138.5759 | 2.7e-16 | 4.05e-15 | 0.59395 |
| delay-fixed-allpass1 | delay-fixed-allpass1-normalized | 1.7654 | 0.0540 | 1.7621 | 0.0382 | -0.0033 | 0.0438 | [-0.0346, 0.0281] | -0.2353 | 0.819 | 0.819 | 0.99815 |
| delay-fixed-allpass1 | delay-fixed-allpass1-zero | 1.7654 | 0.0540 | 1.7896 | 0.0177 | 0.0242 | 0.0603 | [-0.0189, 0.0673] | 1.2713 | 0.235 | 0.471 | 1.01372 |
| delay-fixed-allpass1 | delay-fixed-allpass1-normalized-zero | 1.7654 | 0.0540 | 1.8172 | 0.0165 | 0.0518 | 0.0578 | [0.0104, 0.0931] | 2.8334 | 0.0196 | 0.0588 | 1.02933 |
| delay-fixed-allpass1-zero | delay-fixed-allpass1-normalized-zero | 1.7896 | 0.0177 | 1.8172 | 0.0165 | 0.0276 | 0.0263 | [0.0087, 0.0464] | 3.3090 | 0.0091 | 0.0364 | 1.01540 |
| chorus2-lagrange3 | chorus2-lagrange3-direct | 19.8082 | 0.2708 | 21.7744 | 0.0507 | 1.9662 | 0.2575 | [1.7820, 2.1504] | 24.1481 | 1.71e-09 | 1.2e-08 | 1.09926 |
| chorus2-allpass1 | chorus2-allpass1-normalized | 15.2051 | 0.0795 | 18.7934 | 0.0413 | 3.5883 | 0.0865 | [3.5264, 3.6502] | 131.1303 | 4.43e-16 | 6.21e-15 | 1.23599 |
| chorus2-allpass1 | chorus2-allpass1-zero | 15.2051 | 0.0795 | 15.0102 | 0.0685 | -0.1949 | 0.1078 | [-0.2720, -0.1178] | -5.7155 | 0.000289 | 0.00173 | 0.98718 |
| chorus2-allpass1 | chorus2-allpass1-normalized-zero | 15.2051 | 0.0795 | 18.4236 | 0.0422 | 3.2185 | 0.0802 | [3.1611, 3.2759] | 126.8373 | 5.98e-16 | 7.77e-15 | 1.21167 |
| chorus2-allpass1-zero | chorus2-allpass1-normalized-zero | 15.0102 | 0.0685 | 18.4236 | 0.0422 | 3.4134 | 0.1022 | [3.3403, 3.4865] | 105.5777 | 3.11e-15 | 3.74e-14 | 1.22740 |
| flanger-lagrange3 | flanger-lagrange3-direct | 10.0327 | 0.0745 | 11.0537 | 0.0395 | 1.0211 | 0.0926 | [0.9548, 1.0873] | 34.8621 | 6.5e-11 | 5.2e-10 | 1.10178 |
| flanger-allpass1 | flanger-allpass1-normalized | 7.9039 | 0.1009 | 9.8233 | 0.0341 | 1.9194 | 0.0875 | [1.8568, 1.9820] | 69.3467 | 1.36e-13 | 1.5e-12 | 1.24284 |
| flanger-allpass1 | flanger-allpass1-zero | 7.9039 | 0.1009 | 7.6366 | 0.0983 | -0.2673 | 0.1572 | [-0.3797, -0.1548] | -5.3755 | 0.000447 | 0.00224 | 0.96619 |
| flanger-allpass1 | flanger-allpass1-normalized-zero | 7.9039 | 0.1009 | 9.7180 | 0.1044 | 1.8141 | 0.1587 | [1.7006, 1.9276] | 36.1500 | 4.7e-11 | 4.23e-10 | 1.22952 |
| flanger-allpass1-zero | flanger-allpass1-normalized-zero | 7.6366 | 0.0983 | 9.7180 | 0.1044 | 2.0813 | 0.1435 | [1.9787, 2.1840] | 45.8627 | 5.57e-12 | 5.57e-11 | 1.27255 |
