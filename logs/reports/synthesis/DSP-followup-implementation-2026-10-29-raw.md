# DSP追加改善の適用: 生データ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

[測定条件と集計](DSP-followup-implementation-2026-10-29)

## 48000-1-before

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.437,24.488,24.516
synth/p1/u1/steady-sine,sample,1048576,30.150,30.217,30.471
synth/p1/u1/q-ramp,sample,131072,154.795,155.445,156.227
synth/p1/u1/detune-ramp,sample,262144,149.892,150.634,151.319
synth/p1/u1/cutoff-ramp,sample,131072,157.899,158.387,158.891
synth/p1/u1/cutoff-envelope,sample,524288,38.149,38.265,38.335
synth/p1/u1/bypass-envelope,sample,1048576,24.962,25.002,25.032
synth/p1/u1/idle,sample,2097152,11.477,11.494,11.538
synth/p32/u7/steady-saw,sample,32768,961.359,962.153,964.758
synth/p32/u7/steady-sine,sample,16384,1597.848,1599.360,1600.824
synth/p32/u7/q-ramp,sample,16384,1489.031,1490.447,1496.601
synth/p32/u7/detune-ramp,sample,16384,1835.303,1846.950,1883.085
synth/p32/u7/cutoff-ramp,sample,16384,1562.946,1565.209,1570.967
synth/p32/u7/cutoff-envelope,sample,16384,1552.552,1555.858,1558.070
synth/p32/u7/bypass-envelope,sample,32768,933.979,936.755,938.911
synth/p32/u7/idle,sample,65536,340.685,341.625,344.954
filter/lp2/steady,sample,4194304,7.228,7.231,7.234
filter/lp2/q-ramp,sample,1048576,28.877,29.028,29.146
```

## 48000-1-after

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.948,23.962,24.002
synth/p1/u1/steady-sine,sample,1048576,29.918,29.972,30.151
synth/p1/u1/q-ramp,sample,262144,101.715,102.009,102.608
synth/p1/u1/detune-ramp,sample,262144,130.110,130.164,130.250
synth/p1/u1/cutoff-ramp,sample,262144,112.394,112.504,112.639
synth/p1/u1/cutoff-envelope,sample,1048576,37.697,37.845,38.032
synth/p1/u1/bypass-envelope,sample,1048576,21.456,21.463,21.544
synth/p1/u1/idle,sample,2097152,11.489,11.496,11.545
synth/p32/u7/steady-saw,sample,32768,821.258,821.847,822.275
synth/p32/u7/steady-sine,sample,16384,1516.309,1517.302,1518.127
synth/p32/u7/q-ramp,sample,32768,970.440,972.804,973.954
synth/p32/u7/detune-ramp,sample,16384,1624.927,1626.821,1632.215
synth/p32/u7/cutoff-ramp,sample,16384,1397.237,1402.541,1411.462
synth/p32/u7/cutoff-envelope,sample,16384,1433.865,1438.090,1446.877
synth/p32/u7/bypass-envelope,sample,32768,739.411,743.305,744.635
synth/p32/u7/idle,sample,65536,342.379,342.642,344.555
filter/lp2/steady,sample,4194304,7.223,7.223,7.224
filter/lp2/q-ramp,sample,1048576,22.661,22.662,22.664
```

## 48000-2-before

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.433,24.451,24.508
synth/p1/u1/steady-sine,sample,1048576,30.221,30.244,30.337
synth/p1/u1/q-ramp,sample,131072,154.907,155.338,156.090
synth/p1/u1/detune-ramp,sample,262144,149.909,150.199,150.535
synth/p1/u1/cutoff-ramp,sample,131072,157.951,158.347,158.822
synth/p1/u1/cutoff-envelope,sample,524288,38.141,38.184,38.255
synth/p1/u1/bypass-envelope,sample,1048576,24.994,25.016,25.066
synth/p1/u1/idle,sample,2097152,11.475,11.492,11.528
synth/p32/u7/steady-saw,sample,32768,949.834,952.166,952.869
synth/p32/u7/steady-sine,sample,16384,1594.870,1595.971,1596.905
synth/p32/u7/q-ramp,sample,16384,1479.706,1481.401,1484.143
synth/p32/u7/detune-ramp,sample,16384,1837.121,1845.599,1876.873
synth/p32/u7/cutoff-ramp,sample,16384,1551.970,1557.193,1558.737
synth/p32/u7/cutoff-envelope,sample,16384,1545.432,1546.972,1548.806
synth/p32/u7/bypass-envelope,sample,32768,928.029,929.822,930.864
synth/p32/u7/idle,sample,65536,339.982,340.653,341.929
filter/lp2/steady,sample,4194304,7.226,7.232,7.234
filter/lp2/q-ramp,sample,1048576,28.938,29.022,29.084
```

## 48000-2-after

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.920,23.946,23.986
synth/p1/u1/steady-sine,sample,1048576,29.934,29.978,30.077
synth/p1/u1/q-ramp,sample,262144,101.645,101.827,102.586
synth/p1/u1/detune-ramp,sample,262144,130.098,130.174,130.253
synth/p1/u1/cutoff-ramp,sample,262144,112.158,112.266,112.458
synth/p1/u1/cutoff-envelope,sample,1048576,37.830,37.890,37.948
synth/p1/u1/bypass-envelope,sample,1048576,21.650,21.674,21.690
synth/p1/u1/idle,sample,2097152,11.474,11.478,11.514
synth/p32/u7/steady-saw,sample,32768,821.253,821.923,823.862
synth/p32/u7/steady-sine,sample,16384,1515.758,1517.019,1517.411
synth/p32/u7/q-ramp,sample,32768,968.475,972.086,975.219
synth/p32/u7/detune-ramp,sample,16384,1626.641,1627.887,1629.985
synth/p32/u7/cutoff-ramp,sample,16384,1400.152,1402.929,1404.450
synth/p32/u7/cutoff-envelope,sample,16384,1432.734,1436.655,1446.029
synth/p32/u7/bypass-envelope,sample,32768,745.512,746.656,747.494
synth/p32/u7/idle,sample,65536,342.084,342.988,343.743
filter/lp2/steady,sample,4194304,7.223,7.224,7.225
filter/lp2/q-ramp,sample,1048576,22.659,22.661,22.666
```

## 48000-3-before

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.493,24.533,24.579
synth/p1/u1/steady-sine,sample,1048576,30.144,30.236,30.327
synth/p1/u1/q-ramp,sample,131072,160.320,160.662,161.290
synth/p1/u1/detune-ramp,sample,131072,154.684,155.378,156.113
synth/p1/u1/cutoff-ramp,sample,131072,162.699,163.185,163.867
synth/p1/u1/cutoff-envelope,sample,524288,38.268,38.313,38.347
synth/p1/u1/bypass-envelope,sample,1048576,24.982,25.014,25.041
synth/p1/u1/idle,sample,2097152,11.473,11.487,11.555
synth/p32/u7/steady-saw,sample,32768,966.551,967.084,968.647
synth/p32/u7/steady-sine,sample,16384,1595.567,1596.622,1597.703
synth/p32/u7/q-ramp,sample,16384,1492.265,1495.377,1500.578
synth/p32/u7/detune-ramp,sample,16384,1839.837,1856.901,1860.686
synth/p32/u7/cutoff-ramp,sample,16384,1566.773,1570.366,1574.490
synth/p32/u7/cutoff-envelope,sample,16384,1551.021,1556.958,1559.837
synth/p32/u7/bypass-envelope,sample,32768,941.682,944.412,944.919
synth/p32/u7/idle,sample,65536,339.927,340.314,341.055
filter/lp2/steady,sample,4194304,7.226,7.228,7.230
filter/lp2/q-ramp,sample,1048576,28.940,28.990,29.165
```

## 48000-3-after

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.866,23.897,23.986
synth/p1/u1/steady-sine,sample,1048576,29.821,29.918,30.006
synth/p1/u1/q-ramp,sample,262144,99.729,99.867,99.923
synth/p1/u1/detune-ramp,sample,262144,129.049,129.116,129.320
synth/p1/u1/cutoff-ramp,sample,262144,110.424,110.616,110.744
synth/p1/u1/cutoff-envelope,sample,1048576,37.603,37.760,37.852
synth/p1/u1/bypass-envelope,sample,1048576,21.396,21.425,21.524
synth/p1/u1/idle,sample,2097152,11.485,11.497,11.511
synth/p32/u7/steady-saw,sample,32768,818.957,821.315,822.804
synth/p32/u7/steady-sine,sample,16384,1516.953,1517.559,1519.151
synth/p32/u7/q-ramp,sample,32768,966.775,969.950,973.508
synth/p32/u7/detune-ramp,sample,16384,1625.853,1627.722,1629.161
synth/p32/u7/cutoff-ramp,sample,16384,1396.261,1397.929,1406.358
synth/p32/u7/cutoff-envelope,sample,16384,1427.709,1430.724,1436.939
synth/p32/u7/bypass-envelope,sample,32768,742.582,744.801,746.108
synth/p32/u7/idle,sample,65536,342.016,342.959,344.936
filter/lp2/steady,sample,4194304,7.224,7.224,7.225
filter/lp2/q-ramp,sample,1048576,22.659,22.661,22.665
```

## 96000-1-before

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.499,24.551,24.598
synth/p1/u1/steady-sine,sample,1048576,30.203,30.242,30.418
synth/p1/u1/q-ramp,sample,131072,160.758,160.797,161.920
synth/p1/u1/detune-ramp,sample,131072,154.685,155.452,156.110
synth/p1/u1/cutoff-ramp,sample,131072,161.716,162.535,163.014
synth/p1/u1/cutoff-envelope,sample,524288,38.293,38.395,38.440
synth/p1/u1/bypass-envelope,sample,1048576,24.991,25.029,25.063
synth/p1/u1/idle,sample,2097152,11.477,11.490,11.509
synth/p32/u7/steady-saw,sample,32768,963.477,964.622,968.960
synth/p32/u7/steady-sine,sample,16384,1595.776,1596.529,1598.646
synth/p32/u7/q-ramp,sample,16384,1403.769,1406.820,1411.047
synth/p32/u7/detune-ramp,sample,16384,1848.149,1853.758,1856.353
synth/p32/u7/cutoff-ramp,sample,16384,1506.150,1509.489,1514.184
synth/p32/u7/cutoff-envelope,sample,16384,1442.715,1447.706,1452.715
synth/p32/u7/bypass-envelope,sample,32768,940.353,943.234,945.021
synth/p32/u7/idle,sample,65536,339.916,340.074,341.852
filter/lp2/steady,sample,4194304,7.226,7.230,7.236
filter/lp2/q-ramp,sample,1048576,28.928,29.019,29.109
```

## 96000-1-after

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.822,23.888,23.913
synth/p1/u1/steady-sine,sample,1048576,29.887,29.935,30.083
synth/p1/u1/q-ramp,sample,262144,100.864,101.146,102.598
synth/p1/u1/detune-ramp,sample,262144,129.749,129.928,130.086
synth/p1/u1/cutoff-ramp,sample,262144,109.741,109.905,110.100
synth/p1/u1/cutoff-envelope,sample,1048576,37.630,37.735,37.802
synth/p1/u1/bypass-envelope,sample,1048576,21.444,21.462,21.607
synth/p1/u1/idle,sample,2097152,11.472,11.482,11.512
synth/p32/u7/steady-saw,sample,32768,819.548,821.373,821.949
synth/p32/u7/steady-sine,sample,16384,1516.270,1516.684,1517.115
synth/p32/u7/q-ramp,sample,32768,970.052,970.673,972.327
synth/p32/u7/detune-ramp,sample,16384,1624.529,1625.828,1629.701
synth/p32/u7/cutoff-ramp,sample,16384,1339.598,1344.890,1348.433
synth/p32/u7/cutoff-envelope,sample,16384,1330.494,1331.133,1336.677
synth/p32/u7/bypass-envelope,sample,32768,741.700,743.714,745.021
synth/p32/u7/idle,sample,65536,342.657,343.151,343.429
filter/lp2/steady,sample,4194304,7.223,7.223,7.225
filter/lp2/q-ramp,sample,1048576,22.833,22.836,22.838
```

## 96000-2-before

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.518,24.549,24.745
synth/p1/u1/steady-sine,sample,1048576,30.209,30.223,30.297
synth/p1/u1/q-ramp,sample,131072,164.224,164.880,165.507
synth/p1/u1/detune-ramp,sample,131072,158.773,159.384,160.530
synth/p1/u1/cutoff-ramp,sample,131072,165.703,165.943,168.061
synth/p1/u1/cutoff-envelope,sample,524288,38.146,38.238,38.306
synth/p1/u1/bypass-envelope,sample,1048576,25.006,25.017,25.041
synth/p1/u1/idle,sample,2097152,11.475,11.485,11.507
synth/p32/u7/steady-saw,sample,32768,946.370,946.995,948.342
synth/p32/u7/steady-sine,sample,16384,1590.680,1591.591,1593.008
synth/p32/u7/q-ramp,sample,16384,1402.389,1405.388,1407.031
synth/p32/u7/detune-ramp,sample,16384,1840.628,1848.412,1866.751
synth/p32/u7/cutoff-ramp,sample,16384,1506.095,1507.940,1509.430
synth/p32/u7/cutoff-envelope,sample,16384,1439.034,1443.146,1445.723
synth/p32/u7/bypass-envelope,sample,32768,923.248,924.388,927.795
synth/p32/u7/idle,sample,65536,340.065,340.334,344.880
filter/lp2/steady,sample,4194304,7.226,7.228,7.232
filter/lp2/q-ramp,sample,1048576,29.117,29.166,29.204
```

## 96000-2-after

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.842,23.896,23.931
synth/p1/u1/steady-sine,sample,1048576,29.873,29.941,30.073
synth/p1/u1/q-ramp,sample,262144,100.800,100.898,101.115
synth/p1/u1/detune-ramp,sample,262144,129.873,130.018,130.112
synth/p1/u1/cutoff-ramp,sample,262144,109.769,109.810,109.930
synth/p1/u1/cutoff-envelope,sample,1048576,37.664,37.796,37.902
synth/p1/u1/bypass-envelope,sample,1048576,21.468,21.530,21.587
synth/p1/u1/idle,sample,2097152,11.477,11.490,11.509
synth/p32/u7/steady-saw,sample,32768,819.442,820.548,822.053
synth/p32/u7/steady-sine,sample,16384,1515.511,1516.205,1517.082
synth/p32/u7/q-ramp,sample,32768,968.474,971.417,973.593
synth/p32/u7/detune-ramp,sample,16384,1626.000,1627.599,1631.612
synth/p32/u7/cutoff-ramp,sample,16384,1339.303,1342.576,1352.878
synth/p32/u7/cutoff-envelope,sample,16384,1333.619,1337.331,1342.836
synth/p32/u7/bypass-envelope,sample,32768,744.279,747.343,749.406
synth/p32/u7/idle,sample,65536,342.191,343.086,344.713
filter/lp2/steady,sample,4194304,7.223,7.224,7.225
filter/lp2/q-ramp,sample,1048576,22.835,22.837,22.838
```

## 96000-3-before

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,24.530,24.555,24.667
synth/p1/u1/steady-sine,sample,1048576,30.156,30.277,30.417
synth/p1/u1/q-ramp,sample,131072,160.023,160.203,161.148
synth/p1/u1/detune-ramp,sample,131072,154.912,155.225,156.290
synth/p1/u1/cutoff-ramp,sample,131072,161.056,161.408,161.867
synth/p1/u1/cutoff-envelope,sample,524288,38.286,38.356,38.412
synth/p1/u1/bypass-envelope,sample,1048576,25.018,25.023,25.043
synth/p1/u1/idle,sample,2097152,11.474,11.476,11.489
synth/p32/u7/steady-saw,sample,32768,964.754,966.813,968.035
synth/p32/u7/steady-sine,sample,16384,1596.026,1596.582,1597.231
synth/p32/u7/q-ramp,sample,16384,1402.779,1406.760,1410.480
synth/p32/u7/detune-ramp,sample,16384,1847.482,1860.906,1887.267
synth/p32/u7/cutoff-ramp,sample,16384,1506.938,1509.292,1510.316
synth/p32/u7/cutoff-envelope,sample,16384,1449.347,1450.635,1458.019
synth/p32/u7/bypass-envelope,sample,32768,940.838,941.665,944.776
synth/p32/u7/idle,sample,65536,339.860,339.901,341.675
filter/lp2/steady,sample,4194304,7.226,7.228,7.239
filter/lp2/q-ramp,sample,1048576,28.952,29.020,29.035
```

## 96000-3-after

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,23.900,23.948,24.033
synth/p1/u1/steady-sine,sample,1048576,29.884,29.913,30.266
synth/p1/u1/q-ramp,sample,262144,99.715,99.867,100.276
synth/p1/u1/detune-ramp,sample,262144,128.962,129.084,129.134
synth/p1/u1/cutoff-ramp,sample,262144,108.773,108.942,109.228
synth/p1/u1/cutoff-envelope,sample,1048576,37.667,37.721,37.828
synth/p1/u1/bypass-envelope,sample,1048576,21.412,21.463,21.481
synth/p1/u1/idle,sample,2097152,11.493,11.499,11.522
synth/p32/u7/steady-saw,sample,32768,820.157,821.351,822.476
synth/p32/u7/steady-sine,sample,16384,1517.347,1517.827,1518.801
synth/p32/u7/q-ramp,sample,32768,969.218,970.548,976.668
synth/p32/u7/detune-ramp,sample,16384,1626.244,1629.623,1633.385
synth/p32/u7/cutoff-ramp,sample,16384,1340.474,1341.900,1344.294
synth/p32/u7/cutoff-envelope,sample,16384,1329.228,1332.444,1339.489
synth/p32/u7/bypass-envelope,sample,32768,742.824,743.628,746.897
synth/p32/u7/idle,sample,65536,342.170,343.334,345.359
filter/lp2/steady,sample,4194304,7.224,7.226,7.232
filter/lp2/q-ramp,sample,1048576,22.658,22.663,22.664
```
