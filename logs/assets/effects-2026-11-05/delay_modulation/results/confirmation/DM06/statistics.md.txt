# DM06 confirmation 対応比較

48 kHz / 256 frames / f64 stereo、10 blocks、seed 202611056115、burn-in 3000 ms。MXCSR=0x1f80（FTZ/DAZ off）。時間差はcandidate−reference。

| Reference | Candidate | Mean before ns | SD before | Mean after ns | SD after | Difference ns | Difference SD | 95% CI | t(9) | p | Holm p | Ratio |
|---|---|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|
| delay-fixed-lagrange3 | delay-fixed-lagrange3-direct | 2.6198 | 0.0512 | 1.5364 | 0.0005 | -1.0834 | 0.0508 | [-1.1197, -1.0470] | -67.4231 | 1.75e-13 | 2.46e-12 | 0.58646 |
| delay-fixed-allpass1 | delay-fixed-allpass1-normalized | 1.7784 | 0.0487 | 1.7488 | 0.0356 | -0.0296 | 0.0736 | [-0.0823, 0.0230] | -1.2734 | 0.235 | 1 | 0.98334 |
| delay-fixed-allpass1 | delay-fixed-allpass1-zero | 1.7784 | 0.0487 | 1.7870 | 0.0069 | 0.0086 | 0.0463 | [-0.0245, 0.0417] | 0.5875 | 0.571 | 1 | 1.00484 |
| delay-fixed-allpass1 | delay-fixed-allpass1-normalized-zero | 1.7784 | 0.0487 | 1.7977 | 0.0482 | 0.0193 | 0.0904 | [-0.0454, 0.0840] | 0.6733 | 0.518 | 1 | 1.01083 |
| delay-fixed-allpass1-zero | delay-fixed-allpass1-normalized-zero | 1.7870 | 0.0069 | 1.7977 | 0.0482 | 0.0107 | 0.0519 | [-0.0265, 0.0478] | 0.6493 | 0.532 | 1 | 1.00596 |
| chorus2-lagrange3 | chorus2-lagrange3-direct | 19.7495 | 0.1022 | 21.8510 | 0.1583 | 2.1015 | 0.1789 | [1.9735, 2.2295] | 37.1419 | 3.69e-11 | 3.08e-10 | 1.10641 |
| chorus2-allpass1 | chorus2-allpass1-normalized | 15.2706 | 0.1897 | 18.8629 | 0.1141 | 3.5923 | 0.2181 | [3.4363, 3.7483] | 52.0917 | 1.78e-12 | 2.31e-11 | 1.23525 |
| chorus2-allpass1 | chorus2-allpass1-zero | 15.2706 | 0.1897 | 16.6651 | 5.1446 | 1.3945 | 5.1946 | [-2.3215, 5.1105] | 0.8489 | 0.418 | 1 | 1.09132 |
| chorus2-allpass1 | chorus2-allpass1-normalized-zero | 15.2706 | 0.1897 | 18.4557 | 0.0700 | 3.1851 | 0.2255 | [3.0238, 3.3464] | 44.6654 | 7.07e-12 | 7.77e-11 | 1.20858 |
| chorus2-allpass1-zero | chorus2-allpass1-normalized-zero | 16.6651 | 5.1446 | 18.4557 | 0.0700 | 1.7906 | 5.1076 | [-1.8632, 5.4443] | 1.1086 | 0.296 | 1 | 1.10744 |
| flanger-lagrange3 | flanger-lagrange3-direct | 10.1048 | 0.0747 | 11.0214 | 0.0168 | 0.9166 | 0.0774 | [0.8613, 0.9720] | 37.4546 | 3.42e-11 | 3.08e-10 | 1.09071 |
| flanger-allpass1 | flanger-allpass1-normalized | 7.8206 | 0.0839 | 9.8659 | 0.1040 | 2.0453 | 0.1464 | [1.9405, 2.1500] | 44.1721 | 7.8e-12 | 7.8e-11 | 1.26152 |
| flanger-allpass1 | flanger-allpass1-zero | 7.8206 | 0.0839 | 7.5990 | 0.0494 | -0.2216 | 0.1062 | [-0.2976, -0.1457] | -6.5998 | 9.93e-05 | 0.000695 | 0.97166 |
| flanger-allpass1 | flanger-allpass1-normalized-zero | 7.8206 | 0.0839 | 9.6777 | 0.0623 | 1.8570 | 0.1162 | [1.7739, 1.9402] | 50.5175 | 2.34e-12 | 2.81e-11 | 1.23745 |
| flanger-allpass1-zero | flanger-allpass1-normalized-zero | 7.5990 | 0.0494 | 9.6777 | 0.0623 | 2.0786 | 0.0856 | [2.0174, 2.1399] | 76.8076 | 5.44e-14 | 8.16e-13 | 1.27354 |
