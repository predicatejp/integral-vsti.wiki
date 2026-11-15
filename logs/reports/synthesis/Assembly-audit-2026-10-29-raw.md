# アセンブリ調査・測定生データ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

単位はns/sample。各行は独立測定内の7バッチの最小・中央値・最大。集計値は3回の中央値の中央値。

## dsp / 48000 Hz / baseline / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.826,28.876,28.922
synth/p1/u1/steady-sine,sample,1048576,36.208,36.287,36.340
synth/p1/u1/q-ramp,sample,262144,122.216,122.408,122.923
synth/p1/u1/detune-ramp,sample,131072,157.298,157.631,157.945
synth/p1/u1/cutoff-ramp,sample,262144,134.832,135.062,135.814
synth/p1/u1/cutoff-envelope,sample,524288,45.661,45.754,46.312
synth/p1/u1/bypass-envelope,sample,1048576,26.053,26.111,26.157
synth/p1/u1/idle,sample,2097152,13.907,13.922,14.119
synth/p32/u7/steady-saw,sample,32768,992.628,993.536,995.143
synth/p32/u7/steady-sine,sample,16384,1835.992,1836.333,1837.584
synth/p32/u7/q-ramp,sample,32768,1170.626,1170.871,1173.760
synth/p32/u7/detune-ramp,sample,16384,2054.587,2061.409,2064.692
synth/p32/u7/cutoff-ramp,sample,16384,1697.944,1703.419,1709.948
synth/p32/u7/cutoff-envelope,sample,16384,1727.743,1731.401,1735.309
synth/p32/u7/bypass-envelope,sample,32768,895.401,899.364,901.561
synth/p32/u7/idle,sample,65536,414.369,415.802,418.937
filter/lp2/steady,sample,4194304,8.763,8.764,8.766
filter/lp2/q-ramp,sample,1048576,27.697,27.700,27.701
```

## dsp / 48000 Hz / baseline / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.868,28.907,28.953
synth/p1/u1/steady-sine,sample,1048576,36.269,36.307,36.376
synth/p1/u1/q-ramp,sample,262144,122.449,122.940,123.179
synth/p1/u1/detune-ramp,sample,131072,157.231,157.388,157.487
synth/p1/u1/cutoff-ramp,sample,262144,135.304,135.470,135.637
synth/p1/u1/cutoff-envelope,sample,524288,45.739,45.908,45.993
synth/p1/u1/bypass-envelope,sample,1048576,25.976,26.025,26.071
synth/p1/u1/idle,sample,2097152,13.929,13.954,13.988
synth/p32/u7/steady-saw,sample,32768,993.366,995.130,995.745
synth/p32/u7/steady-sine,sample,16384,1837.346,1838.175,1841.353
synth/p32/u7/q-ramp,sample,32768,1172.114,1174.358,1178.590
synth/p32/u7/detune-ramp,sample,16384,2048.456,2055.109,2065.693
synth/p32/u7/cutoff-ramp,sample,16384,1700.249,1702.116,1707.237
synth/p32/u7/cutoff-envelope,sample,16384,1730.769,1733.832,1745.604
synth/p32/u7/bypass-envelope,sample,32768,900.944,903.330,907.936
synth/p32/u7/idle,sample,65536,414.995,415.787,417.013
filter/lp2/steady,sample,4194304,8.763,8.764,8.765
filter/lp2/q-ramp,sample,1048576,27.486,27.487,27.490
```

## dsp / 48000 Hz / baseline / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.830,28.866,28.968
synth/p1/u1/steady-sine,sample,1048576,36.252,36.358,36.496
synth/p1/u1/q-ramp,sample,262144,120.255,120.354,120.497
synth/p1/u1/detune-ramp,sample,131072,155.974,156.097,156.194
synth/p1/u1/cutoff-ramp,sample,262144,133.225,133.508,133.854
synth/p1/u1/cutoff-envelope,sample,524288,45.524,45.679,45.864
synth/p1/u1/bypass-envelope,sample,1048576,25.960,25.997,26.031
synth/p1/u1/idle,sample,2097152,13.911,13.918,13.942
synth/p32/u7/steady-saw,sample,32768,992.512,993.875,995.528
synth/p32/u7/steady-sine,sample,16384,1835.538,1837.084,1838.565
synth/p32/u7/q-ramp,sample,32768,1168.808,1170.753,1177.527
synth/p32/u7/detune-ramp,sample,16384,2051.088,2058.100,2062.098
synth/p32/u7/cutoff-ramp,sample,16384,1696.741,1699.281,1707.939
synth/p32/u7/cutoff-envelope,sample,16384,1729.423,1731.807,1740.191
synth/p32/u7/bypass-envelope,sample,32768,899.926,900.698,902.586
synth/p32/u7/idle,sample,65536,415.278,415.860,418.501
filter/lp2/steady,sample,4194304,8.763,8.764,8.766
filter/lp2/q-ramp,sample,1048576,27.484,27.489,27.489
```

## dsp / 48000 Hz / lazy-conversion / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.712,28.763,28.894
synth/p1/u1/steady-sine,sample,1048576,36.194,36.272,36.401
synth/p1/u1/q-ramp,sample,524288,71.651,71.827,72.207
synth/p1/u1/detune-ramp,sample,262144,128.990,129.034,129.100
synth/p1/u1/cutoff-ramp,sample,262144,84.275,84.376,84.535
synth/p1/u1/cutoff-envelope,sample,524288,45.532,45.718,45.795
synth/p1/u1/bypass-envelope,sample,1048576,26.024,26.069,26.105
synth/p1/u1/idle,sample,2097152,13.910,13.912,13.914
synth/p32/u7/steady-saw,sample,32768,991.952,992.472,993.997
synth/p32/u7/steady-sine,sample,16384,1837.607,1838.293,1841.332
synth/p32/u7/q-ramp,sample,32768,1116.665,1118.295,1119.301
synth/p32/u7/detune-ramp,sample,16384,1956.075,1958.244,1960.181
synth/p32/u7/cutoff-ramp,sample,16384,1643.228,1646.413,1649.869
synth/p32/u7/cutoff-envelope,sample,16384,1724.928,1733.451,1741.433
synth/p32/u7/bypass-envelope,sample,32768,895.956,902.141,905.121
synth/p32/u7/idle,sample,65536,414.238,414.572,415.392
filter/lp2/steady,sample,4194304,8.760,8.762,8.764
filter/lp2/q-ramp,sample,1048576,27.696,27.698,27.702
```

## dsp / 48000 Hz / lazy-conversion / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.781,28.834,28.927
synth/p1/u1/steady-sine,sample,1048576,36.164,36.311,36.476
synth/p1/u1/q-ramp,sample,524288,71.580,71.750,72.207
synth/p1/u1/detune-ramp,sample,262144,127.801,127.903,127.941
synth/p1/u1/cutoff-ramp,sample,262144,84.148,84.538,84.750
synth/p1/u1/cutoff-envelope,sample,524288,45.518,45.727,45.852
synth/p1/u1/bypass-envelope,sample,1048576,26.028,26.055,26.138
synth/p1/u1/idle,sample,2097152,13.914,13.944,14.025
synth/p32/u7/steady-saw,sample,32768,992.117,994.299,995.054
synth/p32/u7/steady-sine,sample,16384,1836.824,1837.799,1841.077
synth/p32/u7/q-ramp,sample,32768,1116.625,1120.449,1120.921
synth/p32/u7/detune-ramp,sample,16384,1969.875,1974.558,1978.842
synth/p32/u7/cutoff-ramp,sample,16384,1637.615,1642.654,1651.616
synth/p32/u7/cutoff-envelope,sample,16384,1728.590,1733.439,1739.237
synth/p32/u7/bypass-envelope,sample,32768,900.137,901.786,903.191
synth/p32/u7/idle,sample,65536,414.342,414.999,419.815
filter/lp2/steady,sample,4194304,8.761,8.762,8.770
filter/lp2/q-ramp,sample,1048576,27.486,27.487,27.489
```

## dsp / 48000 Hz / lazy-conversion / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.807,28.878,28.957
synth/p1/u1/steady-sine,sample,1048576,36.229,36.324,36.425
synth/p1/u1/q-ramp,sample,524288,72.865,73.030,73.321
synth/p1/u1/detune-ramp,sample,262144,129.149,129.177,129.244
synth/p1/u1/cutoff-ramp,sample,262144,85.356,85.636,85.737
synth/p1/u1/cutoff-envelope,sample,524288,45.591,45.827,45.924
synth/p1/u1/bypass-envelope,sample,1048576,25.987,26.037,26.066
synth/p1/u1/idle,sample,2097152,13.923,13.926,14.027
synth/p32/u7/steady-saw,sample,32768,994.529,995.582,997.075
synth/p32/u7/steady-sine,sample,16384,1837.195,1837.960,1838.943
synth/p32/u7/q-ramp,sample,32768,1121.085,1122.222,1123.199
synth/p32/u7/detune-ramp,sample,16384,1966.294,1970.505,1976.283
synth/p32/u7/cutoff-ramp,sample,16384,1645.113,1649.245,1658.670
synth/p32/u7/cutoff-envelope,sample,16384,1729.797,1736.216,1738.657
synth/p32/u7/bypass-envelope,sample,32768,901.416,904.241,905.174
synth/p32/u7/idle,sample,65536,415.181,415.852,416.955
filter/lp2/steady,sample,4194304,8.761,8.762,8.762
filter/lp2/q-ramp,sample,1048576,27.484,27.487,27.490
```

## dsp / 48000 Hz / poly-change / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.885,28.999,29.071
synth/p1/u1/steady-sine,sample,1048576,36.323,36.346,36.560
synth/p1/u1/q-ramp,sample,262144,119.291,119.948,120.313
synth/p1/u1/detune-ramp,sample,131072,154.866,154.906,155.151
synth/p1/u1/cutoff-ramp,sample,262144,130.323,130.593,131.095
synth/p1/u1/cutoff-envelope,sample,524288,45.667,45.830,46.218
synth/p1/u1/bypass-envelope,sample,1048576,26.886,27.003,27.064
synth/p1/u1/idle,sample,2097152,13.912,13.913,13.942
synth/p32/u7/steady-saw,sample,32768,992.184,993.448,994.000
synth/p32/u7/steady-sine,sample,16384,1836.959,1838.421,1838.950
synth/p32/u7/q-ramp,sample,32768,1166.751,1169.520,1172.139
synth/p32/u7/detune-ramp,sample,16384,1966.937,1968.528,1972.117
synth/p32/u7/cutoff-ramp,sample,16384,1692.371,1697.965,1700.876
synth/p32/u7/cutoff-envelope,sample,16384,1737.431,1739.626,1740.638
synth/p32/u7/bypass-envelope,sample,32768,895.344,896.781,900.582
synth/p32/u7/idle,sample,65536,414.791,415.189,417.354
filter/lp2/steady,sample,4194304,8.760,8.761,8.762
filter/lp2/q-ramp,sample,1048576,27.697,27.701,27.705
```

## dsp / 48000 Hz / poly-change / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.813,28.868,28.926
synth/p1/u1/steady-sine,sample,1048576,36.240,36.279,36.343
synth/p1/u1/q-ramp,sample,262144,118.942,119.035,119.839
synth/p1/u1/detune-ramp,sample,131072,153.162,153.234,153.360
synth/p1/u1/cutoff-ramp,sample,262144,130.277,130.560,131.266
synth/p1/u1/cutoff-envelope,sample,524288,45.670,45.719,45.991
synth/p1/u1/bypass-envelope,sample,1048576,26.018,26.031,26.100
synth/p1/u1/idle,sample,2097152,13.911,13.913,13.917
synth/p32/u7/steady-saw,sample,32768,992.357,994.818,996.449
synth/p32/u7/steady-sine,sample,16384,1838.608,1839.226,1839.891
synth/p32/u7/q-ramp,sample,32768,1167.515,1168.269,1170.977
synth/p32/u7/detune-ramp,sample,16384,1965.487,1967.738,1973.087
synth/p32/u7/cutoff-ramp,sample,16384,1690.498,1695.636,1705.328
synth/p32/u7/cutoff-envelope,sample,16384,1733.538,1737.205,1749.301
synth/p32/u7/bypass-envelope,sample,32768,892.889,897.206,900.062
synth/p32/u7/idle,sample,65536,414.459,414.824,415.198
filter/lp2/steady,sample,4194304,8.762,8.763,8.763
filter/lp2/q-ramp,sample,1048576,27.483,27.487,27.489
```

## dsp / 48000 Hz / poly-change / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.925,28.957,29.001
synth/p1/u1/steady-sine,sample,1048576,36.263,36.301,36.339
synth/p1/u1/q-ramp,sample,262144,117.601,117.620,117.836
synth/p1/u1/detune-ramp,sample,131072,153.531,153.560,153.606
synth/p1/u1/cutoff-ramp,sample,262144,129.693,129.923,130.139
synth/p1/u1/cutoff-envelope,sample,524288,45.540,45.751,45.796
synth/p1/u1/bypass-envelope,sample,1048576,25.951,25.991,26.023
synth/p1/u1/idle,sample,2097152,13.913,13.914,13.922
synth/p32/u7/steady-saw,sample,32768,993.018,994.164,994.411
synth/p32/u7/steady-sine,sample,16384,1839.677,1839.931,1840.956
synth/p32/u7/q-ramp,sample,32768,1165.172,1167.590,1169.716
synth/p32/u7/detune-ramp,sample,16384,1966.762,1967.777,1971.116
synth/p32/u7/cutoff-ramp,sample,16384,1682.570,1696.745,1705.105
synth/p32/u7/cutoff-envelope,sample,16384,1733.326,1737.233,1749.998
synth/p32/u7/bypass-envelope,sample,32768,898.276,899.641,902.144
synth/p32/u7/idle,sample,65536,415.850,416.339,417.559
filter/lp2/steady,sample,4194304,8.761,8.763,8.764
filter/lp2/q-ramp,sample,1048576,27.484,27.486,27.489
```

## dsp / 48000 Hz / fmod-fast / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.861,28.883,28.895
synth/p1/u1/steady-sine,sample,1048576,36.144,36.195,36.235
synth/p1/u1/q-ramp,sample,262144,123.661,123.862,124.033
synth/p1/u1/detune-ramp,sample,131072,155.759,155.858,156.011
synth/p1/u1/cutoff-ramp,sample,262144,136.320,136.442,136.504
synth/p1/u1/cutoff-envelope,sample,524288,45.834,45.964,46.144
synth/p1/u1/bypass-envelope,sample,1048576,25.992,26.087,26.172
synth/p1/u1/idle,sample,2097152,13.913,13.917,14.168
synth/p32/u7/steady-saw,sample,32768,996.872,998.842,999.443
synth/p32/u7/steady-sine,sample,16384,1837.754,1840.074,1844.108
synth/p32/u7/q-ramp,sample,32768,1172.748,1176.240,1181.076
synth/p32/u7/detune-ramp,sample,16384,1778.390,1781.311,1782.962
synth/p32/u7/cutoff-ramp,sample,16384,1694.552,1697.595,1705.430
synth/p32/u7/cutoff-envelope,sample,16384,1739.523,1746.043,1751.788
synth/p32/u7/bypass-envelope,sample,32768,901.793,903.503,905.169
synth/p32/u7/idle,sample,65536,412.194,412.502,413.198
filter/lp2/steady,sample,4194304,8.761,8.762,8.779
filter/lp2/q-ramp,sample,1048576,27.486,27.488,27.495
```

## dsp / 48000 Hz / fmod-fast / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.766,28.778,28.823
synth/p1/u1/steady-sine,sample,1048576,36.111,36.205,36.326
synth/p1/u1/q-ramp,sample,262144,123.152,123.405,123.572
synth/p1/u1/detune-ramp,sample,131072,155.761,155.844,156.093
synth/p1/u1/cutoff-ramp,sample,262144,135.662,135.849,136.256
synth/p1/u1/cutoff-envelope,sample,524288,45.603,45.778,45.915
synth/p1/u1/bypass-envelope,sample,1048576,26.109,26.173,26.243
synth/p1/u1/idle,sample,2097152,13.913,13.914,13.937
synth/p32/u7/steady-saw,sample,32768,997.612,998.757,999.342
synth/p32/u7/steady-sine,sample,16384,1834.705,1841.876,1843.849
synth/p32/u7/q-ramp,sample,32768,1173.159,1176.061,1177.727
synth/p32/u7/detune-ramp,sample,16384,1780.835,1783.400,1787.411
synth/p32/u7/cutoff-ramp,sample,16384,1688.776,1693.113,1700.617
synth/p32/u7/cutoff-envelope,sample,16384,1736.956,1740.519,1746.979
synth/p32/u7/bypass-envelope,sample,32768,899.794,900.989,902.217
synth/p32/u7/idle,sample,65536,411.920,412.237,413.158
filter/lp2/steady,sample,4194304,8.761,8.763,8.764
filter/lp2/q-ramp,sample,1048576,27.697,27.699,27.701
```

## dsp / 48000 Hz / fmod-fast / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.748,28.784,28.887
synth/p1/u1/steady-sine,sample,1048576,36.114,36.226,36.374
synth/p1/u1/q-ramp,sample,262144,123.033,123.163,123.734
synth/p1/u1/detune-ramp,sample,131072,154.884,154.988,155.154
synth/p1/u1/cutoff-ramp,sample,262144,135.449,135.583,135.780
synth/p1/u1/cutoff-envelope,sample,524288,45.682,45.787,46.018
synth/p1/u1/bypass-envelope,sample,1048576,26.107,26.151,26.239
synth/p1/u1/idle,sample,2097152,13.920,13.927,13.958
synth/p32/u7/steady-saw,sample,32768,995.575,996.154,999.128
synth/p32/u7/steady-sine,sample,16384,1836.533,1840.669,1842.530
synth/p32/u7/q-ramp,sample,32768,1171.981,1175.679,1177.847
synth/p32/u7/detune-ramp,sample,16384,1777.570,1782.432,1788.436
synth/p32/u7/cutoff-ramp,sample,16384,1686.725,1692.073,1696.965
synth/p32/u7/cutoff-envelope,sample,16384,1733.566,1739.118,1742.380
synth/p32/u7/bypass-envelope,sample,32768,900.366,901.000,901.995
synth/p32/u7/idle,sample,65536,412.127,412.365,413.070
filter/lp2/steady,sample,4194304,8.761,8.762,8.764
filter/lp2/q-ramp,sample,1048576,27.484,27.489,27.491
```

## dsp / 48000 Hz / inline-envelope / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.204,27.261,27.278
synth/p1/u1/steady-sine,sample,1048576,34.982,35.002,35.038
synth/p1/u1/q-ramp,sample,262144,119.846,120.065,120.826
synth/p1/u1/detune-ramp,sample,131072,154.485,154.635,154.825
synth/p1/u1/cutoff-ramp,sample,262144,132.788,132.839,133.057
synth/p1/u1/cutoff-envelope,sample,524288,44.155,44.187,44.381
synth/p1/u1/bypass-envelope,sample,1048576,24.165,24.180,24.254
synth/p1/u1/idle,sample,2097152,12.632,12.667,12.831
synth/p32/u7/steady-saw,sample,32768,947.680,948.427,949.527
synth/p32/u7/steady-sine,sample,16384,1765.811,1766.495,1766.846
synth/p32/u7/q-ramp,sample,32768,1113.932,1115.416,1121.299
synth/p32/u7/detune-ramp,sample,16384,1950.441,1953.988,1961.918
synth/p32/u7/cutoff-ramp,sample,16384,1647.531,1655.289,1668.751
synth/p32/u7/cutoff-envelope,sample,16384,1681.475,1685.501,1687.619
synth/p32/u7/bypass-envelope,sample,32768,833.315,835.364,836.664
synth/p32/u7/idle,sample,65536,374.169,376.408,382.207
filter/lp2/steady,sample,4194304,8.763,8.764,8.765
filter/lp2/q-ramp,sample,1048576,27.484,27.489,27.490
```

## dsp / 48000 Hz / inline-envelope / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.308,27.341,27.387
synth/p1/u1/steady-sine,sample,1048576,35.010,35.036,35.137
synth/p1/u1/q-ramp,sample,262144,120.361,120.523,120.787
synth/p1/u1/detune-ramp,sample,131072,156.188,156.363,156.506
synth/p1/u1/cutoff-ramp,sample,262144,133.122,133.396,133.774
synth/p1/u1/cutoff-envelope,sample,524288,44.344,44.423,44.468
synth/p1/u1/bypass-envelope,sample,1048576,24.132,24.198,24.248
synth/p1/u1/idle,sample,2097152,12.676,12.764,12.865
synth/p32/u7/steady-saw,sample,32768,948.345,948.487,949.874
synth/p32/u7/steady-sine,sample,16384,1766.440,1766.953,1767.321
synth/p32/u7/q-ramp,sample,32768,1116.448,1117.700,1119.873
synth/p32/u7/detune-ramp,sample,16384,1954.079,1959.007,1963.748
synth/p32/u7/cutoff-ramp,sample,16384,1656.299,1664.699,1674.739
synth/p32/u7/cutoff-envelope,sample,16384,1689.389,1694.023,1698.409
synth/p32/u7/bypass-envelope,sample,32768,836.856,839.151,840.228
synth/p32/u7/idle,sample,65536,373.595,376.815,379.119
filter/lp2/steady,sample,4194304,8.763,8.764,8.765
filter/lp2/q-ramp,sample,1048576,27.484,27.487,27.489
```

## dsp / 48000 Hz / inline-envelope / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.279,27.329,27.346
synth/p1/u1/steady-sine,sample,1048576,35.030,35.074,35.157
synth/p1/u1/q-ramp,sample,262144,121.836,122.124,123.328
synth/p1/u1/detune-ramp,sample,131072,156.456,156.611,157.001
synth/p1/u1/cutoff-ramp,sample,262144,134.683,134.836,135.498
synth/p1/u1/cutoff-envelope,sample,524288,44.358,44.447,44.708
synth/p1/u1/bypass-envelope,sample,1048576,24.156,24.233,24.259
synth/p1/u1/idle,sample,2097152,12.635,12.705,12.793
synth/p32/u7/steady-saw,sample,32768,947.678,948.337,948.673
synth/p32/u7/steady-sine,sample,16384,1767.104,1767.695,1768.365
synth/p32/u7/q-ramp,sample,32768,1116.792,1118.492,1121.221
synth/p32/u7/detune-ramp,sample,16384,1946.400,1951.025,1954.565
synth/p32/u7/cutoff-ramp,sample,16384,1662.804,1668.043,1670.868
synth/p32/u7/cutoff-envelope,sample,16384,1689.559,1690.581,1693.811
synth/p32/u7/bypass-envelope,sample,32768,837.017,837.962,840.335
synth/p32/u7/idle,sample,65536,374.402,376.670,378.703
filter/lp2/steady,sample,4194304,8.761,8.764,8.765
filter/lp2/q-ramp,sample,1048576,27.484,27.486,27.508
```

## dsp / 48000 Hz / combined / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.562,27.588,27.602
synth/p1/u1/steady-sine,sample,1048576,35.076,35.131,35.156
synth/p1/u1/q-ramp,sample,524288,67.969,68.044,68.079
synth/p1/u1/detune-ramp,sample,262144,123.816,123.856,123.893
synth/p1/u1/cutoff-ramp,sample,262144,80.427,80.601,81.528
synth/p1/u1/cutoff-envelope,sample,524288,44.341,44.402,44.523
synth/p1/u1/bypass-envelope,sample,1048576,24.368,24.388,24.423
synth/p1/u1/idle,sample,2097152,12.799,12.977,13.104
synth/p32/u7/steady-saw,sample,32768,951.501,953.244,955.928
synth/p32/u7/steady-sine,sample,16384,1774.830,1776.124,1776.795
synth/p32/u7/q-ramp,sample,32768,1065.543,1068.133,1071.190
synth/p32/u7/detune-ramp,sample,16384,1695.654,1698.336,1699.099
synth/p32/u7/cutoff-ramp,sample,16384,1587.621,1590.542,1599.807
synth/p32/u7/cutoff-envelope,sample,16384,1694.389,1696.052,1701.217
synth/p32/u7/bypass-envelope,sample,32768,842.238,843.549,846.216
synth/p32/u7/idle,sample,65536,384.134,386.702,395.909
filter/lp2/steady,sample,4194304,8.761,8.763,8.768
filter/lp2/q-ramp,sample,1048576,27.484,27.486,27.488
```

## dsp / 48000 Hz / combined / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.505,27.523,27.560
synth/p1/u1/steady-sine,sample,1048576,35.061,35.097,35.159
synth/p1/u1/q-ramp,sample,524288,67.300,67.450,67.502
synth/p1/u1/detune-ramp,sample,262144,122.557,122.613,122.629
synth/p1/u1/cutoff-ramp,sample,262144,79.814,79.982,80.022
synth/p1/u1/cutoff-envelope,sample,524288,44.086,44.216,44.250
synth/p1/u1/bypass-envelope,sample,1048576,24.398,24.432,24.503
synth/p1/u1/idle,sample,2097152,12.768,12.887,13.101
synth/p32/u7/steady-saw,sample,32768,950.970,951.472,951.950
synth/p32/u7/steady-sine,sample,16384,1775.273,1775.826,1776.127
synth/p32/u7/q-ramp,sample,32768,1063.198,1064.124,1067.176
synth/p32/u7/detune-ramp,sample,16384,1695.728,1698.757,1701.829
synth/p32/u7/cutoff-ramp,sample,16384,1587.904,1592.201,1603.422
synth/p32/u7/cutoff-envelope,sample,16384,1686.736,1693.409,1696.641
synth/p32/u7/bypass-envelope,sample,32768,837.979,839.415,840.240
synth/p32/u7/idle,sample,65536,378.894,380.489,386.674
filter/lp2/steady,sample,4194304,8.763,8.764,8.766
filter/lp2/q-ramp,sample,1048576,27.484,27.489,27.493
```

## dsp / 48000 Hz / combined / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.527,27.548,27.577
synth/p1/u1/steady-sine,sample,1048576,35.136,35.172,35.198
synth/p1/u1/q-ramp,sample,524288,67.207,67.420,67.589
synth/p1/u1/detune-ramp,sample,262144,122.935,123.008,123.059
synth/p1/u1/cutoff-ramp,sample,262144,79.950,80.052,80.194
synth/p1/u1/cutoff-envelope,sample,524288,44.172,44.311,44.479
synth/p1/u1/bypass-envelope,sample,1048576,24.399,24.413,24.442
synth/p1/u1/idle,sample,2097152,12.814,12.889,13.084
synth/p32/u7/steady-saw,sample,32768,950.285,951.159,952.729
synth/p32/u7/steady-sine,sample,16384,1774.610,1774.910,1776.682
synth/p32/u7/q-ramp,sample,32768,1061.970,1063.784,1068.772
synth/p32/u7/detune-ramp,sample,16384,1698.534,1700.241,1701.474
synth/p32/u7/cutoff-ramp,sample,16384,1578.267,1583.627,1599.945
synth/p32/u7/cutoff-envelope,sample,16384,1686.573,1688.148,1695.949
synth/p32/u7/bypass-envelope,sample,32768,838.274,839.378,841.118
synth/p32/u7/idle,sample,65536,384.775,391.640,397.554
filter/lp2/steady,sample,4194304,8.762,8.763,8.765
filter/lp2/q-ramp,sample,1048576,27.484,27.484,27.489
```

## dsp / 96000 Hz / baseline / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.757,28.801,28.883
synth/p1/u1/steady-sine,sample,1048576,36.173,36.255,36.331
synth/p1/u1/q-ramp,sample,262144,121.755,122.286,122.534
synth/p1/u1/detune-ramp,sample,131072,157.160,157.341,157.691
synth/p1/u1/cutoff-ramp,sample,262144,132.496,132.605,132.977
synth/p1/u1/cutoff-envelope,sample,524288,45.604,45.863,46.033
synth/p1/u1/bypass-envelope,sample,1048576,26.002,26.083,26.112
synth/p1/u1/idle,sample,2097152,13.926,13.960,13.978
synth/p32/u7/steady-saw,sample,32768,993.777,993.996,995.528
synth/p32/u7/steady-sine,sample,16384,1835.797,1836.323,1837.771
synth/p32/u7/q-ramp,sample,32768,1168.510,1170.586,1174.023
synth/p32/u7/detune-ramp,sample,16384,2058.009,2062.068,2067.776
synth/p32/u7/cutoff-ramp,sample,16384,1627.120,1631.377,1637.707
synth/p32/u7/cutoff-envelope,sample,16384,1606.089,1613.872,1619.168
synth/p32/u7/bypass-envelope,sample,32768,898.882,901.519,904.717
synth/p32/u7/idle,sample,65536,414.884,417.094,418.540
filter/lp2/steady,sample,4194304,8.762,8.764,8.765
filter/lp2/q-ramp,sample,1048576,27.699,27.701,27.703
```

## dsp / 96000 Hz / baseline / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.840,28.872,28.952
synth/p1/u1/steady-sine,sample,1048576,36.220,36.270,36.348
synth/p1/u1/q-ramp,sample,262144,120.311,120.521,120.745
synth/p1/u1/detune-ramp,sample,131072,156.157,156.201,156.281
synth/p1/u1/cutoff-ramp,sample,262144,131.471,131.609,131.753
synth/p1/u1/cutoff-envelope,sample,524288,45.547,45.733,45.847
synth/p1/u1/bypass-envelope,sample,1048576,25.949,26.021,26.098
synth/p1/u1/idle,sample,2097152,13.929,13.938,13.977
synth/p32/u7/steady-saw,sample,32768,990.687,992.868,993.884
synth/p32/u7/steady-sine,sample,16384,1834.783,1836.243,1838.150
synth/p32/u7/q-ramp,sample,32768,1168.128,1171.288,1174.856
synth/p32/u7/detune-ramp,sample,16384,2039.367,2047.350,2050.912
synth/p32/u7/cutoff-ramp,sample,16384,1627.215,1633.732,1640.130
synth/p32/u7/cutoff-envelope,sample,16384,1609.246,1614.795,1617.021
synth/p32/u7/bypass-envelope,sample,32768,899.230,901.475,905.399
synth/p32/u7/idle,sample,65536,415.063,416.255,416.528
filter/lp2/steady,sample,4194304,8.763,8.763,8.765
filter/lp2/q-ramp,sample,1048576,27.484,27.487,27.492
```

## dsp / 96000 Hz / baseline / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.826,28.857,28.894
synth/p1/u1/steady-sine,sample,1048576,36.184,36.266,36.344
synth/p1/u1/q-ramp,sample,262144,123.260,123.777,124.604
synth/p1/u1/detune-ramp,sample,131072,156.680,156.765,156.951
synth/p1/u1/cutoff-ramp,sample,262144,133.852,134.092,134.648
synth/p1/u1/cutoff-envelope,sample,524288,45.657,45.797,45.919
synth/p1/u1/bypass-envelope,sample,1048576,26.019,26.030,26.077
synth/p1/u1/idle,sample,2097152,13.922,13.950,13.965
synth/p32/u7/steady-saw,sample,32768,993.554,993.893,996.459
synth/p32/u7/steady-sine,sample,16384,1835.685,1836.703,1837.097
synth/p32/u7/q-ramp,sample,32768,1170.526,1173.122,1177.323
synth/p32/u7/detune-ramp,sample,16384,2048.431,2063.127,2067.680
synth/p32/u7/cutoff-ramp,sample,16384,1628.374,1635.212,1643.722
synth/p32/u7/cutoff-envelope,sample,16384,1610.000,1612.831,1617.234
synth/p32/u7/bypass-envelope,sample,32768,899.235,901.041,906.065
synth/p32/u7/idle,sample,65536,415.019,415.664,417.660
filter/lp2/steady,sample,4194304,8.763,8.764,8.765
filter/lp2/q-ramp,sample,1048576,27.486,27.489,27.495
```

## dsp / 96000 Hz / lazy-conversion / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.760,28.804,28.859
synth/p1/u1/steady-sine,sample,1048576,36.263,36.421,36.463
synth/p1/u1/q-ramp,sample,524288,71.712,71.734,72.001
synth/p1/u1/detune-ramp,sample,262144,127.840,127.912,127.944
synth/p1/u1/cutoff-ramp,sample,262144,82.484,82.563,83.128
synth/p1/u1/cutoff-envelope,sample,524288,45.596,45.810,45.885
synth/p1/u1/bypass-envelope,sample,1048576,26.055,26.106,26.292
synth/p1/u1/idle,sample,2097152,13.916,13.921,13.982
synth/p32/u7/steady-saw,sample,32768,992.029,993.362,995.441
synth/p32/u7/steady-sine,sample,16384,1837.792,1838.282,1839.134
synth/p32/u7/q-ramp,sample,32768,1117.656,1119.114,1121.573
synth/p32/u7/detune-ramp,sample,16384,1968.825,1973.729,1978.147
synth/p32/u7/cutoff-ramp,sample,16384,1575.915,1578.324,1584.133
synth/p32/u7/cutoff-envelope,sample,16384,1605.289,1610.806,1617.910
synth/p32/u7/bypass-envelope,sample,32768,898.143,901.511,902.710
synth/p32/u7/idle,sample,65536,414.926,415.835,418.114
filter/lp2/steady,sample,4194304,8.761,8.762,8.764
filter/lp2/q-ramp,sample,1048576,27.485,27.486,27.488
```

## dsp / 96000 Hz / lazy-conversion / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.777,28.790,28.944
synth/p1/u1/steady-sine,sample,1048576,36.217,36.408,36.426
synth/p1/u1/q-ramp,sample,524288,71.676,71.722,71.934
synth/p1/u1/detune-ramp,sample,262144,127.792,127.851,127.907
synth/p1/u1/cutoff-ramp,sample,262144,82.091,82.913,83.237
synth/p1/u1/cutoff-envelope,sample,524288,45.666,45.697,45.893
synth/p1/u1/bypass-envelope,sample,1048576,25.983,26.064,26.183
synth/p1/u1/idle,sample,2097152,13.914,13.950,14.023
synth/p32/u7/steady-saw,sample,32768,991.796,994.010,994.979
synth/p32/u7/steady-sine,sample,16384,1836.705,1838.259,1838.692
synth/p32/u7/q-ramp,sample,32768,1115.689,1118.236,1120.312
synth/p32/u7/detune-ramp,sample,16384,1971.973,1975.375,1989.544
synth/p32/u7/cutoff-ramp,sample,16384,1573.793,1577.310,1580.444
synth/p32/u7/cutoff-envelope,sample,16384,1603.279,1609.483,1618.001
synth/p32/u7/bypass-envelope,sample,32768,898.888,900.824,901.689
synth/p32/u7/idle,sample,65536,414.556,415.003,416.334
filter/lp2/steady,sample,4194304,8.761,8.762,8.762
filter/lp2/q-ramp,sample,1048576,27.484,27.487,27.488
```

## dsp / 96000 Hz / lazy-conversion / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.794,28.860,28.937
synth/p1/u1/steady-sine,sample,1048576,36.247,36.339,36.409
synth/p1/u1/q-ramp,sample,524288,71.227,71.396,71.822
synth/p1/u1/detune-ramp,sample,262144,128.157,128.173,128.221
synth/p1/u1/cutoff-ramp,sample,262144,82.046,82.098,82.158
synth/p1/u1/cutoff-envelope,sample,524288,45.567,45.650,45.747
synth/p1/u1/bypass-envelope,sample,1048576,25.936,25.970,25.989
synth/p1/u1/idle,sample,2097152,13.917,13.925,14.189
synth/p32/u7/steady-saw,sample,32768,992.218,993.513,995.809
synth/p32/u7/steady-sine,sample,16384,1837.549,1839.096,1840.429
synth/p32/u7/q-ramp,sample,32768,1119.651,1121.112,1123.865
synth/p32/u7/detune-ramp,sample,16384,1969.928,1975.074,1980.863
synth/p32/u7/cutoff-ramp,sample,16384,1574.829,1575.817,1580.790
synth/p32/u7/cutoff-envelope,sample,16384,1607.321,1608.123,1614.645
synth/p32/u7/bypass-envelope,sample,32768,902.109,903.196,904.411
synth/p32/u7/idle,sample,65536,414.912,416.985,420.257
filter/lp2/steady,sample,4194304,8.761,8.762,8.763
filter/lp2/q-ramp,sample,1048576,27.484,27.487,27.489
```

## dsp / 96000 Hz / poly-change / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.782,28.813,28.896
synth/p1/u1/steady-sine,sample,1048576,36.223,36.293,36.335
synth/p1/u1/q-ramp,sample,262144,119.164,119.302,120.604
synth/p1/u1/detune-ramp,sample,131072,154.837,154.898,155.014
synth/p1/u1/cutoff-ramp,sample,262144,128.476,128.604,128.984
synth/p1/u1/cutoff-envelope,sample,524288,45.577,45.730,46.000
synth/p1/u1/bypass-envelope,sample,1048576,25.988,26.031,26.076
synth/p1/u1/idle,sample,2097152,13.921,13.944,13.959
synth/p32/u7/steady-saw,sample,32768,992.011,993.423,994.444
synth/p32/u7/steady-sine,sample,16384,1837.999,1838.659,1838.922
synth/p32/u7/q-ramp,sample,32768,1166.634,1168.279,1169.706
synth/p32/u7/detune-ramp,sample,16384,1965.706,1970.430,1972.663
synth/p32/u7/cutoff-ramp,sample,16384,1621.256,1627.788,1631.243
synth/p32/u7/cutoff-envelope,sample,16384,1607.236,1613.616,1620.136
synth/p32/u7/bypass-envelope,sample,32768,894.346,897.024,900.333
synth/p32/u7/idle,sample,65536,414.964,416.431,418.319
filter/lp2/steady,sample,4194304,8.761,8.762,8.763
filter/lp2/q-ramp,sample,1048576,27.697,27.700,27.701
```

## dsp / 96000 Hz / poly-change / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.849,28.921,28.953
synth/p1/u1/steady-sine,sample,1048576,36.267,36.312,36.477
synth/p1/u1/q-ramp,sample,262144,117.574,117.720,117.849
synth/p1/u1/detune-ramp,sample,131072,153.552,153.595,153.716
synth/p1/u1/cutoff-ramp,sample,262144,127.626,127.978,128.119
synth/p1/u1/cutoff-envelope,sample,524288,45.632,45.743,46.044
synth/p1/u1/bypass-envelope,sample,1048576,25.939,25.961,25.975
synth/p1/u1/idle,sample,2097152,13.939,13.952,13.958
synth/p32/u7/steady-saw,sample,32768,992.707,994.866,995.885
synth/p32/u7/steady-sine,sample,16384,1837.220,1838.051,1838.986
synth/p32/u7/q-ramp,sample,32768,1165.013,1168.698,1169.225
synth/p32/u7/detune-ramp,sample,16384,1968.275,1974.606,1981.046
synth/p32/u7/cutoff-ramp,sample,16384,1617.885,1625.430,1630.721
synth/p32/u7/cutoff-envelope,sample,16384,1607.165,1617.769,1620.045
synth/p32/u7/bypass-envelope,sample,32768,898.566,899.403,902.315
synth/p32/u7/idle,sample,65536,415.076,415.455,415.891
filter/lp2/steady,sample,4194304,8.761,8.763,8.763
filter/lp2/q-ramp,sample,1048576,27.484,27.486,27.488
```

## dsp / 96000 Hz / poly-change / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.874,28.988,29.040
synth/p1/u1/steady-sine,sample,1048576,36.191,36.285,36.326
synth/p1/u1/q-ramp,sample,262144,117.645,117.838,117.999
synth/p1/u1/detune-ramp,sample,131072,153.456,153.570,153.617
synth/p1/u1/cutoff-ramp,sample,262144,127.758,128.023,128.343
synth/p1/u1/cutoff-envelope,sample,524288,45.598,45.662,45.898
synth/p1/u1/bypass-envelope,sample,1048576,25.948,25.982,26.044
synth/p1/u1/idle,sample,2097152,13.918,13.923,13.931
synth/p32/u7/steady-saw,sample,32768,994.538,995.623,996.684
synth/p32/u7/steady-sine,sample,16384,1837.856,1838.497,1840.729
synth/p32/u7/q-ramp,sample,32768,1165.357,1168.253,1170.479
synth/p32/u7/detune-ramp,sample,16384,1966.008,1973.179,1995.071
synth/p32/u7/cutoff-ramp,sample,16384,1619.965,1622.362,1625.568
synth/p32/u7/cutoff-envelope,sample,16384,1606.255,1613.215,1615.747
synth/p32/u7/bypass-envelope,sample,32768,898.671,899.758,901.627
synth/p32/u7/idle,sample,65536,414.893,415.816,417.680
filter/lp2/steady,sample,4194304,8.761,8.762,8.763
filter/lp2/q-ramp,sample,1048576,27.484,27.487,27.488
```

## dsp / 96000 Hz / fmod-fast / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.762,28.795,28.831
synth/p1/u1/steady-sine,sample,1048576,36.098,36.184,36.289
synth/p1/u1/q-ramp,sample,262144,123.175,123.240,123.329
synth/p1/u1/detune-ramp,sample,131072,154.775,154.930,155.096
synth/p1/u1/cutoff-ramp,sample,262144,133.341,133.441,133.781
synth/p1/u1/cutoff-envelope,sample,524288,45.586,45.781,45.922
synth/p1/u1/bypass-envelope,sample,1048576,26.108,26.133,26.161
synth/p1/u1/idle,sample,2097152,13.920,13.925,13.956
synth/p32/u7/steady-saw,sample,32768,996.597,998.256,999.310
synth/p32/u7/steady-sine,sample,16384,1838.393,1839.873,1842.078
synth/p32/u7/q-ramp,sample,32768,1176.231,1178.484,1184.756
synth/p32/u7/detune-ramp,sample,16384,1780.074,1783.249,1788.203
synth/p32/u7/cutoff-ramp,sample,16384,1622.389,1627.708,1631.737
synth/p32/u7/cutoff-envelope,sample,16384,1606.909,1617.407,1621.151
synth/p32/u7/bypass-envelope,sample,32768,898.648,900.417,901.239
synth/p32/u7/idle,sample,65536,412.069,412.474,415.813
filter/lp2/steady,sample,4194304,8.760,8.762,8.764
filter/lp2/q-ramp,sample,1048576,27.484,27.487,27.493
```

## dsp / 96000 Hz / fmod-fast / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.765,28.779,28.817
synth/p1/u1/steady-sine,sample,1048576,36.139,36.208,36.259
synth/p1/u1/q-ramp,sample,262144,123.225,123.501,123.715
synth/p1/u1/detune-ramp,sample,131072,155.649,155.793,156.067
synth/p1/u1/cutoff-ramp,sample,262144,133.404,133.469,133.695
synth/p1/u1/cutoff-envelope,sample,524288,45.652,45.822,45.966
synth/p1/u1/bypass-envelope,sample,1048576,26.115,26.165,26.239
synth/p1/u1/idle,sample,2097152,13.917,13.923,13.982
synth/p32/u7/steady-saw,sample,32768,997.040,998.363,998.825
synth/p32/u7/steady-sine,sample,16384,1838.292,1840.622,1841.955
synth/p32/u7/q-ramp,sample,32768,1173.063,1175.228,1177.382
synth/p32/u7/detune-ramp,sample,16384,1777.375,1780.280,1784.752
synth/p32/u7/cutoff-ramp,sample,16384,1619.354,1625.185,1631.574
synth/p32/u7/cutoff-envelope,sample,16384,1613.428,1615.437,1619.822
synth/p32/u7/bypass-envelope,sample,32768,899.097,900.372,900.989
synth/p32/u7/idle,sample,65536,412.307,412.423,412.946
filter/lp2/steady,sample,4194304,8.762,8.763,8.764
filter/lp2/q-ramp,sample,1048576,27.696,27.698,27.701
```

## dsp / 96000 Hz / fmod-fast / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,28.849,28.868,28.908
synth/p1/u1/steady-sine,sample,1048576,36.181,36.296,36.385
synth/p1/u1/q-ramp,sample,262144,121.213,121.290,121.519
synth/p1/u1/detune-ramp,sample,131072,154.959,155.016,155.294
synth/p1/u1/cutoff-ramp,sample,262144,131.629,131.978,132.515
synth/p1/u1/cutoff-envelope,sample,524288,45.658,45.768,45.856
synth/p1/u1/bypass-envelope,sample,1048576,26.063,26.086,26.143
synth/p1/u1/idle,sample,2097152,13.918,13.928,13.937
synth/p32/u7/steady-saw,sample,32768,995.738,997.781,999.834
synth/p32/u7/steady-sine,sample,16384,1838.883,1841.426,1842.749
synth/p32/u7/q-ramp,sample,32768,1172.090,1172.824,1178.003
synth/p32/u7/detune-ramp,sample,16384,1778.012,1782.206,1786.770
synth/p32/u7/cutoff-ramp,sample,16384,1617.234,1620.340,1628.257
synth/p32/u7/cutoff-envelope,sample,16384,1613.569,1618.321,1620.541
synth/p32/u7/bypass-envelope,sample,32768,899.630,902.370,903.776
synth/p32/u7/idle,sample,65536,412.077,412.292,415.729
filter/lp2/steady,sample,4194304,8.762,8.762,8.763
filter/lp2/q-ramp,sample,1048576,27.484,27.486,27.491
```

## dsp / 96000 Hz / inline-envelope / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.275,27.319,27.379
synth/p1/u1/steady-sine,sample,1048576,35.047,35.083,35.122
synth/p1/u1/q-ramp,sample,262144,119.874,120.003,120.618
synth/p1/u1/detune-ramp,sample,131072,154.611,154.751,154.785
synth/p1/u1/cutoff-ramp,sample,262144,130.698,130.779,130.957
synth/p1/u1/cutoff-envelope,sample,524288,44.268,44.309,44.446
synth/p1/u1/bypass-envelope,sample,1048576,24.157,24.240,24.316
synth/p1/u1/idle,sample,2097152,12.639,12.726,12.793
synth/p32/u7/steady-saw,sample,32768,947.969,948.844,949.505
synth/p32/u7/steady-sine,sample,16384,1766.478,1766.718,1767.308
synth/p32/u7/q-ramp,sample,32768,1111.988,1114.500,1119.374
synth/p32/u7/detune-ramp,sample,16384,1952.429,1956.555,1966.610
synth/p32/u7/cutoff-ramp,sample,16384,1577.863,1587.162,1591.087
synth/p32/u7/cutoff-envelope,sample,16384,1563.603,1567.295,1573.904
synth/p32/u7/bypass-envelope,sample,32768,834.178,835.182,835.680
synth/p32/u7/idle,sample,65536,372.763,376.620,381.571
filter/lp2/steady,sample,4194304,8.762,8.764,8.765
filter/lp2/q-ramp,sample,1048576,27.484,27.487,27.490
```

## dsp / 96000 Hz / inline-envelope / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.222,27.249,27.328
synth/p1/u1/steady-sine,sample,1048576,34.973,35.079,35.257
synth/p1/u1/q-ramp,sample,262144,119.967,120.038,120.268
synth/p1/u1/detune-ramp,sample,131072,154.501,154.605,154.922
synth/p1/u1/cutoff-ramp,sample,262144,130.855,131.110,131.481
synth/p1/u1/cutoff-envelope,sample,524288,44.193,44.229,44.333
synth/p1/u1/bypass-envelope,sample,1048576,24.137,24.178,24.227
synth/p1/u1/idle,sample,2097152,12.652,12.739,12.824
synth/p32/u7/steady-saw,sample,32768,948.445,949.253,949.718
synth/p32/u7/steady-sine,sample,16384,1766.634,1767.283,1768.423
synth/p32/u7/q-ramp,sample,32768,1112.743,1114.581,1118.036
synth/p32/u7/detune-ramp,sample,16384,1948.839,1954.101,1960.258
synth/p32/u7/cutoff-ramp,sample,16384,1577.941,1586.582,1593.121
synth/p32/u7/cutoff-envelope,sample,16384,1563.628,1567.443,1574.154
synth/p32/u7/bypass-envelope,sample,32768,832.346,834.170,835.428
synth/p32/u7/idle,sample,65536,374.191,376.238,384.381
filter/lp2/steady,sample,4194304,8.763,8.764,8.765
filter/lp2/q-ramp,sample,1048576,27.484,27.486,27.490
```

## dsp / 96000 Hz / inline-envelope / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.304,27.346,27.447
synth/p1/u1/steady-sine,sample,1048576,35.017,35.073,35.158
synth/p1/u1/q-ramp,sample,262144,120.439,120.559,120.640
synth/p1/u1/detune-ramp,sample,131072,156.124,156.211,156.289
synth/p1/u1/cutoff-ramp,sample,262144,130.903,131.081,131.523
synth/p1/u1/cutoff-envelope,sample,524288,44.308,44.445,44.575
synth/p1/u1/bypass-envelope,sample,1048576,24.143,24.222,24.260
synth/p1/u1/idle,sample,2097152,12.650,12.656,12.717
synth/p32/u7/steady-saw,sample,32768,948.261,948.619,950.247
synth/p32/u7/steady-sine,sample,16384,1766.745,1767.392,1767.818
synth/p32/u7/q-ramp,sample,32768,1115.371,1116.723,1119.633
synth/p32/u7/detune-ramp,sample,16384,1951.141,1954.288,1962.878
synth/p32/u7/cutoff-ramp,sample,16384,1590.266,1594.284,1596.302
synth/p32/u7/cutoff-envelope,sample,16384,1568.700,1572.895,1576.347
synth/p32/u7/bypass-envelope,sample,32768,833.172,835.410,837.079
synth/p32/u7/idle,sample,65536,373.631,375.752,382.593
filter/lp2/steady,sample,4194304,8.779,8.780,8.781
filter/lp2/q-ramp,sample,1048576,27.486,27.488,27.493
```

## dsp / 96000 Hz / combined / round 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.516,27.542,27.635
synth/p1/u1/steady-sine,sample,1048576,35.110,35.134,35.154
synth/p1/u1/q-ramp,sample,524288,67.550,67.631,67.856
synth/p1/u1/detune-ramp,sample,262144,123.268,123.336,123.450
synth/p1/u1/cutoff-ramp,sample,262144,77.958,78.063,79.245
synth/p1/u1/cutoff-envelope,sample,524288,44.191,44.268,44.322
synth/p1/u1/bypass-envelope,sample,1048576,24.402,24.418,24.458
synth/p1/u1/idle,sample,2097152,12.746,12.844,13.114
synth/p32/u7/steady-saw,sample,32768,950.296,951.438,952.164
synth/p32/u7/steady-sine,sample,16384,1774.340,1775.067,1775.814
synth/p32/u7/q-ramp,sample,32768,1069.172,1071.303,1074.753
synth/p32/u7/detune-ramp,sample,16384,1697.765,1700.638,1702.670
synth/p32/u7/cutoff-ramp,sample,16384,1518.838,1529.985,1532.734
synth/p32/u7/cutoff-envelope,sample,16384,1570.614,1572.960,1578.206
synth/p32/u7/bypass-envelope,sample,32768,837.579,838.529,839.859
synth/p32/u7/idle,sample,65536,382.657,387.160,390.678
filter/lp2/steady,sample,4194304,8.763,8.764,8.766
filter/lp2/q-ramp,sample,1048576,27.696,27.702,27.711
```

## dsp / 96000 Hz / combined / round 2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.538,27.553,27.591
synth/p1/u1/steady-sine,sample,1048576,35.136,35.181,35.206
synth/p1/u1/q-ramp,sample,524288,67.186,67.379,67.587
synth/p1/u1/detune-ramp,sample,262144,122.838,122.911,122.989
synth/p1/u1/cutoff-ramp,sample,262144,78.176,78.418,78.513
synth/p1/u1/cutoff-envelope,sample,524288,44.187,44.263,44.450
synth/p1/u1/bypass-envelope,sample,1048576,24.398,24.427,24.474
synth/p1/u1/idle,sample,2097152,12.826,12.848,13.122
synth/p32/u7/steady-saw,sample,32768,951.036,951.944,953.258
synth/p32/u7/steady-sine,sample,16384,1774.412,1775.084,1776.525
synth/p32/u7/q-ramp,sample,32768,1062.251,1063.475,1065.529
synth/p32/u7/detune-ramp,sample,16384,1698.245,1700.049,1702.986
synth/p32/u7/cutoff-ramp,sample,16384,1512.624,1521.838,1532.940
synth/p32/u7/cutoff-envelope,sample,16384,1566.831,1570.212,1576.619
synth/p32/u7/bypass-envelope,sample,32768,838.060,838.800,839.948
synth/p32/u7/idle,sample,65536,381.785,384.111,389.749
filter/lp2/steady,sample,4194304,8.763,8.778,8.782
filter/lp2/q-ramp,sample,1048576,27.486,27.486,27.490
```

## dsp / 96000 Hz / combined / round 3

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/steady-saw,sample,1048576,27.514,27.529,27.588
synth/p1/u1/steady-sine,sample,1048576,35.136,35.177,35.195
synth/p1/u1/q-ramp,sample,524288,66.980,67.288,67.671
synth/p1/u1/detune-ramp,sample,262144,122.872,122.956,123.010
synth/p1/u1/cutoff-ramp,sample,262144,78.027,78.119,78.209
synth/p1/u1/cutoff-envelope,sample,524288,44.236,44.267,44.393
synth/p1/u1/bypass-envelope,sample,1048576,24.384,24.427,24.479
synth/p1/u1/idle,sample,2097152,12.764,12.903,13.067
synth/p32/u7/steady-saw,sample,32768,950.374,951.169,953.793
synth/p32/u7/steady-sine,sample,16384,1776.328,1777.461,1777.885
synth/p32/u7/q-ramp,sample,32768,1063.998,1066.168,1068.608
synth/p32/u7/detune-ramp,sample,16384,1698.071,1699.775,1702.787
synth/p32/u7/cutoff-ramp,sample,16384,1512.196,1518.079,1532.891
synth/p32/u7/cutoff-envelope,sample,16384,1568.297,1573.486,1575.582
synth/p32/u7/bypass-envelope,sample,32768,838.404,839.801,842.618
synth/p32/u7/idle,sample,65536,380.082,384.273,390.318
filter/lp2/steady,sample,4194304,8.763,8.764,8.766
filter/lp2/q-ramp,sample,1048576,27.484,27.486,27.487
```

## vst / 48000 Hz / baseline / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,170.687,170.757,170.852
vst/f32/p1/n1/q-ramp,271.427,271.652,272.832
vst/f32/p1/n1/detune-ramp,316.697,316.849,318.107
vst/f32/p1/n256/no-queue,27.078,27.101,27.119
vst/f32/p1/n256/q-ramp,108.515,108.603,108.672
vst/f32/p1/n256/detune-ramp,153.353,153.518,153.624
vst/f32/p32/n1/no-queue,961.413,961.999,962.838
vst/f32/p32/n1/q-ramp,1134.564,1135.548,1137.230
vst/f32/p32/n1/detune-ramp,1836.685,1838.685,1843.046
vst/f32/p32/n256/no-queue,819.976,820.476,826.786
vst/f32/p32/n256/q-ramp,979.874,980.915,981.799
vst/f32/p32/n256/detune-ramp,1651.429,1653.680,1654.939
```

## vst / 48000 Hz / baseline / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,174.579,174.653,174.764
vst/f32/p1/n1/q-ramp,275.478,275.515,275.594
vst/f32/p1/n1/detune-ramp,320.784,321.092,321.529
vst/f32/p1/n256/no-queue,27.104,27.131,27.150
vst/f32/p1/n256/q-ramp,108.807,108.887,108.987
vst/f32/p1/n256/detune-ramp,153.422,153.559,153.668
vst/f32/p32/n1/no-queue,964.532,965.229,968.377
vst/f32/p32/n1/q-ramp,1139.257,1141.609,1142.030
vst/f32/p32/n1/detune-ramp,1819.898,1820.878,1825.394
vst/f32/p32/n256/no-queue,818.116,819.073,820.226
vst/f32/p32/n256/q-ramp,980.078,981.514,982.095
vst/f32/p32/n256/detune-ramp,1646.204,1647.498,1649.558
```

## vst / 48000 Hz / baseline / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,174.690,174.751,174.812
vst/f32/p1/n1/q-ramp,275.101,275.137,275.199
vst/f32/p1/n1/detune-ramp,320.410,320.753,320.789
vst/f32/p1/n256/no-queue,27.112,27.129,27.144
vst/f32/p1/n256/q-ramp,108.673,108.721,108.807
vst/f32/p1/n256/detune-ramp,153.241,153.393,154.442
vst/f32/p32/n1/no-queue,966.899,970.627,971.458
vst/f32/p32/n1/q-ramp,1139.996,1142.238,1142.517
vst/f32/p32/n1/detune-ramp,1820.938,1824.958,1827.978
vst/f32/p32/n256/no-queue,819.538,820.368,820.907
vst/f32/p32/n256/q-ramp,981.964,984.207,985.807
vst/f32/p32/n256/detune-ramp,1647.137,1649.173,1650.668
```

## vst / 48000 Hz / lazy-conversion / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,167.397,167.427,167.447
vst/f32/p1/n1/q-ramp,219.146,219.226,219.249
vst/f32/p1/n1/detune-ramp,288.231,288.287,288.307
vst/f32/p1/n256/no-queue,27.053,27.063,27.080
vst/f32/p1/n256/q-ramp,61.089,61.205,61.264
vst/f32/p1/n256/detune-ramp,126.251,126.367,126.487
vst/f32/p32/n1/no-queue,957.201,958.194,959.247
vst/f32/p32/n1/q-ramp,1076.031,1077.463,1078.596
vst/f32/p32/n1/detune-ramp,1766.104,1766.809,1768.832
vst/f32/p32/n256/no-queue,818.935,820.454,827.623
vst/f32/p32/n256/q-ramp,922.807,923.943,925.279
vst/f32/p32/n256/detune-ramp,1603.401,1604.413,1606.877
```

## vst / 48000 Hz / lazy-conversion / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,170.791,170.874,170.948
vst/f32/p1/n1/q-ramp,222.243,222.292,222.412
vst/f32/p1/n1/detune-ramp,291.345,291.386,292.016
vst/f32/p1/n256/no-queue,27.053,27.065,27.103
vst/f32/p1/n256/q-ramp,61.203,61.283,61.372
vst/f32/p1/n256/detune-ramp,126.338,126.358,126.439
vst/f32/p32/n1/no-queue,959.296,960.912,961.971
vst/f32/p32/n1/q-ramp,1079.151,1079.680,1081.080
vst/f32/p32/n1/detune-ramp,1769.561,1774.134,1776.067
vst/f32/p32/n256/no-queue,817.409,818.034,819.062
vst/f32/p32/n256/q-ramp,922.348,923.371,924.416
vst/f32/p32/n256/detune-ramp,1603.783,1626.434,1664.581
```

## vst / 48000 Hz / lazy-conversion / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,170.715,170.747,170.783
vst/f32/p1/n1/q-ramp,223.977,224.003,224.033
vst/f32/p1/n1/detune-ramp,292.976,293.026,293.066
vst/f32/p1/n256/no-queue,27.060,27.070,27.099
vst/f32/p1/n256/q-ramp,61.898,62.234,62.686
vst/f32/p1/n256/detune-ramp,127.510,127.555,127.626
vst/f32/p32/n1/no-queue,970.450,971.405,972.599
vst/f32/p32/n1/q-ramp,1095.726,1096.874,1100.054
vst/f32/p32/n1/detune-ramp,1789.462,1791.642,1798.300
vst/f32/p32/n256/no-queue,825.697,827.749,828.382
vst/f32/p32/n256/q-ramp,937.170,938.432,940.115
vst/f32/p32/n256/detune-ramp,1625.033,1626.905,1627.729
```

## vst / 48000 Hz / poly-change / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,167.321,167.384,167.426
vst/f32/p1/n1/q-ramp,264.862,264.873,264.919
vst/f32/p1/n1/detune-ramp,311.381,311.490,311.524
vst/f32/p1/n256/no-queue,27.037,27.074,27.105
vst/f32/p1/n256/q-ramp,105.770,105.851,106.066
vst/f32/p1/n256/detune-ramp,149.466,149.507,149.652
vst/f32/p32/n1/no-queue,955.696,957.131,958.442
vst/f32/p32/n1/q-ramp,1126.759,1127.522,1129.303
vst/f32/p32/n1/detune-ramp,1796.056,1797.499,1798.253
vst/f32/p32/n256/no-queue,817.440,818.263,819.825
vst/f32/p32/n256/q-ramp,972.658,973.451,974.798
vst/f32/p32/n256/detune-ramp,1630.322,1631.912,1632.538
```

## vst / 48000 Hz / poly-change / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,170.565,170.743,170.791
vst/f32/p1/n1/q-ramp,264.147,264.178,264.231
vst/f32/p1/n1/detune-ramp,310.447,310.472,310.576
vst/f32/p1/n256/no-queue,27.049,27.055,27.086
vst/f32/p1/n256/q-ramp,105.781,105.847,105.930
vst/f32/p1/n256/detune-ramp,149.363,149.438,149.625
vst/f32/p32/n1/no-queue,984.369,985.950,987.497
vst/f32/p32/n1/q-ramp,1143.683,1144.311,1145.171
vst/f32/p32/n1/detune-ramp,1826.626,1828.164,1832.253
vst/f32/p32/n256/no-queue,840.825,844.766,851.466
vst/f32/p32/n256/q-ramp,990.198,990.501,992.607
vst/f32/p32/n256/detune-ramp,1658.776,1661.177,1667.094
```

## vst / 48000 Hz / poly-change / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,174.778,174.916,175.037
vst/f32/p1/n1/q-ramp,271.952,271.995,272.041
vst/f32/p1/n1/detune-ramp,318.090,318.147,318.177
vst/f32/p1/n256/no-queue,27.065,27.079,27.091
vst/f32/p1/n256/q-ramp,105.933,106.068,106.607
vst/f32/p1/n256/detune-ramp,149.634,149.711,149.736
vst/f32/p32/n1/no-queue,980.872,981.984,983.786
vst/f32/p32/n1/q-ramp,1152.134,1155.885,1158.459
vst/f32/p32/n1/detune-ramp,1819.192,1821.529,1826.588
vst/f32/p32/n256/no-queue,835.483,836.139,836.420
vst/f32/p32/n256/q-ramp,991.144,991.931,992.477
vst/f32/p32/n256/detune-ramp,1649.997,1650.773,1651.602
```

## vst / 48000 Hz / fmod-fast / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,171.015,171.080,171.121
vst/f32/p1/n1/q-ramp,270.937,270.962,271.062
vst/f32/p1/n1/detune-ramp,308.939,309.083,309.329
vst/f32/p1/n256/no-queue,27.174,27.184,27.206
vst/f32/p1/n256/q-ramp,107.603,107.655,107.796
vst/f32/p1/n256/detune-ramp,145.946,146.026,146.082
vst/f32/p32/n1/no-queue,965.327,967.107,968.396
vst/f32/p32/n1/q-ramp,1134.223,1134.601,1135.364
vst/f32/p32/n1/detune-ramp,1633.696,1634.091,1635.370
vst/f32/p32/n256/no-queue,823.593,824.171,824.680
vst/f32/p32/n256/q-ramp,976.376,976.880,977.420
vst/f32/p32/n256/detune-ramp,1475.057,1475.416,1476.173
```

## vst / 48000 Hz / fmod-fast / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,167.459,167.477,167.519
vst/f32/p1/n1/q-ramp,267.872,267.936,268.107
vst/f32/p1/n1/detune-ramp,305.819,306.158,306.215
vst/f32/p1/n256/no-queue,27.178,27.189,27.204
vst/f32/p1/n256/q-ramp,107.663,107.752,107.827
vst/f32/p1/n256/detune-ramp,145.911,146.081,147.152
vst/f32/p32/n1/no-queue,962.510,962.982,965.546
vst/f32/p32/n1/q-ramp,1131.335,1132.199,1133.528
vst/f32/p32/n1/detune-ramp,1632.219,1632.313,1633.320
vst/f32/p32/n256/no-queue,823.740,824.207,824.726
vst/f32/p32/n256/q-ramp,975.610,976.272,977.104
vst/f32/p32/n256/detune-ramp,1474.812,1475.456,1482.418
```

## vst / 48000 Hz / fmod-fast / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,171.030,171.063,171.166
vst/f32/p1/n1/q-ramp,273.293,273.351,273.379
vst/f32/p1/n1/detune-ramp,311.058,311.153,311.303
vst/f32/p1/n256/no-queue,27.181,27.196,27.200
vst/f32/p1/n256/q-ramp,109.226,109.257,109.347
vst/f32/p1/n256/detune-ramp,147.353,147.456,147.528
vst/f32/p32/n1/no-queue,976.434,981.404,982.622
vst/f32/p32/n1/q-ramp,1150.494,1153.290,1155.835
vst/f32/p32/n1/detune-ramp,1644.527,1645.524,1651.346
vst/f32/p32/n256/no-queue,836.129,836.578,838.637
vst/f32/p32/n256/q-ramp,993.091,993.322,994.306
vst/f32/p32/n256/detune-ramp,1485.327,1485.747,1489.626
```

## vst / 48000 Hz / inline-envelope / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,167.991,168.066,168.191
vst/f32/p1/n1/q-ramp,266.192,266.329,266.451
vst/f32/p1/n1/detune-ramp,311.929,311.989,312.071
vst/f32/p1/n256/no-queue,23.974,24.002,24.015
vst/f32/p1/n256/q-ramp,105.474,105.564,105.629
vst/f32/p1/n256/detune-ramp,146.945,147.059,147.106
vst/f32/p32/n1/no-queue,863.867,866.016,866.685
vst/f32/p32/n1/q-ramp,1021.314,1021.519,1028.702
vst/f32/p32/n1/detune-ramp,1704.604,1711.850,1718.738
vst/f32/p32/n256/no-queue,720.697,721.253,721.783
vst/f32/p32/n256/q-ramp,862.953,863.268,865.086
vst/f32/p32/n256/detune-ramp,1538.887,1539.767,1540.701
```

## vst / 48000 Hz / inline-envelope / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,168.227,168.324,168.467
vst/f32/p1/n1/q-ramp,266.702,266.750,266.978
vst/f32/p1/n1/detune-ramp,312.581,312.711,312.848
vst/f32/p1/n256/no-queue,23.983,24.001,24.008
vst/f32/p1/n256/q-ramp,105.030,105.163,105.236
vst/f32/p1/n256/detune-ramp,146.457,146.643,146.711
vst/f32/p32/n1/no-queue,863.161,864.365,867.057
vst/f32/p32/n1/q-ramp,1021.701,1023.022,1024.188
vst/f32/p32/n1/detune-ramp,1715.895,1717.468,1722.107
vst/f32/p32/n256/no-queue,722.481,722.868,724.734
vst/f32/p32/n256/q-ramp,862.106,862.295,863.515
vst/f32/p32/n256/detune-ramp,1543.628,1544.938,1545.445
```

## vst / 48000 Hz / inline-envelope / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,164.768,164.838,164.967
vst/f32/p1/n1/q-ramp,262.810,262.916,262.938
vst/f32/p1/n1/detune-ramp,308.563,308.654,308.914
vst/f32/p1/n256/no-queue,23.975,23.985,24.020
vst/f32/p1/n256/q-ramp,105.105,105.192,105.231
vst/f32/p1/n256/detune-ramp,146.526,146.678,146.697
vst/f32/p32/n1/no-queue,859.389,860.068,861.025
vst/f32/p32/n1/q-ramp,1016.939,1017.376,1019.115
vst/f32/p32/n1/detune-ramp,1700.034,1707.408,1708.482
vst/f32/p32/n256/no-queue,720.038,720.688,721.007
vst/f32/p32/n256/q-ramp,862.474,862.642,863.173
vst/f32/p32/n256/detune-ramp,1535.258,1536.393,1537.113
```

## vst / 48000 Hz / combined / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,168.407,168.579,168.682
vst/f32/p1/n1/q-ramp,216.022,216.081,216.117
vst/f32/p1/n1/detune-ramp,278.479,278.509,278.526
vst/f32/p1/n256/no-queue,24.825,24.838,24.869
vst/f32/p1/n256/q-ramp,57.237,57.378,57.489
vst/f32/p1/n256/detune-ramp,115.538,115.609,115.792
vst/f32/p32/n1/no-queue,889.303,889.562,892.130
vst/f32/p32/n1/q-ramp,988.383,990.134,994.121
vst/f32/p32/n1/detune-ramp,1532.799,1537.165,1542.360
vst/f32/p32/n256/no-queue,746.409,747.116,747.659
vst/f32/p32/n256/q-ramp,831.925,832.876,839.251
vst/f32/p32/n256/detune-ramp,1372.602,1374.722,1375.429
```

## vst / 48000 Hz / combined / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,167.897,168.042,168.102
vst/f32/p1/n1/q-ramp,217.473,217.486,217.552
vst/f32/p1/n1/detune-ramp,280.972,281.032,281.163
vst/f32/p1/n256/no-queue,24.829,24.841,24.866
vst/f32/p1/n256/q-ramp,57.196,57.340,57.481
vst/f32/p1/n256/detune-ramp,115.485,115.597,115.693
vst/f32/p32/n1/no-queue,879.458,880.226,881.551
vst/f32/p32/n1/q-ramp,979.444,979.658,980.650
vst/f32/p32/n1/detune-ramp,1533.611,1534.147,1536.632
vst/f32/p32/n256/no-queue,736.920,737.260,737.599
vst/f32/p32/n256/q-ramp,823.253,823.499,824.009
vst/f32/p32/n256/detune-ramp,1372.808,1377.053,1384.962
```

## vst / 48000 Hz / combined / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,165.300,165.372,165.428
vst/f32/p1/n1/q-ramp,215.583,215.598,215.651
vst/f32/p1/n1/detune-ramp,277.822,277.873,277.935
vst/f32/p1/n256/no-queue,24.808,24.836,24.859
vst/f32/p1/n256/q-ramp,57.746,57.814,57.931
vst/f32/p1/n256/detune-ramp,116.112,116.225,116.358
vst/f32/p32/n1/no-queue,875.304,876.387,878.495
vst/f32/p32/n1/q-ramp,977.708,978.824,979.283
vst/f32/p32/n1/detune-ramp,1528.783,1531.746,1534.983
vst/f32/p32/n256/no-queue,736.422,737.021,737.863
vst/f32/p32/n256/q-ramp,824.611,824.816,825.442
vst/f32/p32/n256/detune-ramp,1371.474,1374.231,1375.432
```

# PR適用版の生データ

## PR / round 1 / before

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,167.181,167.262,167.437
vst/f32/p1/n1/q-ramp,268.209,268.295,268.320
vst/f32/p1/n1/detune-ramp,313.909,314.028,314.775
vst/f32/p1/n256/no-queue,27.060,27.078,27.110
vst/f32/p1/n256/q-ramp,108.551,108.585,109.230
vst/f32/p1/n256/detune-ramp,153.167,153.355,153.440
vst/f32/p32/n1/no-queue,958.685,958.909,960.029
vst/f32/p32/n1/q-ramp,1130.478,1131.964,1133.668
vst/f32/p32/n1/detune-ramp,1826.638,1828.504,1829.757
vst/f32/p32/n256/no-queue,818.007,818.452,818.783
vst/f32/p32/n256/q-ramp,978.870,979.544,980.247
vst/f32/p32/n256/detune-ramp,1647.768,1648.034,1649.160
```

## PR / round 1 / after

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,168.491,168.577,168.655
vst/f32/p1/n1/q-ramp,215.459,215.507,215.563
vst/f32/p1/n1/detune-ramp,277.307,277.342,277.496
vst/f32/p1/n256/no-queue,24.826,24.858,24.867
vst/f32/p1/n256/q-ramp,59.208,59.310,59.368
vst/f32/p1/n256/detune-ramp,118.020,118.148,118.287
vst/f32/p32/n1/no-queue,879.363,879.853,880.422
vst/f32/p32/n1/q-ramp,979.439,979.903,980.076
vst/f32/p32/n1/detune-ramp,1534.749,1535.043,1535.734
vst/f32/p32/n256/no-queue,736.049,736.552,736.706
vst/f32/p32/n256/q-ramp,825.262,825.439,825.769
vst/f32/p32/n256/detune-ramp,1375.300,1376.499,1377.444
```

## PR / round 2 / before

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,170.765,170.842,170.896
vst/f32/p1/n1/q-ramp,272.280,272.320,272.365
vst/f32/p1/n1/detune-ramp,317.189,317.269,317.490
vst/f32/p1/n256/no-queue,27.085,27.096,27.117
vst/f32/p1/n256/q-ramp,108.558,108.586,108.611
vst/f32/p1/n256/detune-ramp,153.379,153.498,153.741
vst/f32/p32/n1/no-queue,959.772,960.841,961.865
vst/f32/p32/n1/q-ramp,1134.348,1137.539,1139.710
vst/f32/p32/n1/detune-ramp,1813.530,1815.252,1816.193
vst/f32/p32/n256/no-queue,818.958,819.410,823.092
vst/f32/p32/n256/q-ramp,981.151,982.053,991.880
vst/f32/p32/n256/detune-ramp,1647.101,1648.499,1650.403
```

## PR / round 2 / after

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,165.647,165.722,165.847
vst/f32/p1/n1/q-ramp,216.201,216.254,216.313
vst/f32/p1/n1/detune-ramp,277.773,277.816,277.886
vst/f32/p1/n256/no-queue,24.846,24.857,24.866
vst/f32/p1/n256/q-ramp,59.282,59.377,59.491
vst/f32/p1/n256/detune-ramp,118.021,118.201,118.271
vst/f32/p32/n1/no-queue,877.486,877.616,878.952
vst/f32/p32/n1/q-ramp,978.957,983.813,984.422
vst/f32/p32/n1/detune-ramp,1532.964,1533.685,1540.049
vst/f32/p32/n256/no-queue,736.936,738.393,738.892
vst/f32/p32/n256/q-ramp,825.594,826.029,826.906
vst/f32/p32/n256/detune-ramp,1375.540,1375.918,1377.066
```

## PR / round 3 / before

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,170.855,170.982,171.035
vst/f32/p1/n1/q-ramp,273.402,273.483,273.511
vst/f32/p1/n1/detune-ramp,318.376,318.591,319.214
vst/f32/p1/n256/no-queue,27.080,27.094,27.115
vst/f32/p1/n256/q-ramp,109.840,109.885,109.974
vst/f32/p1/n256/detune-ramp,156.432,156.482,156.641
vst/f32/p32/n1/no-queue,959.608,961.046,962.180
vst/f32/p32/n1/q-ramp,1137.116,1139.212,1142.400
vst/f32/p32/n1/detune-ramp,1825.192,1828.887,1831.168
vst/f32/p32/n256/no-queue,819.015,819.686,827.512
vst/f32/p32/n256/q-ramp,981.891,982.776,984.042
vst/f32/p32/n256/detune-ramp,1651.181,1651.528,1654.157
```

## PR / round 3 / after

```csv
case,min_ns,median_ns,max_ns
vst/f32/p1/n1/no-queue,169.450,169.527,169.596
vst/f32/p1/n1/q-ramp,216.373,216.412,216.490
vst/f32/p1/n1/detune-ramp,279.442,279.467,279.509
vst/f32/p1/n256/no-queue,24.853,24.866,24.884
vst/f32/p1/n256/q-ramp,59.093,59.163,59.253
vst/f32/p1/n256/detune-ramp,117.896,118.041,118.162
vst/f32/p32/n1/no-queue,880.627,880.911,881.347
vst/f32/p32/n1/q-ramp,978.044,978.465,979.973
vst/f32/p32/n1/detune-ramp,1532.745,1533.883,1535.254
vst/f32/p32/n256/no-queue,736.744,736.913,737.685
vst/f32/p32/n256/q-ramp,825.422,825.593,826.150
vst/f32/p32/n256/detune-ramp,1376.865,1377.232,1378.862
```
