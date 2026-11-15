# 数値キャスト・アセンブリ比較の生データ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

単位ns/sample。各行は7バッチの最小・中央値・最大。集計値は3周の中央値の中央値。

## baseline / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.194,47.206,47.213
vst/f32/sine/p32/n256/no-queue,1452.977,1453.247,1453.672
vst/f32/sine/p32/n256/detune-ramp,2082.278,2083.109,2083.681
vst/f32/saw/p1/n256/q-ramp,59.086,59.174,59.265
vst/f32/saw/p32/n256/no-queue,736.214,736.618,736.907
```

## baseline / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.254,47.283,47.305
vst/f32/sine/p32/n256/no-queue,1453.426,1455.752,1459.144
vst/f32/sine/p32/n256/detune-ramp,2087.318,2088.229,2088.766
vst/f32/saw/p1/n256/q-ramp,61.256,61.357,61.393
vst/f32/saw/p32/n256/no-queue,737.234,737.366,737.576
```

## baseline / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.184,47.198,47.208
vst/f32/sine/p32/n256/no-queue,1453.458,1455.272,1455.596
vst/f32/sine/p32/n256/detune-ramp,2083.195,2083.815,2085.891
vst/f32/saw/p1/n256/q-ramp,59.179,59.232,59.344
vst/f32/saw/p32/n256/no-queue,737.079,737.426,737.717
```

## table-u32 / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,44.921,44.925,44.947
vst/f32/sine/p32/n256/no-queue,1363.330,1364.556,1364.922
vst/f32/sine/p32/n256/detune-ramp,1918.673,1920.963,1922.240
vst/f32/saw/p1/n256/q-ramp,59.006,59.083,59.194
vst/f32/saw/p32/n256/no-queue,737.563,737.989,738.383
```

## table-u32 / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,44.912,44.921,44.934
vst/f32/sine/p32/n256/no-queue,1362.633,1362.892,1363.241
vst/f32/sine/p32/n256/detune-ramp,1917.589,1919.664,1920.476
vst/f32/saw/p1/n256/q-ramp,58.940,59.018,59.096
vst/f32/saw/p32/n256/no-queue,738.102,739.702,740.218
```

## table-u32 / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,44.906,44.918,44.928
vst/f32/sine/p32/n256/no-queue,1362.943,1363.272,1364.539
vst/f32/sine/p32/n256/detune-ramp,1921.972,1923.109,1924.096
vst/f32/saw/p1/n256/q-ramp,59.014,59.059,59.167
vst/f32/saw/p32/n256/no-queue,739.737,740.475,741.428
```

## discrete-u32 / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.195,47.208,47.216
vst/f32/sine/p32/n256/no-queue,1457.044,1457.454,1458.877
vst/f32/sine/p32/n256/detune-ramp,2088.899,2089.749,2090.829
vst/f32/saw/p1/n256/q-ramp,58.611,58.748,58.888
vst/f32/saw/p32/n256/no-queue,739.489,739.703,739.855
```

## discrete-u32 / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.198,47.209,47.222
vst/f32/sine/p32/n256/no-queue,1453.452,1453.840,1453.930
vst/f32/sine/p32/n256/detune-ramp,2084.010,2085.036,2085.303
vst/f32/saw/p1/n256/q-ramp,58.674,58.774,58.842
vst/f32/saw/p32/n256/no-queue,737.690,738.552,740.359
```

## discrete-u32 / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.186,47.197,47.204
vst/f32/sine/p32/n256/no-queue,1454.549,1454.760,1455.206
vst/f32/sine/p32/n256/detune-ramp,2082.169,2082.660,2083.891
vst/f32/saw/p1/n256/q-ramp,58.634,58.780,58.926
vst/f32/saw/p32/n256/no-queue,738.777,739.180,739.614
```

## cast-guard / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,44.685,44.691,44.753
vst/f32/sine/p32/n256/no-queue,1353.619,1353.889,1354.239
vst/f32/sine/p32/n256/detune-ramp,1940.321,1941.962,1942.363
vst/f32/saw/p1/n256/q-ramp,59.821,59.959,60.071
vst/f32/saw/p32/n256/no-queue,727.460,728.059,730.237
```

## cast-guard / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,44.665,44.681,44.716
vst/f32/sine/p32/n256/no-queue,1352.027,1352.250,1352.708
vst/f32/sine/p32/n256/detune-ramp,1927.058,1927.309,1928.044
vst/f32/saw/p1/n256/q-ramp,58.995,59.040,59.204
vst/f32/saw/p32/n256/no-queue,724.875,725.267,725.951
```

## cast-guard / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,44.664,44.679,44.690
vst/f32/sine/p32/n256/no-queue,1350.660,1351.021,1351.279
vst/f32/sine/p32/n256/detune-ramp,1927.526,1928.440,1929.653
vst/f32/saw/p1/n256/q-ramp,59.022,59.084,59.234
vst/f32/saw/p32/n256/no-queue,724.902,725.027,725.443
```

## cast-contract / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,42.120,42.142,42.215
vst/f32/sine/p32/n256/no-queue,1281.228,1281.405,1281.777
vst/f32/sine/p32/n256/detune-ramp,1780.710,1781.940,1785.854
vst/f32/saw/p1/n256/q-ramp,59.321,59.389,59.444
vst/f32/saw/p32/n256/no-queue,730.899,731.544,731.784
```

## cast-contract / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,42.147,42.162,42.168
vst/f32/sine/p32/n256/no-queue,1279.614,1279.903,1280.745
vst/f32/sine/p32/n256/detune-ramp,1780.459,1781.682,1782.102
vst/f32/saw/p1/n256/q-ramp,59.086,59.318,59.524
vst/f32/saw/p32/n256/no-queue,732.660,733.403,733.633
```

## cast-contract / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,42.169,42.186,42.208
vst/f32/sine/p32/n256/no-queue,1280.948,1281.506,1281.812
vst/f32/sine/p32/n256/detune-ramp,1781.097,1782.496,1788.284
vst/f32/saw/p1/n256/q-ramp,59.558,59.589,59.783
vst/f32/saw/p32/n256/no-queue,731.271,732.394,732.643
```

## asm-guard / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,44.384,44.402,44.420
vst/f32/sine/p32/n256/no-queue,1349.764,1349.929,1350.449
vst/f32/sine/p32/n256/detune-ramp,1899.780,1900.362,1901.919
vst/f32/saw/p1/n256/q-ramp,58.770,58.912,58.946
vst/f32/saw/p32/n256/no-queue,723.012,723.419,726.090
```

## asm-guard / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,44.451,44.460,44.471
vst/f32/sine/p32/n256/no-queue,1351.068,1351.446,1352.523
vst/f32/sine/p32/n256/detune-ramp,1898.159,1901.134,1903.026
vst/f32/saw/p1/n256/q-ramp,58.821,58.931,59.088
vst/f32/saw/p32/n256/no-queue,723.318,723.591,723.719
```

## asm-guard / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,44.375,44.390,44.409
vst/f32/sine/p32/n256/no-queue,1353.788,1354.152,1354.492
vst/f32/sine/p32/n256/detune-ramp,1906.340,1908.461,1909.960
vst/f32/saw/p1/n256/q-ramp,58.854,58.907,59.014
vst/f32/saw/p32/n256/no-queue,725.199,725.553,725.850
```

## asm-contract / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,42.279,42.288,42.294
vst/f32/sine/p32/n256/no-queue,1284.503,1284.767,1284.829
vst/f32/sine/p32/n256/detune-ramp,1783.024,1783.951,1784.516
vst/f32/saw/p1/n256/q-ramp,59.077,59.255,59.419
vst/f32/saw/p32/n256/no-queue,737.923,739.613,743.197
```

## asm-contract / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,42.318,42.330,42.338
vst/f32/sine/p32/n256/no-queue,1283.637,1284.265,1284.635
vst/f32/sine/p32/n256/detune-ramp,1783.333,1784.137,1786.130
vst/f32/saw/p1/n256/q-ramp,59.411,59.501,59.583
vst/f32/saw/p32/n256/no-queue,736.925,737.368,738.231
```

## asm-contract / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,42.281,42.295,42.305
vst/f32/sine/p32/n256/no-queue,1284.274,1284.604,1284.944
vst/f32/sine/p32/n256/detune-ramp,1782.804,1783.646,1786.694
vst/f32/saw/p1/n256/q-ramp,59.267,59.352,59.396
vst/f32/saw/p32/n256/no-queue,737.113,738.301,740.334
```

## elapsed-asm / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.616,47.630,47.659
vst/f32/sine/p32/n256/no-queue,1457.872,1458.507,1459.907
vst/f32/sine/p32/n256/detune-ramp,2085.134,2086.460,2088.111
vst/f32/saw/p1/n256/q-ramp,59.250,59.322,59.374
vst/f32/saw/p32/n256/no-queue,750.926,752.947,758.710
```

## elapsed-asm / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.686,47.698,47.703
vst/f32/sine/p32/n256/no-queue,1457.024,1457.820,1458.347
vst/f32/sine/p32/n256/detune-ramp,2076.895,2078.593,2080.427
vst/f32/saw/p1/n256/q-ramp,59.270,59.392,59.467
vst/f32/saw/p32/n256/no-queue,747.559,751.146,754.624
```

## elapsed-asm / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.554,47.597,47.726
vst/f32/sine/p32/n256/no-queue,1456.647,1457.467,1457.582
vst/f32/sine/p32/n256/detune-ramp,2078.710,2079.590,2080.932
vst/f32/saw/p1/n256/q-ramp,59.327,59.361,59.510
vst/f32/saw/p32/n256/no-queue,748.416,748.710,752.619
```

## span-cache / round 1

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.226,47.232,47.237
vst/f32/sine/p32/n256/no-queue,1454.754,1455.015,1455.692
vst/f32/sine/p32/n256/detune-ramp,2084.631,2085.830,2086.081
vst/f32/saw/p1/n256/q-ramp,59.555,59.598,59.725
vst/f32/saw/p32/n256/no-queue,738.587,738.876,739.505
```

## span-cache / round 2

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.223,47.232,47.268
vst/f32/sine/p32/n256/no-queue,1455.886,1456.152,1456.351
vst/f32/sine/p32/n256/detune-ramp,2085.236,2086.237,2086.801
vst/f32/saw/p1/n256/q-ramp,59.699,59.743,59.928
vst/f32/saw/p32/n256/no-queue,738.898,739.534,740.561
```

## span-cache / round 3

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.221,47.231,47.240
vst/f32/sine/p32/n256/no-queue,1455.292,1455.531,1456.067
vst/f32/sine/p32/n256/detune-ramp,2084.981,2085.867,2086.709
vst/f32/saw/p1/n256/q-ramp,59.386,59.438,59.497
vst/f32/saw/p32/n256/no-queue,736.631,737.182,737.434
```

# 対応レート制限と添字変換のPR: 生データ

## PR / round 1 / before

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.180,47.195,47.208
vst/f32/sine/p32/n256/no-queue,1452.894,1453.213,1454.013
vst/f32/sine/p32/n256/detune-ramp,2083.031,2084.098,2084.567
vst/f32/saw/p1/n256/q-ramp,59.184,59.282,59.322
vst/f32/saw/p32/n256/no-queue,736.360,736.867,737.796
vst/f32/saw/p32/n256/cutoff-ramp,749.724,749.892,749.944
```

## PR / round 1 / after

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,42.273,42.299,42.302
vst/f32/sine/p32/n256/no-queue,1285.995,1286.841,1287.330
vst/f32/sine/p32/n256/detune-ramp,1787.036,1788.294,1789.511
vst/f32/saw/p1/n256/q-ramp,59.331,59.453,59.504
vst/f32/saw/p32/n256/no-queue,739.119,739.369,739.721
vst/f32/saw/p32/n256/cutoff-ramp,750.352,751.929,753.594
```

## PR / round 2 / before

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.195,47.199,47.206
vst/f32/sine/p32/n256/no-queue,1452.974,1454.606,1455.315
vst/f32/sine/p32/n256/detune-ramp,2080.993,2081.552,2081.847
vst/f32/saw/p1/n256/q-ramp,59.114,59.141,59.259
vst/f32/saw/p32/n256/no-queue,736.465,736.703,737.116
vst/f32/saw/p32/n256/cutoff-ramp,749.473,749.769,750.092
```

## PR / round 2 / after

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,42.236,42.251,42.297
vst/f32/sine/p32/n256/no-queue,1285.973,1286.368,1286.604
vst/f32/sine/p32/n256/detune-ramp,1782.537,1783.018,1783.444
vst/f32/saw/p1/n256/q-ramp,59.372,59.391,59.464
vst/f32/saw/p32/n256/no-queue,738.908,739.579,740.872
vst/f32/saw/p32/n256/cutoff-ramp,750.489,750.645,751.971
```

## PR / round 3 / before

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,47.193,47.206,47.234
vst/f32/sine/p32/n256/no-queue,1454.248,1454.688,1454.877
vst/f32/sine/p32/n256/detune-ramp,2084.105,2084.402,2085.565
vst/f32/saw/p1/n256/q-ramp,59.064,59.138,59.209
vst/f32/saw/p32/n256/no-queue,736.593,737.529,739.428
vst/f32/saw/p32/n256/cutoff-ramp,749.830,750.307,750.492
```

## PR / round 3 / after

```csv
case,min_ns,median_ns,max_ns
vst/f32/sine/p1/n256/no-queue,42.263,42.287,42.301
vst/f32/sine/p32/n256/no-queue,1285.743,1286.166,1287.360
vst/f32/sine/p32/n256/detune-ramp,1786.300,1790.778,1792.051
vst/f32/saw/p1/n256/q-ramp,61.617,61.629,61.717
vst/f32/saw/p32/n256/no-queue,738.939,739.067,739.565
vst/f32/saw/p32/n256/cutoff-ramp,752.108,752.678,754.061
```
