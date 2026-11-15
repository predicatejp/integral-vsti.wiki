# ステレオ高速化調査の生データ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

各CSVのmin/median/maxは7バッチの値。ファイル名中の0/1は測定巡回。`p32`は32音・7ユニゾン、`all`は1/8/32音×1/7ユニゾン、`effective`は1ボイス時のWidth再計算省略を加えた比較。

## base-0-all

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,28.494,28.511,28.517
synth/p1/u1/unchanged,sample,1048576,34.075,34.235,34.383
synth/p1/u1/automation,sample,524288,59.176,59.402,59.683
synth/p1/u1/idle,sample,2097152,18.010,18.122,18.184
synth/p1/u1/released,sample,2097152,18.028,18.041,18.066
synth/p1/u1/sine,sample,524288,41.602,41.652,41.698
synth/p1/u1/detune,sample,262144,113.881,114.015,114.134
synth/p1/u1/width,sample,1048576,34.183,34.248,34.420
synth/p1/u1/width-changing,sample,524288,49.479,49.860,50.369
synth/p1/u1/pan-changing,sample,524288,60.042,60.120,61.015
synth/p1/u7/render,sample,1048576,32.077,32.175,32.281
synth/p1/u7/unchanged,sample,1048576,37.127,37.174,37.204
synth/p1/u7/automation,sample,524288,64.281,64.330,64.572
synth/p1/u7/idle,sample,2097152,18.023,18.037,18.047
synth/p1/u7/released,sample,2097152,18.022,18.030,18.106
synth/p1/u7/sine,sample,524288,56.316,56.330,56.348
synth/p1/u7/detune,sample,262144,139.479,139.530,139.575
synth/p1/u7/width,sample,1048576,37.127,37.160,37.346
synth/p1/u7/width-changing,sample,262144,106.045,106.249,106.360
synth/p1/u7/pan-changing,sample,262144,103.635,103.707,103.921
synth/p8/u1/render,sample,131072,221.134,221.504,222.308
synth/p8/u1/unchanged,sample,131072,226.789,226.875,227.223
synth/p8/u1/automation,sample,131072,268.221,268.606,269.725
synth/p8/u1/idle,sample,262144,93.137,93.926,94.848
synth/p8/u1/released,sample,262144,93.356,93.900,95.276
synth/p8/u1/sine,sample,131072,287.153,287.906,288.271
synth/p8/u1/detune,sample,65536,373.515,373.631,373.784
synth/p8/u1/width,sample,131072,226.803,226.968,229.643
synth/p8/u1/width-changing,sample,131072,246.837,246.963,247.095
synth/p8/u1/pan-changing,sample,65536,338.621,338.892,339.159
synth/p8/u7/render,sample,131072,245.742,245.977,246.269
synth/p8/u7/unchanged,sample,131072,253.044,253.819,255.031
synth/p8/u7/automation,sample,131072,292.778,293.136,294.328
synth/p8/u7/idle,sample,262144,93.469,94.282,96.087
synth/p8/u7/released,sample,262144,93.821,94.583,95.224
synth/p8/u7/sine,sample,65536,404.278,404.678,405.447
synth/p8/u7/detune,sample,65536,586.402,586.480,588.062
synth/p8/u7/width,sample,131072,253.684,253.953,254.856
synth/p8/u7/width-changing,sample,32768,694.317,694.501,698.823
synth/p8/u7/pan-changing,sample,32768,685.881,686.095,690.092
synth/p32/u1/render,sample,32768,899.560,906.760,913.116
synth/p32/u1/unchanged,sample,32768,905.397,909.751,918.555
synth/p32/u1/automation,sample,32768,989.190,995.764,1003.770
synth/p32/u1/idle,sample,65536,362.269,366.718,370.137
synth/p32/u1/released,sample,65536,362.106,366.084,369.544
synth/p32/u1/sine,sample,32768,1161.181,1162.364,1164.526
synth/p32/u1/detune,sample,16384,1295.234,1297.197,1299.455
synth/p32/u1/width,sample,32768,901.859,908.211,914.642
synth/p32/u1/width-changing,sample,32768,930.188,933.825,935.258
synth/p32/u1/pan-changing,sample,16384,1289.051,1292.459,1293.940
synth/p32/u7/render,sample,32768,1014.284,1028.569,1039.096
synth/p32/u7/unchanged,sample,32768,1018.215,1027.227,1034.020
synth/p32/u7/automation,sample,32768,1109.169,1118.275,1128.747
synth/p32/u7/idle,sample,65536,364.160,365.258,366.508
synth/p32/u7/released,sample,65536,363.961,365.587,368.428
synth/p32/u7/sine,sample,16384,1608.187,1608.663,1615.869
synth/p32/u7/detune,sample,16384,2145.321,2147.399,2147.909
synth/p32/u7/width,sample,32768,1016.835,1026.285,1030.569
synth/p32/u7/width-changing,sample,8192,2721.401,2722.527,2723.309
synth/p32/u7/pan-changing,sample,8192,2679.597,2681.542,2683.293
```

## base-0-effective-p1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,28.481,28.486,28.504
synth/p1/u1/unchanged,sample,1048576,34.055,34.121,34.192
synth/p1/u1/automation,sample,524288,59.761,59.882,60.229
synth/p1/u1/idle,sample,2097152,18.022,18.055,18.268
synth/p1/u1/released,sample,2097152,18.005,18.015,18.034
synth/p1/u1/sine,sample,524288,41.450,41.502,41.544
synth/p1/u1/detune,sample,262144,113.581,113.671,113.900
synth/p1/u1/width,sample,1048576,34.084,34.104,34.188
synth/p1/u1/width-changing,sample,524288,49.748,50.056,50.366
synth/p1/u1/pan-changing,sample,524288,60.005,60.103,60.776
synth/p1/u7/render,sample,1048576,31.988,32.169,32.241
synth/p1/u7/unchanged,sample,1048576,37.064,37.137,37.331
synth/p1/u7/automation,sample,524288,64.545,64.591,64.625
synth/p1/u7/idle,sample,2097152,17.994,18.001,18.010
synth/p1/u7/released,sample,2097152,17.990,17.997,18.066
synth/p1/u7/sine,sample,524288,56.212,56.241,56.283
synth/p1/u7/detune,sample,262144,139.257,139.302,139.393
synth/p1/u7/width,sample,1048576,37.030,37.114,37.331
synth/p1/u7/width-changing,sample,262144,106.168,106.491,106.715
synth/p1/u7/pan-changing,sample,262144,103.594,103.676,103.759
```

## base-0-effective-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,980.369,993.287,1005.811
synth/p32/u7/unchanged,sample,32768,995.052,1001.415,1006.810
synth/p32/u7/automation,sample,32768,1074.885,1078.865,1085.699
synth/p32/u7/idle,sample,65536,362.347,364.251,367.258
synth/p32/u7/released,sample,65536,361.284,362.923,366.993
synth/p32/u7/sine,sample,16384,1604.987,1605.700,1606.471
synth/p32/u7/detune,sample,16384,2132.717,2135.285,2136.835
synth/p32/u7/width,sample,32768,990.619,996.946,1023.701
synth/p32/u7/width-changing,sample,8192,2724.217,2727.539,2728.413
synth/p32/u7/pan-changing,sample,8192,2682.349,2684.850,2686.262
```

## base-0-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1024.795,1034.487,1044.511
synth/p32/u7/unchanged,sample,32768,1026.670,1040.008,1047.181
synth/p32/u7/automation,sample,32768,1128.347,1136.950,1144.949
synth/p32/u7/idle,sample,65536,364.419,367.016,369.691
synth/p32/u7/released,sample,65536,363.873,366.572,369.329
synth/p32/u7/sine,sample,16384,1612.471,1612.728,1613.236
synth/p32/u7/detune,sample,16384,2152.534,2155.183,2157.246
synth/p32/u7/width,sample,32768,1036.476,1042.394,1046.686
synth/p32/u7/width-changing,sample,8192,2721.590,2723.728,2724.169
synth/p32/u7/pan-changing,sample,8192,2683.984,2685.529,2689.870
```

## base-1-all

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,28.493,28.541,28.629
synth/p1/u1/unchanged,sample,1048576,34.039,34.108,34.278
synth/p1/u1/automation,sample,524288,59.744,59.910,59.954
synth/p1/u1/idle,sample,2097152,18.007,18.018,18.077
synth/p1/u1/released,sample,2097152,18.009,18.020,18.021
synth/p1/u1/sine,sample,524288,41.431,41.490,41.530
synth/p1/u1/detune,sample,262144,113.627,113.729,113.958
synth/p1/u1/width,sample,1048576,34.056,34.097,34.219
synth/p1/u1/width-changing,sample,524288,49.871,49.990,50.121
synth/p1/u1/pan-changing,sample,524288,59.622,59.800,59.916
synth/p1/u7/render,sample,1048576,32.080,32.146,32.210
synth/p1/u7/unchanged,sample,1048576,37.109,37.129,37.275
synth/p1/u7/automation,sample,524288,64.499,64.583,64.623
synth/p1/u7/idle,sample,2097152,17.992,18.004,18.029
synth/p1/u7/released,sample,2097152,17.998,18.008,18.012
synth/p1/u7/sine,sample,524288,56.183,56.220,56.232
synth/p1/u7/detune,sample,262144,139.241,139.329,139.432
synth/p1/u7/width,sample,1048576,37.047,37.097,37.120
synth/p1/u7/width-changing,sample,262144,106.613,106.691,106.773
synth/p1/u7/pan-changing,sample,262144,103.964,104.036,104.132
synth/p8/u1/render,sample,131072,221.423,221.720,222.048
synth/p8/u1/unchanged,sample,131072,226.631,227.274,229.642
synth/p8/u1/automation,sample,131072,268.497,268.819,269.802
synth/p8/u1/idle,sample,262144,93.262,94.134,94.755
synth/p8/u1/released,sample,262144,93.076,94.048,95.375
synth/p8/u1/sine,sample,131072,287.085,288.215,288.821
synth/p8/u1/detune,sample,65536,372.959,373.214,373.391
synth/p8/u1/width,sample,131072,226.713,226.833,229.342
synth/p8/u1/width-changing,sample,131072,247.489,248.164,249.314
synth/p8/u1/pan-changing,sample,65536,337.720,337.803,337.943
synth/p8/u7/render,sample,131072,245.857,245.903,246.317
synth/p8/u7/unchanged,sample,131072,253.909,254.108,254.575
synth/p8/u7/automation,sample,131072,293.251,293.386,293.571
synth/p8/u7/idle,sample,262144,93.720,94.185,94.823
synth/p8/u7/released,sample,262144,93.302,94.181,94.758
synth/p8/u7/sine,sample,65536,403.903,405.044,405.446
synth/p8/u7/detune,sample,65536,585.679,585.989,587.670
synth/p8/u7/width,sample,131072,253.241,253.742,254.302
synth/p8/u7/width-changing,sample,32768,694.062,694.459,694.643
synth/p8/u7/pan-changing,sample,32768,686.047,686.327,686.969
synth/p32/u1/render,sample,32768,882.912,889.450,905.055
synth/p32/u1/unchanged,sample,32768,891.550,893.393,897.551
synth/p32/u1/automation,sample,32768,981.438,985.069,990.235
synth/p32/u1/idle,sample,65536,362.286,366.697,367.689
synth/p32/u1/released,sample,65536,362.880,366.530,368.236
synth/p32/u1/sine,sample,32768,1162.983,1164.019,1165.106
synth/p32/u1/detune,sample,16384,1294.835,1297.134,1299.930
synth/p32/u1/width,sample,32768,893.100,896.519,903.092
synth/p32/u1/width-changing,sample,32768,931.067,936.586,942.112
synth/p32/u1/pan-changing,sample,16384,1289.057,1290.434,1291.868
synth/p32/u7/render,sample,32768,1006.437,1018.216,1027.525
synth/p32/u7/unchanged,sample,32768,1010.745,1018.841,1034.308
synth/p32/u7/automation,sample,32768,1098.495,1108.428,1133.616
synth/p32/u7/idle,sample,65536,364.676,366.213,370.593
synth/p32/u7/released,sample,65536,363.459,365.657,372.680
synth/p32/u7/sine,sample,16384,1609.176,1609.873,1610.435
synth/p32/u7/detune,sample,16384,2144.370,2145.968,2147.003
synth/p32/u7/width,sample,32768,1012.363,1023.114,1034.919
synth/p32/u7/width-changing,sample,8192,2721.117,2724.457,2725.727
synth/p32/u7/pan-changing,sample,8192,2686.831,2688.700,2690.283
```

## base-1-effective-p1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,28.482,28.500,28.511
synth/p1/u1/unchanged,sample,1048576,34.044,34.126,34.180
synth/p1/u1/automation,sample,524288,59.787,59.991,60.004
synth/p1/u1/idle,sample,2097152,17.990,18.002,18.048
synth/p1/u1/released,sample,2097152,17.989,17.996,18.008
synth/p1/u1/sine,sample,524288,41.486,41.541,41.712
synth/p1/u1/detune,sample,262144,113.587,113.786,113.954
synth/p1/u1/width,sample,1048576,34.074,34.125,34.196
synth/p1/u1/width-changing,sample,524288,49.453,49.750,50.034
synth/p1/u1/pan-changing,sample,524288,59.757,59.850,59.901
synth/p1/u7/render,sample,1048576,31.970,32.167,32.321
synth/p1/u7/unchanged,sample,1048576,37.068,37.097,37.238
synth/p1/u7/automation,sample,524288,64.536,64.609,64.863
synth/p1/u7/idle,sample,2097152,17.990,17.996,18.015
synth/p1/u7/released,sample,2097152,17.985,17.999,18.075
synth/p1/u7/sine,sample,524288,56.214,56.226,56.266
synth/p1/u7/detune,sample,262144,139.250,139.349,139.838
synth/p1/u7/width,sample,1048576,37.072,37.101,37.117
synth/p1/u7/width-changing,sample,262144,106.600,106.704,106.884
synth/p1/u7/pan-changing,sample,262144,103.874,104.047,104.143
```

## base-1-effective-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,982.581,985.893,993.036
synth/p32/u7/unchanged,sample,32768,991.328,1001.468,1016.294
synth/p32/u7/automation,sample,32768,1073.992,1078.215,1082.980
synth/p32/u7/idle,sample,65536,363.360,365.516,366.772
synth/p32/u7/released,sample,65536,363.045,364.476,370.594
synth/p32/u7/sine,sample,16384,1604.935,1605.585,1606.584
synth/p32/u7/detune,sample,16384,2134.234,2134.992,2136.660
synth/p32/u7/width,sample,32768,994.822,997.091,1005.470
synth/p32/u7/width-changing,sample,8192,2722.596,2724.767,2726.378
synth/p32/u7/pan-changing,sample,8192,2679.961,2683.623,2684.949
```

## base-1-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1020.752,1028.163,1040.793
synth/p32/u7/unchanged,sample,32768,1021.843,1042.225,1053.603
synth/p32/u7/automation,sample,32768,1088.793,1100.846,1102.040
synth/p32/u7/idle,sample,65536,363.846,367.156,369.962
synth/p32/u7/released,sample,65536,364.236,366.904,372.508
synth/p32/u7/sine,sample,16384,1614.235,1614.743,1614.991
synth/p32/u7/detune,sample,16384,2150.739,2151.312,2152.920
synth/p32/u7/width,sample,32768,1030.082,1040.631,1051.221
synth/p32/u7/width-changing,sample,8192,2719.811,2722.999,2727.162
synth/p32/u7/pan-changing,sample,8192,2680.892,2682.359,2684.601
```

## combined-0-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,893.469,900.603,903.002
synth/p32/u7/unchanged,sample,32768,898.099,903.178,906.350
synth/p32/u7/automation,sample,32768,1077.115,1080.899,1084.154
synth/p32/u7/idle,sample,65536,364.279,366.477,369.621
synth/p32/u7/released,sample,65536,361.289,362.581,367.896
synth/p32/u7/sine,sample,16384,1452.989,1454.645,1455.007
synth/p32/u7/detune,sample,16384,1991.444,1993.375,1996.324
synth/p32/u7/width,sample,32768,900.804,905.111,917.690
synth/p32/u7/width-changing,sample,32768,1046.617,1047.414,1048.599
synth/p32/u7/pan-changing,sample,32768,1048.312,1050.625,1052.503
```

## combined-1-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,905.687,909.117,914.242
synth/p32/u7/unchanged,sample,32768,914.458,919.190,922.280
synth/p32/u7/automation,sample,32768,1080.994,1083.304,1084.951
synth/p32/u7/idle,sample,65536,360.391,363.710,363.969
synth/p32/u7/released,sample,65536,362.334,364.154,365.354
synth/p32/u7/sine,sample,16384,1450.209,1450.815,1451.423
synth/p32/u7/detune,sample,16384,1977.773,1979.972,1980.895
synth/p32/u7/width,sample,32768,915.203,917.619,919.475
synth/p32/u7/width-changing,sample,32768,1033.640,1035.864,1036.411
synth/p32/u7/pan-changing,sample,32768,1033.105,1035.311,1037.514
```

## lut-0-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,982.877,986.861,993.282
synth/p32/u7/unchanged,sample,32768,997.763,999.344,1006.242
synth/p32/u7/automation,sample,32768,1094.560,1097.418,1100.345
synth/p32/u7/idle,sample,65536,360.936,362.221,364.602
synth/p32/u7/released,sample,65536,360.155,362.022,367.006
synth/p32/u7/sine,sample,16384,1604.088,1604.893,1606.188
synth/p32/u7/detune,sample,16384,2132.958,2133.333,2136.095
synth/p32/u7/width,sample,32768,997.757,1001.887,1005.497
synth/p32/u7/width-changing,sample,16384,1946.499,1946.712,1947.358
synth/p32/u7/pan-changing,sample,16384,1947.299,1947.962,1949.076
```

## lut-1-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1001.969,1010.021,1014.738
synth/p32/u7/unchanged,sample,32768,1009.155,1021.368,1029.891
synth/p32/u7/automation,sample,32768,1087.507,1103.776,1115.181
synth/p32/u7/idle,sample,65536,359.964,362.107,364.897
synth/p32/u7/released,sample,65536,360.887,362.984,363.931
synth/p32/u7/sine,sample,16384,1603.682,1604.343,1604.756
synth/p32/u7/detune,sample,16384,2142.968,2143.753,2145.785
synth/p32/u7/width,sample,32768,1008.538,1014.787,1022.756
synth/p32/u7/width-changing,sample,16384,1947.431,1948.317,1949.463
synth/p32/u7/pan-changing,sample,16384,1950.331,1951.104,1951.729
```

## paired-0-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1059.859,1062.573,1069.646
synth/p32/u7/unchanged,sample,32768,1054.809,1069.302,1078.466
synth/p32/u7/automation,sample,32768,1106.526,1112.036,1118.566
synth/p32/u7/idle,sample,65536,359.406,363.959,365.218
synth/p32/u7/released,sample,65536,358.494,360.492,364.355
synth/p32/u7/sine,sample,16384,1653.991,1654.615,1655.376
synth/p32/u7/detune,sample,16384,2195.603,2196.426,2198.208
synth/p32/u7/width,sample,32768,1057.588,1068.687,1075.963
synth/p32/u7/width-changing,sample,8192,2774.490,2775.228,2775.343
synth/p32/u7/pan-changing,sample,8192,2732.940,2734.627,2737.031
```

## paired-1-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1028.164,1032.527,1044.435
synth/p32/u7/unchanged,sample,32768,1035.653,1038.875,1043.050
synth/p32/u7/automation,sample,32768,1085.653,1088.779,1093.113
synth/p32/u7/idle,sample,65536,362.269,364.136,366.528
synth/p32/u7/released,sample,65536,358.717,360.273,364.175
synth/p32/u7/sine,sample,16384,1639.332,1639.509,1640.189
synth/p32/u7/detune,sample,16384,2176.880,2177.170,2178.344
synth/p32/u7/width,sample,32768,1032.296,1036.932,1043.022
synth/p32/u7/width-changing,sample,8192,2763.720,2764.878,2766.765
synth/p32/u7/pan-changing,sample,8192,2721.530,2723.527,2724.054
```

## reciprocal-0-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,958.398,960.449,987.352
synth/p32/u7/unchanged,sample,32768,962.420,968.217,976.565
synth/p32/u7/automation,sample,32768,1075.764,1079.040,1082.879
synth/p32/u7/idle,sample,65536,365.253,369.528,370.376
synth/p32/u7/released,sample,65536,366.775,370.340,372.063
synth/p32/u7/sine,sample,16384,1582.486,1583.427,1584.416
synth/p32/u7/detune,sample,16384,2105.300,2106.467,2113.732
synth/p32/u7/width,sample,32768,965.579,975.402,977.593
synth/p32/u7/width-changing,sample,8192,2673.977,2675.128,2696.471
synth/p32/u7/pan-changing,sample,8192,2640.533,2642.115,2644.135
```

## reciprocal-1-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,998.933,1016.786,1019.008
synth/p32/u7/unchanged,sample,32768,1011.624,1020.097,1024.734
synth/p32/u7/automation,sample,32768,1110.833,1128.624,1130.726
synth/p32/u7/idle,sample,65536,368.587,369.248,370.286
synth/p32/u7/released,sample,65536,365.491,369.989,375.165
synth/p32/u7/sine,sample,16384,1568.223,1569.254,1579.554
synth/p32/u7/detune,sample,16384,2095.102,2096.244,2097.072
synth/p32/u7/width,sample,32768,997.483,1016.794,1021.630
synth/p32/u7/width-changing,sample,8192,2673.170,2678.360,2680.737
synth/p32/u7/pan-changing,sample,8192,2639.876,2641.300,2642.745
```

## recommended-0-all

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,25.960,25.989,26.018
synth/p1/u1/unchanged,sample,1048576,31.323,31.366,31.478
synth/p1/u1/automation,sample,524288,59.197,59.218,59.346
synth/p1/u1/idle,sample,2097152,18.099,18.114,18.132
synth/p1/u1/released,sample,2097152,18.094,18.101,18.126
synth/p1/u1/sine,sample,1048576,37.195,37.202,37.228
synth/p1/u1/detune,sample,262144,108.847,108.866,108.977
synth/p1/u1/width,sample,1048576,31.328,31.379,31.413
synth/p1/u1/width-changing,sample,524288,56.769,56.792,56.821
synth/p1/u1/pan-changing,sample,524288,58.089,58.130,58.159
synth/p1/u7/render,sample,1048576,29.238,29.253,29.440
synth/p1/u7/unchanged,sample,1048576,34.243,34.287,34.301
synth/p1/u7/automation,sample,524288,64.284,64.389,64.440
synth/p1/u7/idle,sample,2097152,18.097,18.108,18.159
synth/p1/u7/released,sample,2097152,18.102,18.106,18.119
synth/p1/u7/sine,sample,524288,51.663,51.677,51.692
synth/p1/u7/detune,sample,262144,135.311,135.434,135.756
synth/p1/u7/width,sample,1048576,34.244,34.265,34.306
synth/p1/u7/width-changing,sample,262144,95.629,95.672,95.736
synth/p1/u7/pan-changing,sample,262144,95.806,95.819,95.966
synth/p8/u1/render,sample,131072,201.894,202.062,203.612
synth/p8/u1/unchanged,sample,131072,207.839,208.052,208.320
synth/p8/u1/automation,sample,131072,256.576,256.923,259.411
synth/p8/u1/idle,sample,262144,92.716,93.216,93.563
synth/p8/u1/released,sample,262144,92.290,92.676,93.169
synth/p8/u1/sine,sample,131072,252.978,253.285,253.829
synth/p8/u1/detune,sample,65536,340.065,340.143,340.309
synth/p8/u1/width,sample,131072,207.698,207.970,208.323
synth/p8/u1/width-changing,sample,131072,230.353,230.567,231.075
synth/p8/u1/pan-changing,sample,131072,232.325,232.728,233.852
synth/p8/u7/render,sample,131072,228.082,228.224,229.741
synth/p8/u7/unchanged,sample,131072,233.809,234.023,234.417
synth/p8/u7/automation,sample,131072,288.897,289.080,289.364
synth/p8/u7/idle,sample,262144,92.276,92.468,92.815
synth/p8/u7/released,sample,262144,92.315,92.612,93.400
synth/p8/u7/sine,sample,65536,368.298,368.875,369.445
synth/p8/u7/detune,sample,65536,550.665,550.714,551.898
synth/p8/u7/width,sample,131072,233.853,234.037,234.151
synth/p8/u7/width-changing,sample,131072,294.267,294.752,296.683
synth/p8/u7/pan-changing,sample,131072,296.425,296.999,297.441
synth/p32/u1/render,sample,32768,792.954,793.830,794.723
synth/p32/u1/unchanged,sample,32768,799.034,799.492,801.075
synth/p32/u1/automation,sample,32768,924.676,926.372,930.573
synth/p32/u1/idle,sample,65536,355.259,357.323,359.506
synth/p32/u1/released,sample,65536,355.028,357.638,359.749
synth/p32/u1/sine,sample,32768,994.387,996.891,1001.376
synth/p32/u1/detune,sample,32768,1131.029,1132.233,1134.902
synth/p32/u1/width,sample,32768,798.954,799.558,801.455
synth/p32/u1/width-changing,sample,32768,820.005,822.108,822.554
synth/p32/u1/pan-changing,sample,32768,822.504,822.891,823.309
synth/p32/u7/render,sample,32768,898.422,899.555,901.067
synth/p32/u7/unchanged,sample,32768,905.109,907.093,911.381
synth/p32/u7/automation,sample,32768,1049.836,1051.099,1053.827
synth/p32/u7/idle,sample,65536,355.413,356.238,358.339
synth/p32/u7/released,sample,65536,355.894,358.646,359.307
synth/p32/u7/sine,sample,16384,1450.299,1456.254,1460.719
synth/p32/u7/detune,sample,16384,1971.255,1971.938,1974.278
synth/p32/u7/width,sample,32768,904.345,905.394,907.818
synth/p32/u7/width-changing,sample,32768,965.728,966.310,966.838
synth/p32/u7/pan-changing,sample,32768,966.836,967.832,970.702
```

## recommended-1-all

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,25.952,25.981,26.014
synth/p1/u1/unchanged,sample,1048576,31.345,31.412,31.432
synth/p1/u1/automation,sample,524288,59.163,59.301,59.361
synth/p1/u1/idle,sample,2097152,18.095,18.104,18.109
synth/p1/u1/released,sample,2097152,18.103,18.143,18.180
synth/p1/u1/sine,sample,1048576,37.185,37.191,37.329
synth/p1/u1/detune,sample,262144,108.860,108.875,109.072
synth/p1/u1/width,sample,1048576,31.377,31.444,31.483
synth/p1/u1/width-changing,sample,524288,56.733,56.772,56.827
synth/p1/u1/pan-changing,sample,524288,58.147,58.183,58.202
synth/p1/u7/render,sample,1048576,29.239,29.251,29.269
synth/p1/u7/unchanged,sample,1048576,34.235,34.264,34.435
synth/p1/u7/automation,sample,524288,64.276,64.423,64.458
synth/p1/u7/idle,sample,2097152,18.089,18.097,18.109
synth/p1/u7/released,sample,2097152,18.088,18.099,18.151
synth/p1/u7/sine,sample,524288,51.660,51.668,51.685
synth/p1/u7/detune,sample,262144,135.333,135.434,135.999
synth/p1/u7/width,sample,1048576,34.239,34.250,34.270
synth/p1/u7/width-changing,sample,262144,95.635,95.653,96.265
synth/p1/u7/pan-changing,sample,262144,95.784,95.814,96.444
synth/p8/u1/render,sample,131072,201.827,201.852,202.122
synth/p8/u1/unchanged,sample,131072,207.583,207.823,210.868
synth/p8/u1/automation,sample,131072,256.607,256.924,257.415
synth/p8/u1/idle,sample,262144,92.248,92.596,92.759
synth/p8/u1/released,sample,262144,92.480,92.676,93.016
synth/p8/u1/sine,sample,131072,252.730,253.221,253.400
synth/p8/u1/detune,sample,65536,339.659,339.845,340.126
synth/p8/u1/width,sample,131072,207.747,207.955,208.213
synth/p8/u1/width-changing,sample,131072,230.096,230.652,230.783
synth/p8/u1/pan-changing,sample,131072,232.224,232.471,232.669
synth/p8/u7/render,sample,131072,228.041,228.075,228.268
synth/p8/u7/unchanged,sample,131072,234.048,234.255,234.561
synth/p8/u7/automation,sample,131072,288.511,288.863,289.046
synth/p8/u7/idle,sample,262144,92.302,92.432,92.949
synth/p8/u7/released,sample,262144,92.329,92.648,93.333
synth/p8/u7/sine,sample,65536,368.194,368.444,369.041
synth/p8/u7/detune,sample,65536,550.670,550.771,552.668
synth/p8/u7/width,sample,131072,233.328,234.210,234.322
synth/p8/u7/width-changing,sample,131072,294.437,294.723,294.843
synth/p8/u7/pan-changing,sample,131072,296.789,297.044,298.116
synth/p32/u1/render,sample,32768,793.551,794.306,794.588
synth/p32/u1/unchanged,sample,32768,799.459,799.885,800.652
synth/p32/u1/automation,sample,32768,925.169,926.467,928.672
synth/p32/u1/idle,sample,65536,356.015,356.944,358.653
synth/p32/u1/released,sample,65536,355.788,356.767,357.569
synth/p32/u1/sine,sample,32768,1011.334,1012.423,1013.060
synth/p32/u1/detune,sample,32768,1136.992,1137.691,1141.653
synth/p32/u1/width,sample,32768,799.324,799.833,801.426
synth/p32/u1/width-changing,sample,32768,822.048,823.756,829.718
synth/p32/u1/pan-changing,sample,32768,823.690,825.185,832.449
synth/p32/u7/render,sample,32768,901.036,901.684,904.109
synth/p32/u7/unchanged,sample,32768,904.320,906.573,908.246
synth/p32/u7/automation,sample,32768,1050.433,1052.872,1056.698
synth/p32/u7/idle,sample,65536,355.259,356.813,359.752
synth/p32/u7/released,sample,65536,355.609,356.355,357.713
synth/p32/u7/sine,sample,16384,1452.970,1453.645,1455.602
synth/p32/u7/detune,sample,16384,1984.687,1985.335,1986.269
synth/p32/u7/width,sample,32768,905.154,906.459,907.679
synth/p32/u7/width-changing,sample,32768,970.057,972.925,980.363
synth/p32/u7/pan-changing,sample,32768,973.946,976.818,979.750
```

## recommended-effective-0-effective-p1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,26.006,26.021,26.442
synth/p1/u1/unchanged,sample,1048576,31.350,31.404,31.426
synth/p1/u1/automation,sample,524288,59.725,59.802,59.853
synth/p1/u1/idle,sample,2097152,18.125,18.133,18.202
synth/p1/u1/released,sample,2097152,18.125,18.137,18.154
synth/p1/u1/sine,sample,1048576,37.018,37.030,37.059
synth/p1/u1/detune,sample,262144,109.231,109.264,109.280
synth/p1/u1/width,sample,1048576,31.354,31.426,31.474
synth/p1/u1/width-changing,sample,524288,44.811,44.898,45.017
synth/p1/u1/pan-changing,sample,524288,59.659,59.686,60.145
synth/p1/u7/render,sample,1048576,29.319,29.330,29.364
synth/p1/u7/unchanged,sample,1048576,34.315,34.336,34.362
synth/p1/u7/automation,sample,524288,64.444,64.471,64.480
synth/p1/u7/idle,sample,2097152,18.113,18.121,18.138
synth/p1/u7/released,sample,2097152,18.113,18.128,18.144
synth/p1/u7/sine,sample,524288,51.727,51.819,51.948
synth/p1/u7/detune,sample,262144,135.124,135.189,135.208
synth/p1/u7/width,sample,1048576,34.301,34.352,34.373
synth/p1/u7/width-changing,sample,262144,96.682,96.711,96.754
synth/p1/u7/pan-changing,sample,262144,96.505,96.651,97.263
```

## recommended-effective-0-effective-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,905.891,906.193,907.645
synth/p32/u7/unchanged,sample,32768,910.656,912.863,915.185
synth/p32/u7/automation,sample,32768,1055.496,1057.889,1058.918
synth/p32/u7/idle,sample,65536,362.539,364.807,368.851
synth/p32/u7/released,sample,65536,359.565,364.276,370.425
synth/p32/u7/sine,sample,16384,1461.024,1462.157,1463.497
synth/p32/u7/detune,sample,16384,1977.557,1977.667,1978.319
synth/p32/u7/width,sample,32768,910.668,912.365,912.878
synth/p32/u7/width-changing,sample,32768,971.556,972.880,974.195
synth/p32/u7/pan-changing,sample,32768,974.111,975.378,976.254
```

## recommended-effective-1-effective-p1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,26.062,26.075,26.101
synth/p1/u1/unchanged,sample,1048576,31.460,31.494,31.559
synth/p1/u1/automation,sample,524288,59.511,59.600,59.741
synth/p1/u1/idle,sample,2097152,18.086,18.097,18.106
synth/p1/u1/released,sample,2097152,18.088,18.092,18.101
synth/p1/u1/sine,sample,1048576,37.026,37.084,37.141
synth/p1/u1/detune,sample,262144,111.179,111.248,111.290
synth/p1/u1/width,sample,1048576,31.493,31.514,31.600
synth/p1/u1/width-changing,sample,524288,44.734,44.842,45.218
synth/p1/u1/pan-changing,sample,524288,58.451,58.490,58.546
synth/p1/u7/render,sample,1048576,29.302,29.321,29.335
synth/p1/u7/unchanged,sample,1048576,34.343,34.411,34.443
synth/p1/u7/automation,sample,524288,64.389,64.438,64.531
synth/p1/u7/idle,sample,2097152,18.088,18.095,18.110
synth/p1/u7/released,sample,2097152,18.084,18.086,18.097
synth/p1/u7/sine,sample,524288,51.759,51.799,51.818
synth/p1/u7/detune,sample,262144,136.860,136.936,136.967
synth/p1/u7/width,sample,1048576,34.347,34.371,34.412
synth/p1/u7/width-changing,sample,262144,96.319,96.351,96.381
synth/p1/u7/pan-changing,sample,262144,96.428,96.448,96.471
```

## recommended-effective-1-effective-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,905.357,907.785,912.739
synth/p32/u7/unchanged,sample,32768,912.149,914.419,915.517
synth/p32/u7/automation,sample,32768,1051.534,1053.804,1054.667
synth/p32/u7/idle,sample,65536,361.442,365.127,368.343
synth/p32/u7/released,sample,65536,361.417,364.393,368.602
synth/p32/u7/sine,sample,16384,1457.861,1459.681,1460.024
synth/p32/u7/detune,sample,16384,1974.198,1975.108,1976.350
synth/p32/u7/width,sample,32768,913.318,915.261,917.351
synth/p32/u7/width-changing,sample,32768,972.940,974.361,975.700
synth/p32/u7/pan-changing,sample,32768,974.394,975.271,975.821
```

## scale-0-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1013.794,1019.169,1022.232
synth/p32/u7/unchanged,sample,32768,1017.956,1024.178,1027.663
synth/p32/u7/automation,sample,32768,1091.796,1116.098,1126.947
synth/p32/u7/idle,sample,65536,366.757,367.933,370.147
synth/p32/u7/released,sample,65536,365.967,367.955,371.495
synth/p32/u7/sine,sample,16384,1543.325,1543.649,1544.547
synth/p32/u7/detune,sample,16384,2082.668,2083.339,2084.888
synth/p32/u7/width,sample,32768,1023.575,1024.822,1025.422
synth/p32/u7/width-changing,sample,8192,2653.888,2655.043,2672.723
synth/p32/u7/pan-changing,sample,8192,2617.751,2618.250,2634.307
```

## scale-1-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,989.762,1001.357,1006.183
synth/p32/u7/unchanged,sample,32768,992.908,1000.193,1013.593
synth/p32/u7/automation,sample,32768,1065.091,1071.342,1072.412
synth/p32/u7/idle,sample,65536,364.583,368.443,373.299
synth/p32/u7/released,sample,65536,365.732,369.900,371.536
synth/p32/u7/sine,sample,16384,1548.911,1549.410,1550.717
synth/p32/u7/detune,sample,16384,2087.105,2089.205,2090.899
synth/p32/u7/width,sample,32768,990.777,998.869,1013.616
synth/p32/u7/width-changing,sample,8192,2651.501,2654.673,2656.951
synth/p32/u7/pan-changing,sample,8192,2610.309,2615.247,2617.326
```

## shared-0-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,954.505,971.968,987.158
synth/p32/u7/unchanged,sample,32768,972.011,974.783,983.545
synth/p32/u7/automation,sample,32768,1071.978,1076.110,1081.114
synth/p32/u7/idle,sample,65536,354.923,359.001,361.924
synth/p32/u7/released,sample,65536,354.997,357.395,359.475
synth/p32/u7/sine,sample,16384,1568.316,1569.308,1570.238
synth/p32/u7/detune,sample,16384,2117.164,2117.849,2122.185
synth/p32/u7/width,sample,32768,969.412,977.297,982.681
synth/p32/u7/width-changing,sample,32768,1121.672,1122.772,1126.956
synth/p32/u7/pan-changing,sample,32768,1123.713,1125.719,1133.259
```

## shared-1-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,973.666,982.977,990.944
synth/p32/u7/unchanged,sample,32768,974.780,990.129,999.756
synth/p32/u7/automation,sample,32768,1064.714,1065.933,1068.578
synth/p32/u7/idle,sample,65536,356.156,357.923,360.544
synth/p32/u7/released,sample,65536,357.853,358.981,360.927
synth/p32/u7/sine,sample,16384,1568.287,1569.431,1572.132
synth/p32/u7/detune,sample,16384,2115.017,2117.061,2120.424
synth/p32/u7/width,sample,32768,976.913,985.387,992.240
synth/p32/u7/width-changing,sample,32768,1126.865,1127.421,1132.145
synth/p32/u7/pan-changing,sample,32768,1125.190,1126.558,1127.782
```

## shared-effective-0-effective-p1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,28.098,28.134,28.193
synth/p1/u1/unchanged,sample,1048576,32.887,33.069,33.236
synth/p1/u1/automation,sample,524288,59.441,59.600,59.924
synth/p1/u1/idle,sample,2097152,18.111,18.121,18.126
synth/p1/u1/released,sample,2097152,18.111,18.123,18.151
synth/p1/u1/sine,sample,524288,40.345,40.450,40.522
synth/p1/u1/detune,sample,262144,113.154,113.545,113.971
synth/p1/u1/width,sample,1048576,32.989,33.056,33.148
synth/p1/u1/width-changing,sample,524288,47.413,47.628,47.749
synth/p1/u1/pan-changing,sample,524288,61.452,61.620,61.964
synth/p1/u7/render,sample,1048576,30.835,30.863,30.882
synth/p1/u7/unchanged,sample,1048576,36.074,36.178,36.258
synth/p1/u7/automation,sample,524288,64.716,64.778,64.839
synth/p1/u7/idle,sample,2097152,18.100,18.105,18.114
synth/p1/u7/released,sample,2097152,18.098,18.101,18.106
synth/p1/u7/sine,sample,524288,55.257,55.274,55.347
synth/p1/u7/detune,sample,262144,138.262,138.480,138.579
synth/p1/u7/width,sample,1048576,35.915,36.112,36.259
synth/p1/u7/width-changing,sample,262144,98.842,98.889,99.437
synth/p1/u7/pan-changing,sample,262144,98.426,98.466,98.520
```

## shared-effective-0-effective-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,950.755,953.813,955.261
synth/p32/u7/unchanged,sample,32768,956.240,959.577,962.517
synth/p32/u7/automation,sample,32768,1054.526,1056.520,1061.451
synth/p32/u7/idle,sample,65536,355.682,358.585,360.745
synth/p32/u7/released,sample,65536,357.898,358.524,359.694
synth/p32/u7/sine,sample,16384,1570.961,1573.627,1575.983
synth/p32/u7/detune,sample,16384,2097.693,2098.715,2100.738
synth/p32/u7/width,sample,32768,975.177,977.802,981.837
synth/p32/u7/width-changing,sample,32768,1033.019,1033.790,1034.915
synth/p32/u7/pan-changing,sample,32768,1034.743,1035.771,1041.743
```

## shared-effective-1-effective-p1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,28.034,28.125,28.175
synth/p1/u1/unchanged,sample,1048576,33.059,33.137,33.343
synth/p1/u1/automation,sample,524288,59.384,59.534,59.889
synth/p1/u1/idle,sample,2097152,18.066,18.074,18.088
synth/p1/u1/released,sample,2097152,18.062,18.072,18.130
synth/p1/u1/sine,sample,524288,40.338,40.491,40.512
synth/p1/u1/detune,sample,262144,112.774,113.220,113.284
synth/p1/u1/width,sample,1048576,33.103,33.144,33.396
synth/p1/u1/width-changing,sample,524288,47.684,47.828,47.942
synth/p1/u1/pan-changing,sample,524288,60.994,61.071,61.391
synth/p1/u7/render,sample,1048576,30.822,30.883,31.034
synth/p1/u7/unchanged,sample,1048576,36.101,36.196,36.220
synth/p1/u7/automation,sample,524288,64.630,64.722,64.755
synth/p1/u7/idle,sample,2097152,18.077,18.093,18.141
synth/p1/u7/released,sample,2097152,18.083,18.088,18.151
synth/p1/u7/sine,sample,524288,55.311,55.344,55.410
synth/p1/u7/detune,sample,262144,138.328,138.376,138.589
synth/p1/u7/width,sample,1048576,36.149,36.174,36.242
synth/p1/u7/width-changing,sample,262144,98.804,98.898,98.920
synth/p1/u7/pan-changing,sample,262144,98.318,98.351,98.380
```

## shared-effective-1-effective-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,959.566,960.897,962.388
synth/p32/u7/unchanged,sample,32768,966.605,969.382,971.159
synth/p32/u7/automation,sample,32768,1060.655,1062.406,1064.538
synth/p32/u7/idle,sample,65536,356.783,359.774,362.415
synth/p32/u7/released,sample,65536,356.579,359.067,360.393
synth/p32/u7/sine,sample,16384,1569.248,1569.913,1571.179
synth/p32/u7/detune,sample,16384,2107.445,2111.382,2111.906
synth/p32/u7/width,sample,32768,962.701,966.890,969.938
synth/p32/u7/width-changing,sample,32768,1028.501,1036.315,1040.862
synth/p32/u7/pan-changing,sample,32768,1038.397,1042.170,1043.663
```

## shared-paired-0-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1000.845,1007.535,1010.003
synth/p32/u7/unchanged,sample,32768,1010.890,1021.932,1031.971
synth/p32/u7/automation,sample,32768,1064.218,1073.175,1084.518
synth/p32/u7/idle,sample,65536,354.171,355.513,357.147
synth/p32/u7/released,sample,65536,351.545,357.162,361.251
synth/p32/u7/sine,sample,16384,1603.354,1604.334,1604.866
synth/p32/u7/detune,sample,16384,2165.425,2165.726,2171.442
synth/p32/u7/width,sample,32768,1008.567,1028.408,1032.982
synth/p32/u7/width-changing,sample,32768,1170.742,1171.772,1174.383
synth/p32/u7/pan-changing,sample,32768,1166.989,1170.318,1171.170
```

## shared-paired-1-p32

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,991.083,993.674,994.110
synth/p32/u7/unchanged,sample,32768,997.786,1001.257,1003.262
synth/p32/u7/automation,sample,32768,1047.898,1050.864,1056.560
synth/p32/u7/idle,sample,65536,351.991,353.260,355.828
synth/p32/u7/released,sample,65536,349.774,354.187,357.016
synth/p32/u7/sine,sample,16384,1600.268,1600.825,1602.306
synth/p32/u7/detune,sample,16384,2157.663,2159.662,2160.891
synth/p32/u7/width,sample,32768,999.434,1001.609,1004.570
synth/p32/u7/width-changing,sample,32768,1108.576,1112.157,1121.111
synth/p32/u7/pan-changing,sample,32768,1108.379,1112.782,1118.840
```

## shared-ref-0-all

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.390,27.399,27.424
synth/p1/u1/unchanged,sample,1048576,32.925,32.952,33.014
synth/p1/u1/automation,sample,524288,59.388,59.459,59.760
synth/p1/u1/idle,sample,2097152,18.143,18.164,18.194
synth/p1/u1/released,sample,2097152,18.151,18.165,18.179
synth/p1/u1/sine,sample,524288,40.482,40.508,40.516
synth/p1/u1/detune,sample,262144,112.700,113.257,113.610
synth/p1/u1/width,sample,1048576,32.842,32.934,33.084
synth/p1/u1/width-changing,sample,524288,59.561,59.646,59.823
synth/p1/u1/pan-changing,sample,524288,60.552,60.803,60.846
synth/p1/u7/render,sample,1048576,30.847,30.874,30.907
synth/p1/u7/unchanged,sample,1048576,35.830,35.872,36.158
synth/p1/u7/automation,sample,524288,64.716,64.781,64.882
synth/p1/u7/idle,sample,2097152,18.134,18.150,18.156
synth/p1/u7/released,sample,2097152,18.129,18.141,18.163
synth/p1/u7/sine,sample,524288,55.203,55.219,55.237
synth/p1/u7/detune,sample,262144,138.521,138.673,139.083
synth/p1/u7/width,sample,1048576,35.844,35.905,35.962
synth/p1/u7/width-changing,sample,262144,98.489,98.536,99.267
synth/p1/u7/pan-changing,sample,262144,97.539,97.566,97.650
synth/p8/u1/render,sample,131072,212.234,212.362,212.484
synth/p8/u1/unchanged,sample,131072,218.239,218.296,219.219
synth/p8/u1/automation,sample,131072,259.654,259.726,259.970
synth/p8/u1/idle,sample,262144,93.345,93.700,94.105
synth/p8/u1/released,sample,262144,92.819,93.534,94.823
synth/p8/u1/sine,sample,131072,278.753,278.920,279.257
synth/p8/u1/detune,sample,65536,364.994,365.271,366.577
synth/p8/u1/width,sample,131072,218.226,218.487,218.575
synth/p8/u1/width-changing,sample,131072,241.758,242.384,243.402
synth/p8/u1/pan-changing,sample,131072,243.857,244.161,245.927
synth/p8/u7/render,sample,131072,240.723,240.822,242.259
synth/p8/u7/unchanged,sample,131072,246.345,247.004,247.297
synth/p8/u7/automation,sample,131072,290.120,290.586,291.903
synth/p8/u7/idle,sample,262144,93.162,93.348,94.115
synth/p8/u7/released,sample,262144,93.226,93.811,94.312
synth/p8/u7/sine,sample,65536,397.166,397.307,397.623
synth/p8/u7/detune,sample,65536,580.527,580.973,581.669
synth/p8/u7/width,sample,131072,246.744,247.104,249.499
synth/p8/u7/width-changing,sample,65536,308.732,309.332,309.807
synth/p8/u7/pan-changing,sample,65536,310.048,310.232,312.833
synth/p32/u1/render,sample,32768,835.306,836.057,837.377
synth/p32/u1/unchanged,sample,32768,842.269,842.775,849.909
synth/p32/u1/automation,sample,32768,937.266,937.714,942.838
synth/p32/u1/idle,sample,65536,358.577,363.045,367.331
synth/p32/u1/released,sample,65536,359.372,364.360,369.745
synth/p32/u1/sine,sample,32768,1108.578,1112.005,1114.402
synth/p32/u1/detune,sample,16384,1241.151,1243.413,1244.218
synth/p32/u1/width,sample,32768,841.491,842.026,842.374
synth/p32/u1/width-changing,sample,32768,864.586,865.182,866.028
synth/p32/u1/pan-changing,sample,32768,865.905,867.064,870.284
synth/p32/u7/render,sample,32768,949.424,951.121,954.999
synth/p32/u7/unchanged,sample,32768,956.680,957.553,958.007
synth/p32/u7/automation,sample,32768,1053.419,1054.295,1055.033
synth/p32/u7/idle,sample,65536,362.425,364.681,369.624
synth/p32/u7/released,sample,65536,361.626,363.415,367.865
synth/p32/u7/sine,sample,16384,1564.847,1565.647,1567.407
synth/p32/u7/detune,sample,16384,2104.445,2106.383,2109.074
synth/p32/u7/width,sample,32768,954.831,956.825,958.901
synth/p32/u7/width-changing,sample,32768,1018.872,1019.058,1020.344
synth/p32/u7/pan-changing,sample,32768,1021.015,1022.819,1025.318
```

## shared-ref-1-all

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.367,27.376,27.568
synth/p1/u1/unchanged,sample,1048576,33.000,33.045,33.143
synth/p1/u1/automation,sample,524288,59.076,59.150,59.547
synth/p1/u1/idle,sample,2097152,18.132,18.138,18.175
synth/p1/u1/released,sample,2097152,18.131,18.143,18.184
synth/p1/u1/sine,sample,524288,40.666,40.703,40.763
synth/p1/u1/detune,sample,262144,114.778,114.956,115.294
synth/p1/u1/width,sample,1048576,32.950,33.086,33.332
synth/p1/u1/width-changing,sample,524288,59.433,59.473,59.567
synth/p1/u1/pan-changing,sample,524288,60.578,60.643,60.679
synth/p1/u7/render,sample,1048576,30.780,30.808,30.846
synth/p1/u7/unchanged,sample,1048576,35.978,36.020,36.129
synth/p1/u7/automation,sample,524288,64.474,64.512,64.701
synth/p1/u7/idle,sample,2097152,18.135,18.149,18.226
synth/p1/u7/released,sample,2097152,18.124,18.156,18.163
synth/p1/u7/sine,sample,524288,55.334,55.375,55.388
synth/p1/u7/detune,sample,262144,140.179,140.350,140.405
synth/p1/u7/width,sample,1048576,35.914,35.925,35.998
synth/p1/u7/width-changing,sample,262144,98.396,98.457,98.975
synth/p1/u7/pan-changing,sample,262144,97.479,97.544,97.585
synth/p8/u1/render,sample,131072,212.278,212.304,212.489
synth/p8/u1/unchanged,sample,131072,218.374,218.634,219.647
synth/p8/u1/automation,sample,131072,259.364,259.627,260.864
synth/p8/u1/idle,sample,262144,93.328,93.805,94.512
synth/p8/u1/released,sample,262144,92.512,93.225,94.040
synth/p8/u1/sine,sample,131072,279.038,279.162,279.988
synth/p8/u1/detune,sample,65536,366.803,366.986,367.066
synth/p8/u1/width,sample,131072,218.034,218.497,218.673
synth/p8/u1/width-changing,sample,131072,241.776,242.746,244.329
synth/p8/u1/pan-changing,sample,131072,243.542,244.013,245.159
synth/p8/u7/render,sample,131072,239.857,240.068,241.624
synth/p8/u7/unchanged,sample,131072,246.061,246.307,247.311
synth/p8/u7/automation,sample,131072,288.587,288.993,289.636
synth/p8/u7/idle,sample,262144,92.915,93.468,94.956
synth/p8/u7/released,sample,262144,92.466,93.370,94.161
synth/p8/u7/sine,sample,65536,396.791,397.039,397.546
synth/p8/u7/detune,sample,65536,582.100,582.452,582.698
synth/p8/u7/width,sample,131072,245.563,246.085,247.209
synth/p8/u7/width-changing,sample,65536,307.397,308.700,309.537
synth/p8/u7/pan-changing,sample,65536,309.217,309.340,309.716
synth/p32/u1/render,sample,32768,835.106,835.818,836.590
synth/p32/u1/unchanged,sample,32768,842.303,844.018,851.478
synth/p32/u1/automation,sample,32768,937.325,937.804,943.544
synth/p32/u1/idle,sample,65536,359.202,364.006,366.749
synth/p32/u1/released,sample,65536,363.778,365.702,367.231
synth/p32/u1/sine,sample,32768,1097.707,1098.728,1100.990
synth/p32/u1/detune,sample,16384,1238.881,1241.375,1248.219
synth/p32/u1/width,sample,32768,842.806,843.487,844.789
synth/p32/u1/width-changing,sample,32768,865.107,865.448,866.326
synth/p32/u1/pan-changing,sample,32768,865.521,866.802,867.643
synth/p32/u7/render,sample,32768,947.958,949.067,959.261
synth/p32/u7/unchanged,sample,32768,956.877,960.010,965.493
synth/p32/u7/automation,sample,32768,1049.113,1050.589,1052.128
synth/p32/u7/idle,sample,65536,360.202,363.823,369.811
synth/p32/u7/released,sample,65536,360.798,365.668,367.640
synth/p32/u7/sine,sample,16384,1561.694,1562.380,1563.704
synth/p32/u7/detune,sample,16384,2095.923,2096.867,2100.513
synth/p32/u7/width,sample,32768,955.471,959.754,962.063
synth/p32/u7/width-changing,sample,32768,1015.717,1017.276,1018.426
synth/p32/u7/pan-changing,sample,32768,1019.379,1021.082,1024.159
```

## 波形差の集計

```json
{
  "samples": 2064384,
  "peak": 34.69062058629562,
  "variants": {
    "shared": {
      "bit_differences": 0,
      "max_absolute_error": 0.0,
      "relative_rms": 0.0,
      "worst_case_relative_rms": 0.0
    },
    "paired": {
      "bit_differences": 0,
      "max_absolute_error": 0.0,
      "relative_rms": 0.0,
      "worst_case_relative_rms": 0.0
    },
    "reciprocal": {
      "bit_differences": 883981,
      "max_absolute_error": 1.305622276959184e-13,
      "relative_rms": 8.571293721318174e-16,
      "worst_case_relative_rms": 3.241376624004265e-13
    },
    "scale": {
      "bit_differences": 1068717,
      "max_absolute_error": 2.7711166694643907e-13,
      "relative_rms": 7.441339310214389e-16,
      "worst_case_relative_rms": 6.988618235654098e-13
    },
    "lut": {
      "bit_differences": 1478222,
      "max_absolute_error": 1.1909441759883066e-05,
      "relative_rms": 2.4249035907485296e-07,
      "worst_case_relative_rms": 5.397094816393574e-07
    },
    "combined": {
      "bit_differences": 1138062,
      "max_absolute_error": 1.1901590823981678e-13,
      "relative_rms": 9.006305006612923e-16,
      "worst_case_relative_rms": 6.988201029930754e-13
    },
    "shared-paired": {
      "bit_differences": 0,
      "max_absolute_error": 0.0,
      "relative_rms": 0.0,
      "worst_case_relative_rms": 0.0
    },
    "shared-ref": {
      "bit_differences": 0,
      "max_absolute_error": 0.0,
      "relative_rms": 0.0,
      "worst_case_relative_rms": 0.0
    },
    "recommended": {
      "bit_differences": 1138062,
      "max_absolute_error": 1.1901590823981678e-13,
      "relative_rms": 9.006305006612923e-16,
      "worst_case_relative_rms": 6.988201029930754e-13
    }
  }
}
```
