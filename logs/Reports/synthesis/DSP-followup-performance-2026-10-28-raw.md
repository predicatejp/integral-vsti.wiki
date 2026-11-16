# DSP追加改善: 全測定結果

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

[測定条件と評価](DSP-followup-performance-2026-10-28)

## 48000 Hzの中央値（ns/sample）

| ケース | 基準 | 位相折り返し | SVF逆数 | プリワープ再利用 | 設定配送の分割 | バイパス変調省略 | 4候補併用 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `synth/p1/u1/steady-saw` | 24.482 | 23.714 | 24.532 | 24.485 | 24.492 | 24.528 | 23.894 |
| `synth/p1/u1/steady-sine` | 30.241 | 29.874 | 28.763 | 30.222 | 30.324 | 30.203 | 30.005 |
| `synth/p1/u1/q-ramp` | 155.831 | 159.006 | 155.951 | 162.687 | 108.653 | 158.555 | 100.766 |
| `synth/p1/u1/detune-ramp` | 150.772 | 151.495 | 149.407 | 162.902 | 129.801 | 153.122 | 128.975 |
| `synth/p1/u1/cutoff-ramp` | 158.254 | 161.975 | 157.418 | 170.636 | 111.176 | 161.096 | 111.299 |
| `synth/p1/u1/cutoff-envelope` | 38.255 | 37.627 | 36.857 | 38.232 | 38.227 | 38.275 | 37.745 |
| `synth/p1/u1/bypass-envelope` | 25.042 | 24.354 | 25.023 | 25.030 | 25.040 | 22.234 | 21.513 |
| `synth/p1/u1/idle` | 11.497 | 11.488 | 11.513 | 11.479 | 11.477 | 11.497 | 11.492 |
| `synth/p32/u7/steady-saw` | 959.907 | 819.369 | 962.824 | 947.911 | 958.748 | 952.575 | 820.820 |
| `synth/p32/u7/steady-sine` | 1596.720 | 1513.009 | 1599.801 | 1589.855 | 1596.188 | 1593.463 | 1516.643 |
| `synth/p32/u7/q-ramp` | 1481.962 | 1375.102 | 1437.026 | 1151.052 | 1432.846 | 1485.804 | 970.570 |
| `synth/p32/u7/detune-ramp` | 1839.828 | 1671.338 | 1858.544 | 1873.377 | 1841.190 | 1866.427 | 1627.493 |
| `synth/p32/u7/cutoff-ramp` | 1555.489 | 1449.539 | 1513.001 | 1573.238 | 1506.172 | 1560.268 | 1398.655 |
| `synth/p32/u7/cutoff-envelope` | 1548.429 | 1427.950 | 1504.291 | 1545.705 | 1541.752 | 1546.800 | 1433.239 |
| `synth/p32/u7/bypass-envelope` | 938.961 | 795.708 | 929.433 | 927.990 | 936.428 | 876.043 | 743.152 |
| `synth/p32/u7/idle` | 340.182 | 343.460 | 340.182 | 340.483 | 340.567 | 343.094 | 342.502 |
| `filter/lp2/steady` | 7.231 | 7.233 | 6.030 | 7.224 | 7.228 | 7.231 | 7.224 |
| `filter/lp2/q-ramp` | 29.028 | 28.975 | 28.095 | 22.661 | 28.992 | 29.066 | 22.661 |

## 48000 Hzの短縮率（%）

| ケース | 位相折り返し | SVF逆数 | プリワープ再利用 | 設定配送の分割 | バイパス変調省略 | 4候補併用 |
|---|---:|---:|---:|---:|---:|---:|
| `synth/p1/u1/steady-saw` | +3.14 | -0.20 | -0.01 | -0.04 | -0.19 | +2.40 |
| `synth/p1/u1/steady-sine` | +1.21 | +4.89 | +0.06 | -0.27 | +0.13 | +0.78 |
| `synth/p1/u1/q-ramp` | -2.04 | -0.08 | -4.40 | +30.28 | -1.75 | +35.34 |
| `synth/p1/u1/detune-ramp` | -0.48 | +0.91 | -8.05 | +13.91 | -1.56 | +14.46 |
| `synth/p1/u1/cutoff-ramp` | -2.35 | +0.53 | -7.82 | +29.75 | -1.80 | +29.67 |
| `synth/p1/u1/cutoff-envelope` | +1.64 | +3.65 | +0.06 | +0.07 | -0.05 | +1.33 |
| `synth/p1/u1/bypass-envelope` | +2.75 | +0.08 | +0.05 | +0.01 | +11.21 | +14.09 |
| `synth/p1/u1/idle` | +0.08 | -0.14 | +0.16 | +0.17 | +0.00 | +0.04 |
| `synth/p32/u7/steady-saw` | +14.64 | -0.30 | +1.25 | +0.12 | +0.76 | +14.49 |
| `synth/p32/u7/steady-sine` | +5.24 | -0.19 | +0.43 | +0.03 | +0.20 | +5.02 |
| `synth/p32/u7/q-ramp` | +7.21 | +3.03 | +22.33 | +3.31 | -0.26 | +34.51 |
| `synth/p32/u7/detune-ramp` | +9.16 | -1.02 | -1.82 | -0.07 | -1.45 | +11.54 |
| `synth/p32/u7/cutoff-ramp` | +6.81 | +2.73 | -1.14 | +3.17 | -0.31 | +10.08 |
| `synth/p32/u7/cutoff-envelope` | +7.78 | +2.85 | +0.18 | +0.43 | +0.11 | +7.44 |
| `synth/p32/u7/bypass-envelope` | +15.26 | +1.01 | +1.17 | +0.27 | +6.70 | +20.85 |
| `synth/p32/u7/idle` | -0.96 | +0.00 | -0.09 | -0.11 | -0.86 | -0.68 |
| `filter/lp2/steady` | -0.03 | +16.61 | +0.10 | +0.04 | +0.00 | +0.10 |
| `filter/lp2/q-ramp` | +0.18 | +3.21 | +21.93 | +0.12 | -0.13 | +21.93 |

## 96000 Hzの中央値（ns/sample）

| ケース | 基準 | 位相折り返し | SVF逆数 | プリワープ再利用 | 設定配送の分割 | バイパス変調省略 | 4候補併用 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `synth/p1/u1/steady-saw` | 24.507 | 23.686 | 24.527 | 24.492 | 24.495 | 24.591 | 23.904 |
| `synth/p1/u1/steady-sine` | 30.215 | 29.869 | 28.754 | 30.243 | 30.331 | 30.185 | 29.964 |
| `synth/p1/u1/q-ramp` | 160.903 | 154.756 | 156.014 | 162.700 | 108.931 | 163.150 | 101.030 |
| `synth/p1/u1/detune-ramp` | 154.946 | 149.227 | 150.006 | 162.791 | 130.915 | 158.557 | 130.050 |
| `synth/p1/u1/cutoff-ramp` | 161.612 | 156.355 | 155.634 | 168.845 | 109.741 | 163.926 | 109.976 |
| `synth/p1/u1/cutoff-envelope` | 38.224 | 37.639 | 36.940 | 38.263 | 38.293 | 38.357 | 37.800 |
| `synth/p1/u1/bypass-envelope` | 25.030 | 24.342 | 25.039 | 25.028 | 25.072 | 22.178 | 21.493 |
| `synth/p1/u1/idle` | 11.497 | 11.488 | 11.510 | 11.491 | 11.497 | 11.494 | 11.486 |
| `synth/p32/u7/steady-saw` | 950.648 | 818.597 | 964.222 | 947.947 | 951.675 | 960.890 | 821.293 |
| `synth/p32/u7/steady-sine` | 1596.426 | 1515.532 | 1600.986 | 1592.792 | 1596.874 | 1593.170 | 1518.159 |
| `synth/p32/u7/q-ramp` | 1404.666 | 1281.881 | 1353.044 | 1150.730 | 1340.875 | 1407.503 | 971.011 |
| `synth/p32/u7/detune-ramp` | 1844.347 | 1676.464 | 1861.377 | 1875.853 | 1843.236 | 1851.460 | 1627.298 |
| `synth/p32/u7/cutoff-ramp` | 1508.430 | 1387.682 | 1457.169 | 1515.223 | 1449.661 | 1514.086 | 1346.232 |
| `synth/p32/u7/cutoff-envelope` | 1445.247 | 1328.013 | 1403.572 | 1438.189 | 1443.034 | 1446.541 | 1331.809 |
| `synth/p32/u7/bypass-envelope` | 930.021 | 800.507 | 930.639 | 929.702 | 929.303 | 883.593 | 744.268 |
| `synth/p32/u7/idle` | 340.940 | 341.154 | 340.471 | 340.240 | 340.042 | 342.748 | 342.487 |
| `filter/lp2/steady` | 7.234 | 7.235 | 6.025 | 7.225 | 7.234 | 7.236 | 7.226 |
| `filter/lp2/q-ramp` | 29.024 | 29.040 | 28.091 | 22.661 | 29.022 | 29.057 | 22.661 |

## 96000 Hzの短縮率（%）

| ケース | 位相折り返し | SVF逆数 | プリワープ再利用 | 設定配送の分割 | バイパス変調省略 | 4候補併用 |
|---|---:|---:|---:|---:|---:|---:|
| `synth/p1/u1/steady-saw` | +3.35 | -0.08 | +0.06 | +0.05 | -0.34 | +2.46 |
| `synth/p1/u1/steady-sine` | +1.15 | +4.84 | -0.09 | -0.38 | +0.10 | +0.83 |
| `synth/p1/u1/q-ramp` | +3.82 | +3.04 | -1.12 | +32.30 | -1.40 | +37.21 |
| `synth/p1/u1/detune-ramp` | +3.69 | +3.19 | -5.06 | +15.51 | -2.33 | +16.07 |
| `synth/p1/u1/cutoff-ramp` | +3.25 | +3.70 | -4.48 | +32.10 | -1.43 | +31.95 |
| `synth/p1/u1/cutoff-envelope` | +1.53 | +3.36 | -0.10 | -0.18 | -0.35 | +1.11 |
| `synth/p1/u1/bypass-envelope` | +2.75 | -0.04 | +0.01 | -0.17 | +11.39 | +14.13 |
| `synth/p1/u1/idle` | +0.08 | -0.11 | +0.05 | +0.00 | +0.03 | +0.10 |
| `synth/p32/u7/steady-saw` | +13.89 | -1.43 | +0.28 | -0.11 | -1.08 | +13.61 |
| `synth/p32/u7/steady-sine` | +5.07 | -0.29 | +0.23 | -0.03 | +0.20 | +4.90 |
| `synth/p32/u7/q-ramp` | +8.74 | +3.68 | +18.08 | +4.54 | -0.20 | +30.87 |
| `synth/p32/u7/detune-ramp` | +9.10 | -0.92 | -1.71 | +0.06 | -0.39 | +11.77 |
| `synth/p32/u7/cutoff-ramp` | +8.00 | +3.40 | -0.45 | +3.90 | -0.37 | +10.75 |
| `synth/p32/u7/cutoff-envelope` | +8.11 | +2.88 | +0.49 | +0.15 | -0.09 | +7.85 |
| `synth/p32/u7/bypass-envelope` | +13.93 | -0.07 | +0.03 | +0.08 | +4.99 | +19.97 |
| `synth/p32/u7/idle` | -0.06 | +0.14 | +0.21 | +0.26 | -0.53 | -0.45 |
| `filter/lp2/steady` | -0.01 | +16.71 | +0.12 | +0.00 | -0.03 | +0.11 |
| `filter/lp2/q-ramp` | -0.06 | +3.21 | +21.92 | +0.01 | -0.11 | +21.92 |

## 48000-1-baseline

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.526,24.539,24.635
synth/p1/u1/steady-sine,sample,1048576,30.200,30.218,30.283
synth/p1/u1/q-ramp,sample,131072,159.841,160.222,160.630
synth/p1/u1/detune-ramp,sample,131072,154.930,154.998,155.445
synth/p1/u1/cutoff-ramp,sample,131072,162.938,163.093,163.824
synth/p1/u1/cutoff-envelope,sample,524288,38.283,38.369,38.432
synth/p1/u1/bypass-envelope,sample,1048576,24.984,25.023,25.068
synth/p1/u1/idle,sample,2097152,11.475,11.503,11.531
synth/p32/u7/steady-saw,sample,32768,964.480,966.315,967.847
synth/p32/u7/steady-sine,sample,16384,1596.264,1596.843,1597.816
synth/p32/u7/q-ramp,sample,16384,1490.189,1495.516,1499.872
synth/p32/u7/detune-ramp,sample,16384,1834.915,1839.828,1851.320
synth/p32/u7/cutoff-ramp,sample,16384,1565.462,1567.887,1572.251
synth/p32/u7/cutoff-envelope,sample,16384,1548.237,1552.373,1558.278
synth/p32/u7/bypass-envelope,sample,32768,943.555,944.573,947.734
synth/p32/u7/idle,sample,65536,339.943,341.357,343.777
filter/lp2/steady,sample,4194304,7.227,7.231,7.232
filter/lp2/q-ramp,sample,1048576,28.939,28.981,29.145
```

## 48000-1-phase-wrap

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.673,23.694,23.873
synth/p1/u1/steady-sine,sample,1048576,29.818,29.864,29.911
synth/p1/u1/q-ramp,sample,131072,154.663,156.660,157.541
synth/p1/u1/detune-ramp,sample,262144,148.477,148.806,149.558
synth/p1/u1/cutoff-ramp,sample,131072,157.184,157.620,157.966
synth/p1/u1/cutoff-envelope,sample,1048576,37.584,37.627,37.665
synth/p1/u1/bypass-envelope,sample,1048576,24.339,24.354,24.360
synth/p1/u1/idle,sample,2097152,11.477,11.480,11.491
synth/p32/u7/steady-saw,sample,32768,817.271,818.174,819.640
synth/p32/u7/steady-sine,sample,16384,1511.420,1512.657,1513.387
synth/p32/u7/q-ramp,sample,16384,1370.668,1371.777,1378.641
synth/p32/u7/detune-ramp,sample,16384,1662.965,1671.338,1676.629
synth/p32/u7/cutoff-ramp,sample,16384,1438.885,1442.781,1445.989
synth/p32/u7/cutoff-envelope,sample,16384,1423.927,1427.950,1432.361
synth/p32/u7/bypass-envelope,sample,32768,794.032,795.708,800.503
synth/p32/u7/idle,sample,65536,340.323,340.746,342.192
filter/lp2/steady,sample,4194304,7.226,7.232,7.234
filter/lp2/q-ramp,sample,1048576,28.931,28.975,29.104
```

## 48000-1-svf-reciprocal

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.465,24.476,24.514
synth/p1/u1/steady-sine,sample,1048576,28.724,28.747,28.836
synth/p1/u1/q-ramp,sample,131072,155.078,155.951,156.301
synth/p1/u1/detune-ramp,sample,262144,149.079,149.407,149.596
synth/p1/u1/cutoff-ramp,sample,131072,157.183,157.418,157.916
synth/p1/u1/cutoff-envelope,sample,1048576,36.814,36.843,36.896
synth/p1/u1/bypass-envelope,sample,1048576,25.024,25.042,25.098
synth/p1/u1/idle,sample,2097152,11.491,11.513,11.536
synth/p32/u7/steady-saw,sample,32768,961.197,962.824,967.223
synth/p32/u7/steady-sine,sample,16384,1598.890,1599.801,1600.412
synth/p32/u7/q-ramp,sample,16384,1435.833,1437.026,1437.805
synth/p32/u7/detune-ramp,sample,16384,1852.177,1858.544,1880.311
synth/p32/u7/cutoff-ramp,sample,16384,1506.159,1511.274,1514.853
synth/p32/u7/cutoff-envelope,sample,16384,1500.737,1504.291,1509.816
synth/p32/u7/bypass-envelope,sample,32768,928.987,929.433,931.336
synth/p32/u7/idle,sample,65536,339.766,340.011,341.742
filter/lp2/steady,sample,4194304,6.005,6.030,6.044
filter/lp2/q-ramp,sample,1048576,28.086,28.091,28.093
```

## 48000-1-prewarp-reuse

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.462,24.485,24.503
synth/p1/u1/steady-sine,sample,1048576,30.199,30.236,30.277
synth/p1/u1/q-ramp,sample,131072,162.597,162.709,162.820
synth/p1/u1/detune-ramp,sample,131072,162.830,162.940,162.981
synth/p1/u1/cutoff-ramp,sample,131072,170.426,170.830,171.197
synth/p1/u1/cutoff-envelope,sample,524288,38.159,38.232,38.320
synth/p1/u1/bypass-envelope,sample,1048576,25.000,25.036,25.083
synth/p1/u1/idle,sample,2097152,11.476,11.479,11.516
synth/p32/u7/steady-saw,sample,32768,946.512,947.911,948.535
synth/p32/u7/steady-sine,sample,16384,1589.555,1589.855,1590.978
synth/p32/u7/q-ramp,sample,32768,1148.707,1151.052,1151.972
synth/p32/u7/detune-ramp,sample,16384,1856.537,1878.707,1879.858
synth/p32/u7/cutoff-ramp,sample,16384,1571.302,1575.116,1577.126
synth/p32/u7/cutoff-envelope,sample,16384,1537.753,1539.968,1556.193
synth/p32/u7/bypass-envelope,sample,32768,926.901,927.990,930.579
synth/p32/u7/idle,sample,65536,339.952,340.369,341.003
filter/lp2/steady,sample,4194304,7.224,7.225,7.237
filter/lp2/q-ramp,sample,1048576,22.659,22.659,22.662
```

## 48000-1-parameter-groups

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.465,24.492,24.508
synth/p1/u1/steady-sine,sample,1048576,30.248,30.324,30.460
synth/p1/u1/q-ramp,sample,262144,108.634,108.714,108.930
synth/p1/u1/detune-ramp,sample,262144,129.710,129.801,129.815
synth/p1/u1/cutoff-ramp,sample,262144,111.085,111.234,111.412
synth/p1/u1/cutoff-envelope,sample,524288,38.187,38.242,38.368
synth/p1/u1/bypass-envelope,sample,1048576,25.008,25.047,25.077
synth/p1/u1/idle,sample,2097152,11.475,11.476,11.483
synth/p32/u7/steady-saw,sample,32768,957.950,958.961,959.914
synth/p32/u7/steady-sine,sample,16384,1594.638,1596.188,1597.357
synth/p32/u7/q-ramp,sample,16384,1428.432,1432.190,1433.612
synth/p32/u7/detune-ramp,sample,16384,1854.164,1861.358,1864.603
synth/p32/u7/cutoff-ramp,sample,16384,1501.066,1506.172,1512.301
synth/p32/u7/cutoff-envelope,sample,16384,1541.890,1542.268,1549.175
synth/p32/u7/bypass-envelope,sample,32768,933.806,937.368,944.183
synth/p32/u7/idle,sample,65536,339.931,340.250,340.555
filter/lp2/steady,sample,4194304,7.226,7.228,7.232
filter/lp2/q-ramp,sample,1048576,28.926,28.952,29.077
```

## 48000-1-bypass-modulation

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.529,24.553,24.595
synth/p1/u1/steady-sine,sample,1048576,30.125,30.173,30.234
synth/p1/u1/q-ramp,sample,131072,169.974,170.247,170.462
synth/p1/u1/detune-ramp,sample,131072,164.624,164.659,164.803
synth/p1/u1/cutoff-ramp,sample,131072,171.785,171.972,172.033
synth/p1/u1/cutoff-envelope,sample,524288,38.144,38.256,38.324
synth/p1/u1/bypass-envelope,sample,1048576,22.111,22.153,22.186
synth/p1/u1/idle,sample,2097152,11.485,11.488,11.510
synth/p32/u7/steady-saw,sample,32768,947.521,948.677,950.326
synth/p32/u7/steady-sine,sample,16384,1587.476,1588.118,1590.303
synth/p32/u7/q-ramp,sample,16384,1496.576,1498.733,1504.418
synth/p32/u7/detune-ramp,sample,16384,1862.560,1872.857,1886.200
synth/p32/u7/cutoff-ramp,sample,16384,1574.015,1575.142,1580.215
synth/p32/u7/cutoff-envelope,sample,16384,1541.450,1551.705,1555.175
synth/p32/u7/bypass-envelope,sample,32768,870.917,872.702,873.655
synth/p32/u7/idle,sample,65536,342.782,343.094,344.157
filter/lp2/steady,sample,4194304,7.229,7.230,7.232
filter/lp2/q-ramp,sample,1048576,29.196,29.223,29.268
```

## 48000-1-combined

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.845,23.894,23.953
synth/p1/u1/steady-sine,sample,1048576,29.886,30.031,30.080
synth/p1/u1/q-ramp,sample,262144,100.553,100.689,101.017
synth/p1/u1/detune-ramp,sample,262144,128.891,129.013,129.103
synth/p1/u1/cutoff-ramp,sample,262144,110.868,111.172,111.976
synth/p1/u1/cutoff-envelope,sample,1048576,37.624,37.745,37.897
synth/p1/u1/bypass-envelope,sample,1048576,21.497,21.518,21.574
synth/p1/u1/idle,sample,2097152,11.497,11.508,11.537
synth/p32/u7/steady-saw,sample,32768,819.616,820.820,822.118
synth/p32/u7/steady-sine,sample,16384,1515.757,1517.890,1518.296
synth/p32/u7/q-ramp,sample,32768,966.877,968.976,972.007
synth/p32/u7/detune-ramp,sample,16384,1625.588,1627.493,1633.258
synth/p32/u7/cutoff-ramp,sample,16384,1393.235,1396.207,1404.632
synth/p32/u7/cutoff-envelope,sample,16384,1425.564,1431.730,1435.553
synth/p32/u7/bypass-envelope,sample,32768,741.217,743.152,744.098
synth/p32/u7/idle,sample,65536,342.186,343.335,344.193
filter/lp2/steady,sample,4194304,7.222,7.224,7.225
filter/lp2/q-ramp,sample,1048576,22.659,22.661,22.662
```

## 48000-2-baseline

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.418,24.438,24.565
synth/p1/u1/steady-sine,sample,1048576,30.126,30.272,30.385
synth/p1/u1/q-ramp,sample,131072,155.117,155.831,156.514
synth/p1/u1/detune-ramp,sample,262144,150.029,150.573,151.583
synth/p1/u1/cutoff-ramp,sample,131072,157.877,158.015,159.527
synth/p1/u1/cutoff-envelope,sample,524288,38.183,38.242,38.390
synth/p1/u1/bypass-envelope,sample,1048576,25.014,25.050,25.102
synth/p1/u1/idle,sample,2097152,11.476,11.486,11.503
synth/p32/u7/steady-saw,sample,32768,951.127,959.907,963.073
synth/p32/u7/steady-sine,sample,16384,1595.544,1596.720,1597.894
synth/p32/u7/q-ramp,sample,16384,1479.052,1481.723,1482.829
synth/p32/u7/detune-ramp,sample,16384,1832.081,1835.216,1850.075
synth/p32/u7/cutoff-ramp,sample,16384,1551.366,1555.489,1557.370
synth/p32/u7/cutoff-envelope,sample,16384,1545.296,1547.530,1552.293
synth/p32/u7/bypass-envelope,sample,32768,937.307,938.961,940.536
synth/p32/u7/idle,sample,65536,339.774,340.182,341.148
filter/lp2/steady,sample,4194304,7.227,7.239,7.244
filter/lp2/q-ramp,sample,1048576,28.965,29.038,29.113
```

## 48000-2-phase-wrap

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.758,23.771,23.791
synth/p1/u1/steady-sine,sample,1048576,29.834,29.929,30.028
synth/p1/u1/q-ramp,sample,131072,160.469,160.665,162.516
synth/p1/u1/detune-ramp,sample,131072,153.495,154.824,156.488
synth/p1/u1/cutoff-ramp,sample,131072,163.117,163.503,163.736
synth/p1/u1/cutoff-envelope,sample,1048576,37.602,37.712,37.740
synth/p1/u1/bypass-envelope,sample,1048576,24.270,24.308,24.341
synth/p1/u1/idle,sample,2097152,11.474,11.488,11.566
synth/p32/u7/steady-saw,sample,32768,818.913,819.369,820.104
synth/p32/u7/steady-sine,sample,16384,1512.520,1513.009,1513.688
synth/p32/u7/q-ramp,sample,16384,1371.170,1375.518,1381.921
synth/p32/u7/detune-ramp,sample,16384,1677.343,1684.604,1686.922
synth/p32/u7/cutoff-ramp,sample,16384,1447.945,1449.539,1455.290
synth/p32/u7/cutoff-envelope,sample,16384,1427.038,1430.003,1439.188
synth/p32/u7/bypass-envelope,sample,32768,792.727,794.310,795.064
synth/p32/u7/idle,sample,65536,342.905,347.185,349.770
filter/lp2/steady,sample,4194304,7.229,7.233,7.236
filter/lp2/q-ramp,sample,1048576,28.814,28.969,29.096
```

## 48000-2-svf-reciprocal

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.513,24.532,24.686
synth/p1/u1/steady-sine,sample,1048576,28.715,28.763,28.866
synth/p1/u1/q-ramp,sample,131072,154.814,155.339,155.971
synth/p1/u1/detune-ramp,sample,262144,148.807,149.146,149.333
synth/p1/u1/cutoff-ramp,sample,131072,156.533,157.055,158.861
synth/p1/u1/cutoff-envelope,sample,1048576,36.838,36.869,36.900
synth/p1/u1/bypass-envelope,sample,1048576,24.992,25.023,25.044
synth/p1/u1/idle,sample,2097152,11.489,11.528,11.569
synth/p32/u7/steady-saw,sample,32768,969.343,970.920,971.746
synth/p32/u7/steady-sine,sample,16384,1598.183,1601.914,1603.570
synth/p32/u7/q-ramp,sample,16384,1433.972,1436.435,1439.503
synth/p32/u7/detune-ramp,sample,16384,1845.163,1851.670,1858.474
synth/p32/u7/cutoff-ramp,sample,16384,1502.675,1513.001,1514.428
synth/p32/u7/cutoff-envelope,sample,16384,1500.915,1505.260,1508.374
synth/p32/u7/bypass-envelope,sample,32768,932.212,935.116,936.154
synth/p32/u7/idle,sample,65536,339.910,340.182,341.547
filter/lp2/steady,sample,4194304,6.015,6.029,6.033
filter/lp2/q-ramp,sample,1048576,28.087,28.095,28.104
```

## 48000-2-prewarp-reuse

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.452,24.481,24.582
synth/p1/u1/steady-sine,sample,1048576,30.170,30.220,30.312
synth/p1/u1/q-ramp,sample,131072,153.453,153.650,153.739
synth/p1/u1/detune-ramp,sample,131072,153.737,153.875,153.987
synth/p1/u1/cutoff-ramp,sample,131072,161.311,161.705,161.976
synth/p1/u1/cutoff-envelope,sample,524288,38.062,38.273,38.345
synth/p1/u1/bypass-envelope,sample,1048576,24.984,25.030,25.085
synth/p1/u1/idle,sample,2097152,11.474,11.479,11.498
synth/p32/u7/steady-saw,sample,32768,956.770,957.945,961.041
synth/p32/u7/steady-sine,sample,16384,1593.796,1595.286,1596.629
synth/p32/u7/q-ramp,sample,32768,1146.611,1147.679,1149.118
synth/p32/u7/detune-ramp,sample,16384,1853.193,1865.140,1871.287
synth/p32/u7/cutoff-ramp,sample,16384,1555.665,1559.734,1561.248
synth/p32/u7/cutoff-envelope,sample,16384,1542.338,1545.705,1546.807
synth/p32/u7/bypass-envelope,sample,32768,948.195,949.757,953.762
synth/p32/u7/idle,sample,65536,339.735,340.698,342.074
filter/lp2/steady,sample,4194304,7.223,7.224,7.225
filter/lp2/q-ramp,sample,1048576,22.659,22.661,22.662
```

## 48000-2-parameter-groups

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.452,24.488,24.528
synth/p1/u1/steady-sine,sample,1048576,30.167,30.329,30.449
synth/p1/u1/q-ramp,sample,262144,108.562,108.653,108.896
synth/p1/u1/detune-ramp,sample,262144,129.693,129.767,129.862
synth/p1/u1/cutoff-ramp,sample,262144,111.100,111.176,111.796
synth/p1/u1/cutoff-envelope,sample,1048576,38.129,38.222,38.255
synth/p1/u1/bypass-envelope,sample,1048576,25.019,25.040,25.071
synth/p1/u1/idle,sample,2097152,11.493,11.497,11.538
synth/p32/u7/steady-saw,sample,32768,957.488,958.748,960.039
synth/p32/u7/steady-sine,sample,16384,1595.453,1596.534,1596.961
synth/p32/u7/q-ramp,sample,16384,1430.976,1432.859,1435.782
synth/p32/u7/detune-ramp,sample,16384,1833.792,1841.190,1857.874
synth/p32/u7/cutoff-ramp,sample,16384,1500.411,1504.586,1507.836
synth/p32/u7/cutoff-envelope,sample,16384,1539.383,1541.752,1545.124
synth/p32/u7/bypass-envelope,sample,32768,933.137,936.428,937.445
synth/p32/u7/idle,sample,65536,339.678,340.925,345.006
filter/lp2/steady,sample,4194304,7.225,7.231,7.234
filter/lp2/q-ramp,sample,1048576,28.940,28.992,29.039
```

## 48000-2-bypass-modulation

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.491,24.511,24.630
synth/p1/u1/steady-sine,sample,1048576,30.141,30.203,30.307
synth/p1/u1/q-ramp,sample,131072,158.409,158.517,158.685
synth/p1/u1/detune-ramp,sample,262144,151.634,153.122,153.549
synth/p1/u1/cutoff-ramp,sample,131072,159.868,160.821,161.049
synth/p1/u1/cutoff-envelope,sample,524288,38.208,38.295,38.383
synth/p1/u1/bypass-envelope,sample,1048576,22.217,22.235,22.274
synth/p1/u1/idle,sample,2097152,11.482,11.499,11.503
synth/p32/u7/steady-saw,sample,32768,951.205,952.575,954.728
synth/p32/u7/steady-sine,sample,16384,1593.696,1595.279,1604.920
synth/p32/u7/q-ramp,sample,16384,1480.907,1484.677,1489.806
synth/p32/u7/detune-ramp,sample,16384,1831.260,1866.427,1869.859
synth/p32/u7/cutoff-ramp,sample,16384,1558.487,1560.223,1562.299
synth/p32/u7/cutoff-envelope,sample,16384,1543.427,1545.272,1550.303
synth/p32/u7/bypass-envelope,sample,32768,875.072,876.043,877.608
synth/p32/u7/idle,sample,65536,342.319,343.340,344.010
filter/lp2/steady,sample,4194304,7.230,7.231,7.234
filter/lp2/q-ramp,sample,1048576,28.974,29.066,29.112
```

## 48000-2-combined

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.845,23.941,23.978
synth/p1/u1/steady-sine,sample,1048576,29.818,29.999,30.094
synth/p1/u1/q-ramp,sample,262144,100.682,100.766,101.048
synth/p1/u1/detune-ramp,sample,262144,128.851,128.975,129.092
synth/p1/u1/cutoff-ramp,sample,262144,111.110,111.299,111.463
synth/p1/u1/cutoff-envelope,sample,1048576,37.625,37.720,37.874
synth/p1/u1/bypass-envelope,sample,1048576,21.470,21.513,21.553
synth/p1/u1/idle,sample,2097152,11.473,11.479,11.510
synth/p32/u7/steady-saw,sample,32768,820.304,820.971,822.349
synth/p32/u7/steady-sine,sample,16384,1515.201,1515.879,1518.190
synth/p32/u7/q-ramp,sample,32768,969.666,971.103,972.879
synth/p32/u7/detune-ramp,sample,16384,1624.470,1625.870,1628.571
synth/p32/u7/cutoff-ramp,sample,16384,1394.020,1398.655,1404.012
synth/p32/u7/cutoff-envelope,sample,16384,1427.949,1433.310,1437.512
synth/p32/u7/bypass-envelope,sample,32768,742.541,744.374,744.957
synth/p32/u7/idle,sample,65536,341.639,342.437,343.485
filter/lp2/steady,sample,4194304,7.222,7.224,7.237
filter/lp2/q-ramp,sample,1048576,22.659,22.661,22.663
```

## 48000-3-baseline

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.459,24.482,24.494
synth/p1/u1/steady-sine,sample,1048576,30.195,30.241,30.396
synth/p1/u1/q-ramp,sample,131072,154.603,155.364,156.314
synth/p1/u1/detune-ramp,sample,262144,149.932,150.772,151.129
synth/p1/u1/cutoff-ramp,sample,131072,157.633,158.254,158.979
synth/p1/u1/cutoff-envelope,sample,524288,38.136,38.255,38.315
synth/p1/u1/bypass-envelope,sample,1048576,25.019,25.042,25.138
synth/p1/u1/idle,sample,2097152,11.473,11.497,11.530
synth/p32/u7/steady-saw,sample,32768,957.418,958.334,961.119
synth/p32/u7/steady-sine,sample,16384,1595.124,1596.052,1597.153
synth/p32/u7/q-ramp,sample,16384,1475.960,1481.962,1486.625
synth/p32/u7/detune-ramp,sample,16384,1836.901,1848.491,1890.219
synth/p32/u7/cutoff-ramp,sample,16384,1550.960,1554.086,1557.988
synth/p32/u7/cutoff-envelope,sample,16384,1544.665,1548.429,1549.720
synth/p32/u7/bypass-envelope,sample,32768,932.729,936.057,939.026
synth/p32/u7/idle,sample,65536,339.585,339.840,340.647
filter/lp2/steady,sample,4194304,7.227,7.231,7.232
filter/lp2/q-ramp,sample,1048576,28.913,29.028,29.145
```

## 48000-3-phase-wrap

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.686,23.714,23.821
synth/p1/u1/steady-sine,sample,1048576,29.793,29.874,29.925
synth/p1/u1/q-ramp,sample,131072,158.423,159.006,159.394
synth/p1/u1/detune-ramp,sample,262144,151.236,151.495,152.305
synth/p1/u1/cutoff-ramp,sample,131072,161.470,161.975,162.902
synth/p1/u1/cutoff-envelope,sample,1048576,37.517,37.621,37.712
synth/p1/u1/bypass-envelope,sample,1048576,24.343,24.366,24.399
synth/p1/u1/idle,sample,2097152,11.493,11.502,11.526
synth/p32/u7/steady-saw,sample,32768,819.393,819.892,822.891
synth/p32/u7/steady-sine,sample,16384,1514.176,1514.663,1515.381
synth/p32/u7/q-ramp,sample,16384,1370.690,1375.102,1378.229
synth/p32/u7/detune-ramp,sample,16384,1667.603,1671.256,1676.116
synth/p32/u7/cutoff-ramp,sample,16384,1441.941,1449.630,1452.064
synth/p32/u7/cutoff-envelope,sample,16384,1419.199,1423.588,1425.450
synth/p32/u7/bypass-envelope,sample,32768,796.585,798.126,799.160
synth/p32/u7/idle,sample,65536,341.566,343.460,348.780
filter/lp2/steady,sample,4194304,7.230,7.233,7.236
filter/lp2/q-ramp,sample,1048576,29.025,29.063,29.126
```

## 48000-3-svf-reciprocal

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.518,24.540,24.677
synth/p1/u1/steady-sine,sample,1048576,28.715,28.764,28.808
synth/p1/u1/q-ramp,sample,131072,163.594,164.523,164.967
synth/p1/u1/detune-ramp,sample,131072,158.004,158.323,158.890
synth/p1/u1/cutoff-ramp,sample,131072,165.675,165.873,166.657
synth/p1/u1/cutoff-envelope,sample,1048576,36.843,36.857,36.932
synth/p1/u1/bypass-envelope,sample,1048576,25.005,25.021,25.047
synth/p1/u1/idle,sample,2097152,11.480,11.489,11.496
synth/p32/u7/steady-saw,sample,32768,958.245,960.113,961.793
synth/p32/u7/steady-sine,sample,16384,1593.907,1595.774,1601.467
synth/p32/u7/q-ramp,sample,16384,1442.713,1447.551,1449.684
synth/p32/u7/detune-ramp,sample,16384,1859.515,1866.892,1870.165
synth/p32/u7/cutoff-ramp,sample,16384,1519.049,1522.126,1523.508
synth/p32/u7/cutoff-envelope,sample,16384,1497.007,1503.509,1506.740
synth/p32/u7/bypass-envelope,sample,32768,924.059,925.114,930.145
synth/p32/u7/idle,sample,65536,340.063,340.617,341.808
filter/lp2/steady,sample,4194304,6.027,6.032,6.047
filter/lp2/q-ramp,sample,1048576,28.254,28.256,28.260
```

## 48000-3-prewarp-reuse

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.450,24.516,24.537
synth/p1/u1/steady-sine,sample,1048576,30.188,30.222,30.275
synth/p1/u1/q-ramp,sample,131072,162.559,162.687,162.898
synth/p1/u1/detune-ramp,sample,131072,162.825,162.902,163.101
synth/p1/u1/cutoff-ramp,sample,131072,170.217,170.636,170.982
synth/p1/u1/cutoff-envelope,sample,524288,38.128,38.184,38.245
synth/p1/u1/bypass-envelope,sample,1048576,24.976,25.026,25.058
synth/p1/u1/idle,sample,2097152,11.479,11.490,11.522
synth/p32/u7/steady-saw,sample,32768,945.581,947.100,951.530
synth/p32/u7/steady-sine,sample,16384,1589.440,1589.663,1590.478
synth/p32/u7/q-ramp,sample,32768,1149.688,1151.477,1153.216
synth/p32/u7/detune-ramp,sample,16384,1857.937,1873.377,1878.915
synth/p32/u7/cutoff-ramp,sample,16384,1571.084,1573.238,1577.139
synth/p32/u7/cutoff-envelope,sample,16384,1541.161,1549.391,1552.290
synth/p32/u7/bypass-envelope,sample,32768,925.770,927.003,931.065
synth/p32/u7/idle,sample,65536,340.012,340.483,340.563
filter/lp2/steady,sample,4194304,7.222,7.224,7.225
filter/lp2/q-ramp,sample,1048576,22.659,22.661,22.663
```

## 48000-3-parameter-groups

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.463,24.499,24.585
synth/p1/u1/steady-sine,sample,1048576,30.244,30.318,30.385
synth/p1/u1/q-ramp,sample,262144,108.193,108.267,108.533
synth/p1/u1/detune-ramp,sample,262144,129.960,130.014,130.106
synth/p1/u1/cutoff-ramp,sample,262144,110.769,110.903,110.950
synth/p1/u1/cutoff-envelope,sample,524288,38.173,38.227,38.403
synth/p1/u1/bypass-envelope,sample,1048576,24.993,25.016,25.031
synth/p1/u1/idle,sample,2097152,11.475,11.477,11.577
synth/p32/u7/steady-saw,sample,32768,945.759,947.227,949.556
synth/p32/u7/steady-sine,sample,16384,1590.915,1591.498,1592.344
synth/p32/u7/q-ramp,sample,16384,1429.594,1432.846,1434.943
synth/p32/u7/detune-ramp,sample,16384,1825.716,1835.717,1840.112
synth/p32/u7/cutoff-ramp,sample,16384,1501.451,1507.475,1512.249
synth/p32/u7/cutoff-envelope,sample,16384,1534.357,1539.343,1549.032
synth/p32/u7/bypass-envelope,sample,32768,924.394,925.739,928.065
synth/p32/u7/idle,sample,65536,340.094,340.567,340.964
filter/lp2/steady,sample,4194304,7.226,7.227,7.230
filter/lp2/q-ramp,sample,1048576,29.116,29.164,29.220
```

## 48000-3-bypass-modulation

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.489,24.528,24.559
synth/p1/u1/steady-sine,sample,1048576,30.134,30.217,30.261
synth/p1/u1/q-ramp,sample,131072,157.537,158.555,158.667
synth/p1/u1/detune-ramp,sample,262144,151.539,152.218,153.390
synth/p1/u1/cutoff-ramp,sample,131072,160.806,161.096,161.160
synth/p1/u1/cutoff-envelope,sample,524288,38.200,38.275,38.299
synth/p1/u1/bypass-envelope,sample,1048576,22.204,22.234,22.257
synth/p1/u1/idle,sample,2097152,11.481,11.497,11.533
synth/p32/u7/steady-saw,sample,32768,958.688,960.484,963.266
synth/p32/u7/steady-sine,sample,16384,1592.721,1593.463,1594.768
synth/p32/u7/q-ramp,sample,16384,1483.521,1485.804,1488.631
synth/p32/u7/detune-ramp,sample,16384,1848.604,1864.789,1871.310
synth/p32/u7/cutoff-ramp,sample,16384,1555.759,1560.268,1561.752
synth/p32/u7/cutoff-envelope,sample,16384,1541.361,1546.800,1554.313
synth/p32/u7/bypass-envelope,sample,32768,882.349,883.672,885.249
synth/p32/u7/idle,sample,65536,342.225,342.598,344.263
filter/lp2/steady,sample,4194304,7.228,7.232,7.233
filter/lp2/q-ramp,sample,1048576,28.973,29.027,29.112
```

## 48000-3-combined

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.819,23.869,23.909
synth/p1/u1/steady-sine,sample,1048576,29.911,30.005,30.150
synth/p1/u1/q-ramp,sample,262144,100.637,100.946,101.123
synth/p1/u1/detune-ramp,sample,262144,128.845,128.952,129.111
synth/p1/u1/cutoff-ramp,sample,262144,110.972,111.319,111.845
synth/p1/u1/cutoff-envelope,sample,1048576,37.678,37.788,37.929
synth/p1/u1/bypass-envelope,sample,1048576,21.462,21.497,21.525
synth/p1/u1/idle,sample,2097152,11.488,11.492,11.501
synth/p32/u7/steady-saw,sample,32768,820.013,820.707,821.697
synth/p32/u7/steady-sine,sample,16384,1515.679,1516.643,1517.207
synth/p32/u7/q-ramp,sample,32768,969.209,970.570,977.656
synth/p32/u7/detune-ramp,sample,16384,1626.079,1627.699,1632.478
synth/p32/u7/cutoff-ramp,sample,16384,1394.247,1399.352,1405.747
synth/p32/u7/cutoff-envelope,sample,16384,1427.709,1433.239,1438.607
synth/p32/u7/bypass-envelope,sample,32768,740.319,741.954,743.709
synth/p32/u7/idle,sample,65536,341.896,342.502,343.403
filter/lp2/steady,sample,4194304,7.223,7.224,7.225
filter/lp2/q-ramp,sample,1048576,22.659,22.661,22.663
```

## 96000-1-baseline

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.442,24.455,24.492
synth/p1/u1/steady-sine,sample,1048576,30.162,30.215,30.301
synth/p1/u1/q-ramp,sample,131072,155.102,156.267,157.038
synth/p1/u1/detune-ramp,sample,262144,150.567,151.288,152.234
synth/p1/u1/cutoff-ramp,sample,131072,155.972,156.675,157.694
synth/p1/u1/cutoff-envelope,sample,524288,38.165,38.218,38.322
synth/p1/u1/bypass-envelope,sample,1048576,25.005,25.044,25.100
synth/p1/u1/idle,sample,2097152,11.491,11.497,11.505
synth/p32/u7/steady-saw,sample,32768,950.322,950.648,954.260
synth/p32/u7/steady-sine,sample,16384,1595.155,1596.426,1597.839
synth/p32/u7/q-ramp,sample,16384,1391.490,1392.965,1396.761
synth/p32/u7/detune-ramp,sample,16384,1840.536,1843.242,1853.500
synth/p32/u7/cutoff-ramp,sample,16384,1495.949,1497.723,1499.010
synth/p32/u7/cutoff-envelope,sample,16384,1442.059,1445.070,1447.585
synth/p32/u7/bypass-envelope,sample,32768,926.274,930.021,932.316
synth/p32/u7/idle,sample,65536,339.812,340.758,347.619
filter/lp2/steady,sample,4194304,7.230,7.235,7.240
filter/lp2/q-ramp,sample,1048576,28.947,29.024,29.084
```

## 96000-1-phase-wrap

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.663,23.686,23.722
synth/p1/u1/steady-sine,sample,1048576,29.716,29.874,29.919
synth/p1/u1/q-ramp,sample,131072,154.628,154.662,155.423
synth/p1/u1/detune-ramp,sample,262144,148.780,149.288,149.752
synth/p1/u1/cutoff-ramp,sample,131072,155.737,156.355,157.787
synth/p1/u1/cutoff-envelope,sample,1048576,37.596,37.672,37.729
synth/p1/u1/bypass-envelope,sample,1048576,24.321,24.362,24.394
synth/p1/u1/idle,sample,2097152,11.478,11.488,11.540
synth/p32/u7/steady-saw,sample,32768,817.774,818.597,819.397
synth/p32/u7/steady-sine,sample,16384,1513.530,1515.532,1578.312
synth/p32/u7/q-ramp,sample,16384,1277.173,1281.328,1287.699
synth/p32/u7/detune-ramp,sample,16384,1671.135,1676.464,1687.107
synth/p32/u7/cutoff-ramp,sample,16384,1381.681,1386.266,1393.385
synth/p32/u7/cutoff-envelope,sample,16384,1321.711,1325.912,1327.963
synth/p32/u7/bypass-envelope,sample,32768,794.584,795.089,796.001
synth/p32/u7/idle,sample,65536,340.052,340.859,344.111
filter/lp2/steady,sample,4194304,7.229,7.235,7.241
filter/lp2/q-ramp,sample,1048576,29.013,29.040,29.108
```

## 96000-1-svf-reciprocal

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.476,24.527,24.582
synth/p1/u1/steady-sine,sample,1048576,28.732,28.754,28.820
synth/p1/u1/q-ramp,sample,131072,155.189,156.014,156.525
synth/p1/u1/detune-ramp,sample,262144,149.320,150.006,151.080
synth/p1/u1/cutoff-ramp,sample,131072,155.068,155.634,156.577
synth/p1/u1/cutoff-envelope,sample,1048576,36.850,36.940,36.968
synth/p1/u1/bypass-envelope,sample,1048576,25.028,25.056,25.089
synth/p1/u1/idle,sample,2097152,11.486,11.513,11.547
synth/p32/u7/steady-saw,sample,32768,962.673,964.222,969.594
synth/p32/u7/steady-sine,sample,16384,1596.773,1600.986,1607.850
synth/p32/u7/q-ramp,sample,16384,1350.326,1352.450,1354.419
synth/p32/u7/detune-ramp,sample,16384,1852.350,1861.377,1875.670
synth/p32/u7/cutoff-ramp,sample,16384,1454.154,1456.009,1458.799
synth/p32/u7/cutoff-envelope,sample,16384,1401.698,1403.572,1405.511
synth/p32/u7/bypass-envelope,sample,32768,927.654,929.611,930.985
synth/p32/u7/idle,sample,65536,339.928,340.471,341.422
filter/lp2/steady,sample,4194304,6.024,6.029,6.038
filter/lp2/q-ramp,sample,1048576,28.088,28.090,28.094
```

## 96000-1-prewarp-reuse

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.461,24.492,24.512
synth/p1/u1/steady-sine,sample,1048576,30.249,30.275,30.414
synth/p1/u1/q-ramp,sample,131072,162.651,162.700,162.746
synth/p1/u1/detune-ramp,sample,131072,162.725,162.791,162.855
synth/p1/u1/cutoff-ramp,sample,131072,168.457,168.845,169.368
synth/p1/u1/cutoff-envelope,sample,524288,38.118,38.263,38.387
synth/p1/u1/bypass-envelope,sample,1048576,25.000,25.025,25.053
synth/p1/u1/idle,sample,2097152,11.477,11.483,11.505
synth/p32/u7/steady-saw,sample,32768,946.221,947.495,949.934
synth/p32/u7/steady-sine,sample,16384,1591.789,1592.792,1598.279
synth/p32/u7/q-ramp,sample,32768,1149.283,1150.730,1151.877
synth/p32/u7/detune-ramp,sample,16384,1868.975,1876.906,1885.137
synth/p32/u7/cutoff-ramp,sample,16384,1511.761,1515.557,1518.818
synth/p32/u7/cutoff-envelope,sample,16384,1436.983,1438.189,1441.935
synth/p32/u7/bypass-envelope,sample,32768,926.585,928.439,928.810
synth/p32/u7/idle,sample,65536,339.969,340.417,341.370
filter/lp2/steady,sample,4194304,7.223,7.225,7.228
filter/lp2/q-ramp,sample,1048576,22.657,22.661,22.663
```

## 96000-1-parameter-groups

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.451,24.496,24.592
synth/p1/u1/steady-sine,sample,1048576,30.297,30.325,30.370
synth/p1/u1/q-ramp,sample,262144,108.809,108.935,109.116
synth/p1/u1/detune-ramp,sample,262144,130.886,130.941,131.034
synth/p1/u1/cutoff-ramp,sample,262144,109.582,109.820,110.388
synth/p1/u1/cutoff-envelope,sample,524288,38.095,38.327,38.512
synth/p1/u1/bypass-envelope,sample,1048576,25.065,25.072,25.103
synth/p1/u1/idle,sample,2097152,11.493,11.501,11.556
synth/p32/u7/steady-saw,sample,32768,951.271,951.675,954.581
synth/p32/u7/steady-sine,sample,16384,1595.637,1596.874,1598.441
synth/p32/u7/q-ramp,sample,16384,1338.494,1340.875,1346.530
synth/p32/u7/detune-ramp,sample,16384,1834.247,1843.994,1857.658
synth/p32/u7/cutoff-ramp,sample,16384,1445.097,1449.661,2080.519
synth/p32/u7/cutoff-envelope,sample,16384,1444.260,1447.834,1448.983
synth/p32/u7/bypass-envelope,sample,32768,929.384,931.177,932.560
synth/p32/u7/idle,sample,65536,339.943,340.258,340.565
filter/lp2/steady,sample,4194304,7.233,7.234,7.236
filter/lp2/q-ramp,sample,1048576,28.957,29.022,29.095
```

## 96000-1-bypass-modulation

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.483,24.514,24.551
synth/p1/u1/steady-sine,sample,1048576,30.118,30.171,30.244
synth/p1/u1/q-ramp,sample,131072,158.045,158.573,158.626
synth/p1/u1/detune-ramp,sample,131072,151.069,151.749,153.818
synth/p1/u1/cutoff-ramp,sample,131072,158.818,159.460,159.679
synth/p1/u1/cutoff-envelope,sample,524288,38.202,38.217,38.396
synth/p1/u1/bypass-envelope,sample,1048576,22.178,22.203,22.226
synth/p1/u1/idle,sample,2097152,11.471,11.494,11.513
synth/p32/u7/steady-saw,sample,32768,957.150,960.890,963.962
synth/p32/u7/steady-sine,sample,16384,1592.032,1593.170,1594.822
synth/p32/u7/q-ramp,sample,16384,1390.896,1394.627,1409.413
synth/p32/u7/detune-ramp,sample,16384,1839.723,1851.460,1876.449
synth/p32/u7/cutoff-ramp,sample,16384,1499.273,1501.940,1505.263
synth/p32/u7/cutoff-envelope,sample,16384,1441.839,1446.541,1450.365
synth/p32/u7/bypass-envelope,sample,32768,881.752,883.616,884.245
synth/p32/u7/idle,sample,65536,342.176,342.491,343.834
filter/lp2/steady,sample,4194304,7.230,7.233,7.236
filter/lp2/q-ramp,sample,1048576,28.895,28.951,29.015
```

## 96000-1-combined

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.858,23.935,23.944
synth/p1/u1/steady-sine,sample,1048576,29.890,30.082,30.115
synth/p1/u1/q-ramp,sample,262144,102.749,102.838,103.361
synth/p1/u1/detune-ramp,sample,262144,130.038,130.132,130.179
synth/p1/u1/cutoff-ramp,sample,262144,111.167,111.270,111.548
synth/p1/u1/cutoff-envelope,sample,1048576,37.732,37.800,38.160
synth/p1/u1/bypass-envelope,sample,1048576,21.377,21.491,21.552
synth/p1/u1/idle,sample,2097152,11.494,11.497,11.503
synth/p32/u7/steady-saw,sample,32768,821.268,821.293,822.400
synth/p32/u7/steady-sine,sample,16384,1516.944,1517.743,1522.838
synth/p32/u7/q-ramp,sample,32768,970.284,973.707,974.926
synth/p32/u7/detune-ramp,sample,16384,1626.076,1627.298,1635.009
synth/p32/u7/cutoff-ramp,sample,16384,1343.883,1346.232,1350.727
synth/p32/u7/cutoff-envelope,sample,16384,1336.833,1338.664,1342.181
synth/p32/u7/bypass-envelope,sample,32768,741.126,742.043,744.276
synth/p32/u7/idle,sample,65536,342.448,343.511,344.201
filter/lp2/steady,sample,4194304,7.224,7.225,7.229
filter/lp2/q-ramp,sample,1048576,22.658,22.661,22.662
```

## 96000-2-baseline

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.507,24.545,24.563
synth/p1/u1/steady-sine,sample,1048576,30.231,30.268,30.320
synth/p1/u1/q-ramp,sample,131072,159.753,160.903,161.228
synth/p1/u1/detune-ramp,sample,131072,154.607,154.946,155.270
synth/p1/u1/cutoff-ramp,sample,131072,161.189,161.612,161.831
synth/p1/u1/cutoff-envelope,sample,524288,38.253,38.368,38.413
synth/p1/u1/bypass-envelope,sample,1048576,24.997,25.030,25.053
synth/p1/u1/idle,sample,2097152,11.480,11.518,11.566
synth/p32/u7/steady-saw,sample,32768,965.348,965.635,972.893
synth/p32/u7/steady-sine,sample,16384,1596.704,1597.541,1597.934
synth/p32/u7/q-ramp,sample,16384,1403.980,1405.399,1409.362
synth/p32/u7/detune-ramp,sample,16384,1841.449,1854.282,1871.500
synth/p32/u7/cutoff-ramp,sample,16384,1507.959,1509.862,1513.992
synth/p32/u7/cutoff-envelope,sample,16384,1448.739,1452.476,1455.562
synth/p32/u7/bypass-envelope,sample,32768,943.249,944.795,949.036
synth/p32/u7/idle,sample,65536,340.104,341.019,341.523
filter/lp2/steady,sample,4194304,7.233,7.234,7.237
filter/lp2/q-ramp,sample,1048576,28.940,28.965,29.040
```

## 96000-2-phase-wrap

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.675,23.719,23.755
synth/p1/u1/steady-sine,sample,1048576,29.776,29.869,29.903
synth/p1/u1/q-ramp,sample,131072,154.561,154.756,156.506
synth/p1/u1/detune-ramp,sample,262144,148.872,149.227,149.687
synth/p1/u1/cutoff-ramp,sample,131072,155.597,155.991,156.508
synth/p1/u1/cutoff-envelope,sample,1048576,37.560,37.634,37.670
synth/p1/u1/bypass-envelope,sample,1048576,24.314,24.342,24.386
synth/p1/u1/idle,sample,2097152,11.478,11.511,11.567
synth/p32/u7/steady-saw,sample,32768,828.292,829.597,830.491
synth/p32/u7/steady-sine,sample,16384,1517.316,1518.900,1520.787
synth/p32/u7/q-ramp,sample,16384,1299.172,1301.368,1302.285
synth/p32/u7/detune-ramp,sample,16384,1679.681,1683.734,1693.498
synth/p32/u7/cutoff-ramp,sample,16384,1401.904,1405.988,1409.366
synth/p32/u7/cutoff-envelope,sample,16384,1343.972,1345.391,1347.400
synth/p32/u7/bypass-envelope,sample,32768,808.280,809.602,814.576
synth/p32/u7/idle,sample,65536,339.988,341.154,341.732
filter/lp2/steady,sample,4194304,7.231,7.234,7.251
filter/lp2/q-ramp,sample,1048576,28.988,29.046,29.080
```

## 96000-2-svf-reciprocal

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.503,24.565,24.593
synth/p1/u1/steady-sine,sample,1048576,28.681,28.743,28.876
synth/p1/u1/q-ramp,sample,131072,159.888,160.426,161.134
synth/p1/u1/detune-ramp,sample,131072,153.537,153.936,154.763
synth/p1/u1/cutoff-ramp,sample,131072,160.052,160.445,160.854
synth/p1/u1/cutoff-envelope,sample,1048576,36.901,36.979,37.038
synth/p1/u1/bypass-envelope,sample,1048576,25.006,25.015,25.051
synth/p1/u1/idle,sample,2097152,11.496,11.510,11.554
synth/p32/u7/steady-saw,sample,32768,975.622,978.361,979.994
synth/p32/u7/steady-sine,sample,16384,1603.687,1605.386,1606.674
synth/p32/u7/q-ramp,sample,16384,1361.691,1363.178,1369.678
synth/p32/u7/detune-ramp,sample,16384,1854.170,1861.416,1874.286
synth/p32/u7/cutoff-ramp,sample,16384,1467.329,1469.266,1471.323
synth/p32/u7/cutoff-envelope,sample,16384,1405.667,1406.786,1411.182
synth/p32/u7/bypass-envelope,sample,32768,945.250,946.075,949.706
synth/p32/u7/idle,sample,65536,339.878,340.093,342.333
filter/lp2/steady,sample,4194304,5.993,6.024,6.034
filter/lp2/q-ramp,sample,1048576,28.089,28.093,28.095
```

## 96000-2-prewarp-reuse

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.430,24.453,24.474
synth/p1/u1/steady-sine,sample,1048576,30.161,30.236,30.304
synth/p1/u1/q-ramp,sample,131072,153.672,153.764,153.825
synth/p1/u1/detune-ramp,sample,131072,153.798,153.934,154.118
synth/p1/u1/cutoff-ramp,sample,131072,159.708,160.120,160.498
synth/p1/u1/cutoff-envelope,sample,524288,38.168,38.210,38.288
synth/p1/u1/bypass-envelope,sample,1048576,25.003,25.028,25.071
synth/p1/u1/idle,sample,2097152,11.474,11.503,11.526
synth/p32/u7/steady-saw,sample,32768,957.445,958.696,960.292
synth/p32/u7/steady-sine,sample,16384,1593.968,1594.711,1595.373
synth/p32/u7/q-ramp,sample,32768,1144.795,1147.861,1149.843
synth/p32/u7/detune-ramp,sample,16384,1852.406,1856.651,1873.738
synth/p32/u7/cutoff-ramp,sample,16384,1496.313,1501.507,1502.780
synth/p32/u7/cutoff-envelope,sample,16384,1438.805,1443.110,1446.925
synth/p32/u7/bypass-envelope,sample,32768,934.921,936.033,939.171
synth/p32/u7/idle,sample,65536,339.785,339.830,340.759
filter/lp2/steady,sample,4194304,7.224,7.225,7.230
filter/lp2/q-ramp,sample,1048576,22.659,22.661,22.664
```

## 96000-2-parameter-groups

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.477,24.495,24.524
synth/p1/u1/steady-sine,sample,1048576,30.243,30.366,30.443
synth/p1/u1/q-ramp,sample,262144,108.389,108.419,108.690
synth/p1/u1/detune-ramp,sample,262144,130.052,130.075,130.159
synth/p1/u1/cutoff-ramp,sample,262144,109.083,109.191,109.332
synth/p1/u1/cutoff-envelope,sample,1048576,38.204,38.256,38.318
synth/p1/u1/bypass-envelope,sample,1048576,24.978,25.004,25.046
synth/p1/u1/idle,sample,2097152,11.476,11.491,11.520
synth/p32/u7/steady-saw,sample,32768,946.220,946.672,948.001
synth/p32/u7/steady-sine,sample,16384,1589.980,1591.601,1592.296
synth/p32/u7/q-ramp,sample,16384,1336.351,1341.189,1343.494
synth/p32/u7/detune-ramp,sample,16384,1838.168,1840.992,1854.532
synth/p32/u7/cutoff-ramp,sample,16384,1448.125,1451.880,1455.831
synth/p32/u7/cutoff-envelope,sample,16384,1430.969,1435.846,1444.389
synth/p32/u7/bypass-envelope,sample,32768,923.990,924.770,927.219
synth/p32/u7/idle,sample,65536,339.927,340.042,340.318
filter/lp2/steady,sample,4194304,7.228,7.230,7.239
filter/lp2/q-ramp,sample,1048576,29.148,29.192,29.245
```

## 96000-2-bypass-modulation

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.535,24.595,24.639
synth/p1/u1/steady-sine,sample,1048576,30.171,30.195,30.280
synth/p1/u1/q-ramp,sample,131072,162.813,163.150,163.167
synth/p1/u1/detune-ramp,sample,131072,157.849,158.557,159.341
synth/p1/u1/cutoff-ramp,sample,131072,163.714,163.926,164.117
synth/p1/u1/cutoff-envelope,sample,524288,38.309,38.388,38.442
synth/p1/u1/bypass-envelope,sample,1048576,22.164,22.178,22.229
synth/p1/u1/idle,sample,2097152,11.493,11.515,11.527
synth/p32/u7/steady-saw,sample,32768,974.651,978.043,979.149
synth/p32/u7/steady-sine,sample,16384,1600.369,1601.968,1603.120
synth/p32/u7/q-ramp,sample,16384,1407.453,1409.325,1411.826
synth/p32/u7/detune-ramp,sample,16384,1840.929,1850.312,1870.779
synth/p32/u7/cutoff-ramp,sample,16384,1511.812,1514.591,1516.132
synth/p32/u7/cutoff-envelope,sample,16384,1449.407,1451.063,1456.157
synth/p32/u7/bypass-envelope,sample,32768,882.748,883.593,885.428
synth/p32/u7/idle,sample,65536,342.810,343.904,344.635
filter/lp2/steady,sample,4194304,7.231,7.236,7.236
filter/lp2/q-ramp,sample,1048576,28.966,29.057,29.123
```

## 96000-2-combined

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.821,23.904,23.950
synth/p1/u1/steady-sine,sample,1048576,29.831,29.964,30.079
synth/p1/u1/q-ramp,sample,262144,100.623,100.820,101.300
synth/p1/u1/detune-ramp,sample,262144,128.955,129.025,129.110
synth/p1/u1/cutoff-ramp,sample,262144,109.300,109.504,109.702
synth/p1/u1/cutoff-envelope,sample,1048576,37.683,37.756,37.804
synth/p1/u1/bypass-envelope,sample,1048576,21.467,21.493,21.582
synth/p1/u1/idle,sample,2097152,11.475,11.486,11.532
synth/p32/u7/steady-saw,sample,32768,820.935,821.287,822.253
synth/p32/u7/steady-sine,sample,16384,1517.212,1518.159,1518.421
synth/p32/u7/q-ramp,sample,32768,969.737,971.011,974.416
synth/p32/u7/detune-ramp,sample,16384,1625.077,1626.422,1630.924
synth/p32/u7/cutoff-ramp,sample,16384,1338.460,1346.565,1352.099
synth/p32/u7/cutoff-envelope,sample,16384,1328.654,1330.486,1338.612
synth/p32/u7/bypass-envelope,sample,32768,744.126,744.981,747.941
synth/p32/u7/idle,sample,65536,341.707,342.160,342.979
filter/lp2/steady,sample,4194304,7.225,7.226,7.228
filter/lp2/q-ramp,sample,1048576,22.659,22.661,22.663
```

## 96000-3-baseline

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.479,24.507,24.524
synth/p1/u1/steady-sine,sample,1048576,30.165,30.211,30.285
synth/p1/u1/q-ramp,sample,131072,164.063,164.381,166.547
synth/p1/u1/detune-ramp,sample,131072,158.643,158.906,160.865
synth/p1/u1/cutoff-ramp,sample,131072,165.136,165.408,166.157
synth/p1/u1/cutoff-envelope,sample,524288,38.169,38.224,38.320
synth/p1/u1/bypass-envelope,sample,1048576,24.972,25.030,25.131
synth/p1/u1/idle,sample,2097152,11.474,11.485,11.526
synth/p32/u7/steady-saw,sample,32768,946.300,946.823,948.152
synth/p32/u7/steady-sine,sample,16384,1590.980,1591.316,1594.025
synth/p32/u7/q-ramp,sample,16384,1402.512,1404.666,1405.676
synth/p32/u7/detune-ramp,sample,16384,1841.569,1844.347,1850.096
synth/p32/u7/cutoff-ramp,sample,16384,1507.174,1508.430,1512.889
synth/p32/u7/cutoff-envelope,sample,16384,1437.403,1445.247,1448.405
synth/p32/u7/bypass-envelope,sample,32768,923.853,924.708,926.615
synth/p32/u7/idle,sample,65536,340.021,340.940,344.190
filter/lp2/steady,sample,4194304,7.229,7.234,7.237
filter/lp2/q-ramp,sample,1048576,29.069,29.164,29.197
```

## 96000-3-phase-wrap

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.638,23.668,23.723
synth/p1/u1/steady-sine,sample,1048576,29.821,29.863,29.954
synth/p1/u1/q-ramp,sample,131072,154.965,155.397,156.508
synth/p1/u1/detune-ramp,sample,262144,148.872,149.202,149.841
synth/p1/u1/cutoff-ramp,sample,131072,156.198,156.597,159.150
synth/p1/u1/cutoff-envelope,sample,1048576,37.616,37.639,37.780
synth/p1/u1/bypass-envelope,sample,1048576,24.296,24.324,24.354
synth/p1/u1/idle,sample,2097152,11.476,11.479,11.502
synth/p32/u7/steady-saw,sample,32768,817.636,818.345,819.849
synth/p32/u7/steady-sine,sample,16384,1513.010,1514.143,1515.302
synth/p32/u7/q-ramp,sample,16384,1277.298,1281.881,1285.973
synth/p32/u7/detune-ramp,sample,16384,1658.670,1668.262,1672.965
synth/p32/u7/cutoff-ramp,sample,16384,1381.898,1387.682,1393.895
synth/p32/u7/cutoff-envelope,sample,16384,1323.447,1328.013,1333.183
synth/p32/u7/bypass-envelope,sample,32768,795.095,800.507,802.670
synth/p32/u7/idle,sample,65536,340.101,343.136,352.293
filter/lp2/steady,sample,4194304,7.228,7.236,7.238
filter/lp2/q-ramp,sample,1048576,28.961,29.023,29.091
```

## 96000-3-svf-reciprocal

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.463,24.492,24.539
synth/p1/u1/steady-sine,sample,1048576,28.710,28.763,28.835
synth/p1/u1/q-ramp,sample,131072,154.783,155.762,157.260
synth/p1/u1/detune-ramp,sample,262144,149.012,149.330,149.517
synth/p1/u1/cutoff-ramp,sample,131072,155.049,155.335,157.307
synth/p1/u1/cutoff-envelope,sample,1048576,36.832,36.900,36.985
synth/p1/u1/bypass-envelope,sample,1048576,25.004,25.039,25.059
synth/p1/u1/idle,sample,2097152,11.491,11.497,11.511
synth/p32/u7/steady-saw,sample,32768,962.112,963.597,965.488
synth/p32/u7/steady-sine,sample,16384,1598.989,1600.918,1603.002
synth/p32/u7/q-ramp,sample,16384,1351.236,1353.044,1353.890
synth/p32/u7/detune-ramp,sample,16384,1853.143,1859.526,1873.085
synth/p32/u7/cutoff-ramp,sample,16384,1454.884,1457.169,1458.597
synth/p32/u7/cutoff-envelope,sample,16384,1401.212,1401.801,1403.906
synth/p32/u7/bypass-envelope,sample,32768,929.227,930.639,933.825
synth/p32/u7/idle,sample,65536,340.078,340.556,341.160
filter/lp2/steady,sample,4194304,6.019,6.025,6.037
filter/lp2/q-ramp,sample,1048576,28.086,28.091,28.092
```

## 96000-3-prewarp-reuse

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.483,24.513,24.635
synth/p1/u1/steady-sine,sample,1048576,30.217,30.243,30.313
synth/p1/u1/q-ramp,sample,131072,162.659,162.908,163.007
synth/p1/u1/detune-ramp,sample,131072,162.882,162.938,162.967
synth/p1/u1/cutoff-ramp,sample,131072,168.824,169.105,169.250
synth/p1/u1/cutoff-envelope,sample,524288,38.242,38.349,38.412
synth/p1/u1/bypass-envelope,sample,1048576,25.009,25.046,25.149
synth/p1/u1/idle,sample,2097152,11.478,11.491,11.512
synth/p32/u7/steady-saw,sample,32768,946.094,947.947,952.467
synth/p32/u7/steady-sine,sample,16384,1589.934,1591.412,1593.025
synth/p32/u7/q-ramp,sample,32768,1151.192,1152.197,1153.372
synth/p32/u7/detune-ramp,sample,16384,1870.944,1875.853,1878.712
synth/p32/u7/cutoff-ramp,sample,16384,1512.245,1515.223,1517.428
synth/p32/u7/cutoff-envelope,sample,16384,1434.497,1437.357,1442.223
synth/p32/u7/bypass-envelope,sample,32768,927.269,929.702,932.766
synth/p32/u7/idle,sample,65536,339.961,340.240,341.348
filter/lp2/steady,sample,4194304,7.226,7.230,7.238
filter/lp2/q-ramp,sample,1048576,22.659,22.660,22.662
```

## 96000-3-parameter-groups

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.449,24.492,24.517
synth/p1/u1/steady-sine,sample,1048576,30.276,30.331,30.406
synth/p1/u1/q-ramp,sample,262144,108.716,108.931,109.233
synth/p1/u1/detune-ramp,sample,262144,130.869,130.915,130.991
synth/p1/u1/cutoff-ramp,sample,262144,109.637,109.741,110.063
synth/p1/u1/cutoff-envelope,sample,524288,38.187,38.293,38.501
synth/p1/u1/bypass-envelope,sample,1048576,25.042,25.132,25.231
synth/p1/u1/idle,sample,2097152,11.493,11.497,11.520
synth/p32/u7/steady-saw,sample,32768,950.439,951.981,957.017
synth/p32/u7/steady-sine,sample,16384,1596.788,1599.642,1613.971
synth/p32/u7/q-ramp,sample,16384,1337.029,1340.842,1344.419
synth/p32/u7/detune-ramp,sample,16384,1831.607,1843.236,1859.981
synth/p32/u7/cutoff-ramp,sample,16384,1441.229,1448.998,1451.444
synth/p32/u7/cutoff-envelope,sample,16384,1437.335,1443.034,1451.015
synth/p32/u7/bypass-envelope,sample,32768,927.857,929.303,931.632
synth/p32/u7/idle,sample,65536,339.658,339.900,340.432
filter/lp2/steady,sample,4194304,7.231,7.235,7.238
filter/lp2/q-ramp,sample,1048576,28.917,28.997,29.134
```

## 96000-3-bypass-modulation

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.534,24.591,24.633
synth/p1/u1/steady-sine,sample,1048576,30.130,30.185,30.232
synth/p1/u1/q-ramp,sample,131072,167.437,167.529,167.552
synth/p1/u1/detune-ramp,sample,131072,161.518,162.118,162.967
synth/p1/u1/cutoff-ramp,sample,131072,168.178,168.355,168.402
synth/p1/u1/cutoff-envelope,sample,524288,38.186,38.357,38.398
synth/p1/u1/bypass-envelope,sample,1048576,22.130,22.141,22.168
synth/p1/u1/idle,sample,2097152,11.472,11.479,11.507
synth/p32/u7/steady-saw,sample,32768,948.613,950.403,953.843
synth/p32/u7/steady-sine,sample,16384,1588.900,1591.118,1600.594
synth/p32/u7/q-ramp,sample,16384,1406.130,1407.503,1413.163
synth/p32/u7/detune-ramp,sample,16384,1845.953,1856.694,1877.533
synth/p32/u7/cutoff-ramp,sample,16384,1510.780,1514.086,1520.992
synth/p32/u7/cutoff-envelope,sample,16384,1442.475,1445.529,1447.790
synth/p32/u7/bypass-envelope,sample,32768,872.047,872.827,873.996
synth/p32/u7/idle,sample,65536,342.324,342.748,344.157
filter/lp2/steady,sample,4194304,7.229,7.236,7.242
filter/lp2/q-ramp,sample,1048576,29.086,29.203,29.221
```

## 96000-3-combined

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.850,23.886,23.906
synth/p1/u1/steady-sine,sample,1048576,29.875,29.894,30.147
synth/p1/u1/q-ramp,sample,262144,100.946,101.030,101.477
synth/p1/u1/detune-ramp,sample,262144,129.977,130.050,130.125
synth/p1/u1/cutoff-ramp,sample,262144,109.731,109.976,110.133
synth/p1/u1/cutoff-envelope,sample,1048576,37.738,37.838,37.930
synth/p1/u1/bypass-envelope,sample,1048576,21.489,21.554,21.598
synth/p1/u1/idle,sample,2097152,11.475,11.476,11.495
synth/p32/u7/steady-saw,sample,32768,821.051,821.744,822.483
synth/p32/u7/steady-sine,sample,16384,1516.813,1518.444,1518.932
synth/p32/u7/q-ramp,sample,32768,968.580,970.543,972.406
synth/p32/u7/detune-ramp,sample,16384,1627.177,1630.073,1633.476
synth/p32/u7/cutoff-ramp,sample,16384,1341.245,1344.854,1348.454
synth/p32/u7/cutoff-envelope,sample,16384,1328.818,1331.809,1335.070
synth/p32/u7/bypass-envelope,sample,32768,741.364,744.268,745.467
synth/p32/u7/idle,sample,65536,341.828,342.487,342.709
filter/lp2/steady,sample,4194304,7.225,7.227,7.229
filter/lp2/q-ramp,sample,1048576,22.833,22.836,22.841
```
