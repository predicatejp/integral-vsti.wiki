# 共通化＋テーブル参照比較の生データ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

0/1/2は測定巡回。各行のmin/median/maxは7バッチの値。

## combined-0

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,25.971,25.978,26.028
synth/p1/u1/width,sample,1048576,31.378,31.430,31.487
synth/p1/u1/width-changing,sample,524288,44.929,44.980,45.034
synth/p1/u1/pan-changing,sample,524288,59.653,59.685,59.754
synth/p1/u7/render,sample,1048576,29.280,29.293,29.307
synth/p1/u7/width,sample,1048576,34.282,34.305,34.487
synth/p1/u7/width-changing,sample,262144,96.736,96.809,96.903
synth/p1/u7/pan-changing,sample,262144,96.719,96.761,96.782
synth/p8/u1/render,sample,131072,201.972,202.053,202.359
synth/p8/u1/width,sample,131072,207.771,208.201,208.427
synth/p8/u1/width-changing,sample,131072,221.059,221.137,221.273
synth/p8/u1/pan-changing,sample,131072,233.810,233.898,234.081
synth/p8/u7/render,sample,131072,228.623,228.705,228.847
synth/p8/u7/width,sample,131072,233.896,234.747,235.111
synth/p8/u7/width-changing,sample,131072,296.829,296.920,297.174
synth/p8/u7/pan-changing,sample,131072,298.424,298.689,299.084
synth/p32/u1/render,sample,32768,794.399,794.692,795.090
synth/p32/u1/width,sample,32768,800.517,800.972,803.258
synth/p32/u1/width-changing,sample,32768,812.736,812.975,815.393
synth/p32/u1/pan-changing,sample,32768,826.368,826.627,827.233
synth/p32/u7/render,sample,32768,903.348,904.983,907.633
synth/p32/u7/width,sample,32768,909.174,909.673,910.817
synth/p32/u7/width-changing,sample,32768,972.886,975.896,977.495
synth/p32/u7/pan-changing,sample,32768,977.017,981.896,987.074
```

## combined-1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,25.970,25.978,25.985
synth/p1/u1/width,sample,1048576,31.407,31.433,31.611
synth/p1/u1/width-changing,sample,524288,44.909,44.931,44.974
synth/p1/u1/pan-changing,sample,524288,59.751,59.793,60.167
synth/p1/u7/render,sample,1048576,29.284,29.291,29.298
synth/p1/u7/width,sample,1048576,34.305,34.339,34.534
synth/p1/u7/width-changing,sample,262144,96.696,96.777,96.812
synth/p1/u7/pan-changing,sample,262144,96.705,96.732,96.769
synth/p8/u1/render,sample,131072,201.885,202.092,203.440
synth/p8/u1/width,sample,131072,207.797,208.189,208.468
synth/p8/u1/width-changing,sample,131072,220.982,221.103,222.605
synth/p8/u1/pan-changing,sample,131072,233.787,233.993,234.108
synth/p8/u7/render,sample,131072,228.762,228.802,228.903
synth/p8/u7/width,sample,131072,233.939,234.084,234.836
synth/p8/u7/width-changing,sample,131072,296.711,297.016,297.163
synth/p8/u7/pan-changing,sample,131072,298.212,298.732,298.943
synth/p32/u1/render,sample,32768,794.368,794.581,795.516
synth/p32/u1/width,sample,32768,800.693,801.430,808.052
synth/p32/u1/width-changing,sample,32768,812.630,813.047,815.896
synth/p32/u1/pan-changing,sample,32768,825.323,825.751,826.906
synth/p32/u7/render,sample,32768,902.673,904.610,907.415
synth/p32/u7/width,sample,32768,909.952,910.517,910.801
synth/p32/u7/width-changing,sample,32768,969.942,970.834,971.565
synth/p32/u7/pan-changing,sample,32768,972.456,973.429,974.615
```

## combined-2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,25.995,26.002,26.017
synth/p1/u1/width,sample,1048576,31.490,31.528,31.575
synth/p1/u1/width-changing,sample,524288,44.898,44.954,45.037
synth/p1/u1/pan-changing,sample,524288,58.640,58.671,58.714
synth/p1/u7/render,sample,1048576,29.399,29.441,29.627
synth/p1/u7/width,sample,1048576,34.403,34.416,34.449
synth/p1/u7/width-changing,sample,262144,96.509,96.611,96.724
synth/p1/u7/pan-changing,sample,262144,96.693,96.729,96.757
synth/p8/u1/render,sample,131072,202.018,202.188,202.316
synth/p8/u1/width,sample,131072,208.182,208.311,209.993
synth/p8/u1/width-changing,sample,131072,220.867,221.033,222.457
synth/p8/u1/pan-changing,sample,131072,233.433,233.621,233.751
synth/p8/u7/render,sample,131072,229.291,229.502,230.918
synth/p8/u7/width,sample,131072,234.775,235.103,235.551
synth/p8/u7/width-changing,sample,131072,296.778,297.249,297.961
synth/p8/u7/pan-changing,sample,131072,298.684,299.087,299.143
synth/p32/u1/render,sample,32768,793.725,794.771,796.041
synth/p32/u1/width,sample,32768,805.960,807.547,808.637
synth/p32/u1/width-changing,sample,32768,813.837,815.155,816.655
synth/p32/u1/pan-changing,sample,32768,825.236,825.659,832.711
synth/p32/u7/render,sample,32768,903.909,904.358,906.280
synth/p32/u7/width,sample,32768,917.766,920.718,922.569
synth/p32/u7/width-changing,sample,32768,975.391,976.466,977.190
synth/p32/u7/pan-changing,sample,32768,974.156,975.224,975.773
```

## combined-lut-0

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,25.990,25.996,26.018
synth/p1/u1/width,sample,1048576,31.435,31.480,31.503
synth/p1/u1/width-changing,sample,524288,44.791,44.825,44.914
synth/p1/u1/pan-changing,sample,524288,53.699,53.757,54.069
synth/p1/u7/render,sample,1048576,29.213,29.224,29.413
synth/p1/u7/width,sample,1048576,34.230,34.247,34.346
synth/p1/u7/width-changing,sample,524288,72.559,72.627,72.952
synth/p1/u7/pan-changing,sample,524288,73.454,73.500,73.809
synth/p8/u1/render,sample,131072,202.204,202.230,202.383
synth/p8/u1/width,sample,131072,208.060,208.189,208.534
synth/p8/u1/width-changing,sample,131072,220.881,221.027,221.301
synth/p8/u1/pan-changing,sample,131072,227.754,227.851,228.069
synth/p8/u7/render,sample,131072,228.216,228.341,228.399
synth/p8/u7/width,sample,131072,234.171,234.287,234.497
synth/p8/u7/width-changing,sample,131072,271.663,271.703,271.960
synth/p8/u7/pan-changing,sample,131072,272.891,272.963,273.081
synth/p32/u1/render,sample,32768,794.489,795.225,797.037
synth/p32/u1/width,sample,32768,800.425,800.854,802.647
synth/p32/u1/width-changing,sample,32768,811.751,813.144,814.597
synth/p32/u1/pan-changing,sample,32768,818.624,820.772,823.781
synth/p32/u7/render,sample,32768,899.706,900.296,901.390
synth/p32/u7/width,sample,32768,905.710,906.429,907.129
synth/p32/u7/width-changing,sample,32768,945.587,947.818,949.169
synth/p32/u7/pan-changing,sample,32768,954.377,957.280,959.554
```

## combined-lut-1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,25.962,25.975,26.004
synth/p1/u1/width,sample,1048576,31.413,31.453,31.509
synth/p1/u1/width-changing,sample,524288,44.850,44.894,44.951
synth/p1/u1/pan-changing,sample,524288,53.646,53.777,54.509
synth/p1/u7/render,sample,1048576,29.305,29.315,29.382
synth/p1/u7/width,sample,1048576,34.226,34.237,34.411
synth/p1/u7/width-changing,sample,524288,72.642,72.696,72.731
synth/p1/u7/pan-changing,sample,524288,73.435,73.466,73.772
synth/p8/u1/render,sample,131072,202.135,202.229,202.417
synth/p8/u1/width,sample,131072,208.062,208.233,208.520
synth/p8/u1/width-changing,sample,131072,221.065,221.148,221.161
synth/p8/u1/pan-changing,sample,131072,227.670,227.858,227.937
synth/p8/u7/render,sample,131072,228.312,228.398,228.505
synth/p8/u7/width,sample,131072,234.216,234.354,234.445
synth/p8/u7/width-changing,sample,131072,271.776,271.870,271.985
synth/p8/u7/pan-changing,sample,131072,272.912,273.045,274.536
synth/p32/u1/render,sample,32768,794.319,794.982,795.867
synth/p32/u1/width,sample,32768,800.272,800.921,801.442
synth/p32/u1/width-changing,sample,32768,812.745,813.446,819.660
synth/p32/u1/pan-changing,sample,32768,819.568,820.281,827.270
synth/p32/u7/render,sample,32768,900.542,902.820,903.371
synth/p32/u7/width,sample,32768,906.888,907.431,908.653
synth/p32/u7/width-changing,sample,32768,943.686,944.118,944.895
synth/p32/u7/pan-changing,sample,32768,946.913,947.364,953.541
```

## combined-lut-2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,25.993,26.003,26.019
synth/p1/u1/width,sample,1048576,31.449,31.491,31.785
synth/p1/u1/width-changing,sample,524288,44.734,44.849,45.176
synth/p1/u1/pan-changing,sample,524288,53.707,53.749,53.791
synth/p1/u7/render,sample,1048576,29.222,29.249,29.335
synth/p1/u7/width,sample,1048576,34.223,34.258,34.290
synth/p1/u7/width-changing,sample,524288,72.545,72.615,72.951
synth/p1/u7/pan-changing,sample,524288,73.423,73.458,73.525
synth/p8/u1/render,sample,131072,202.237,202.317,202.461
synth/p8/u1/width,sample,131072,208.271,208.442,208.708
synth/p8/u1/width-changing,sample,131072,220.968,221.138,221.587
synth/p8/u1/pan-changing,sample,131072,227.743,227.952,228.178
synth/p8/u7/render,sample,131072,228.339,228.379,228.470
synth/p8/u7/width,sample,131072,234.194,234.451,234.652
synth/p8/u7/width-changing,sample,131072,271.788,271.883,271.959
synth/p8/u7/pan-changing,sample,131072,273.097,274.298,275.659
synth/p32/u1/render,sample,32768,796.854,797.604,798.850
synth/p32/u1/width,sample,32768,802.652,803.931,807.286
synth/p32/u1/width-changing,sample,32768,813.129,814.017,815.843
synth/p32/u1/pan-changing,sample,32768,819.803,820.292,827.021
synth/p32/u7/render,sample,32768,906.533,906.761,907.285
synth/p32/u7/width,sample,32768,911.077,911.582,913.433
synth/p32/u7/width-changing,sample,32768,947.402,948.492,948.749
synth/p32/u7/pan-changing,sample,32768,950.418,950.691,956.945
```

## shared-0

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,28.062,28.081,28.202
synth/p1/u1/width,sample,1048576,33.073,33.254,33.323
synth/p1/u1/width-changing,sample,524288,47.393,47.569,47.831
synth/p1/u1/pan-changing,sample,524288,60.872,60.973,61.088
synth/p1/u7/render,sample,1048576,30.697,30.707,30.769
synth/p1/u7/width,sample,1048576,35.883,35.972,36.218
synth/p1/u7/width-changing,sample,262144,98.514,98.662,98.895
synth/p1/u7/pan-changing,sample,262144,98.291,98.345,98.386
synth/p8/u1/render,sample,131072,212.062,212.174,212.365
synth/p8/u1/width,sample,131072,217.669,218.021,218.445
synth/p8/u1/width-changing,sample,131072,231.256,231.588,231.761
synth/p8/u1/pan-changing,sample,131072,244.799,245.008,245.403
synth/p8/u7/render,sample,131072,239.576,239.799,240.607
synth/p8/u7/width,sample,131072,245.004,245.492,245.838
synth/p8/u7/width-changing,sample,65536,307.628,308.303,308.678
synth/p8/u7/pan-changing,sample,65536,308.970,309.394,309.800
synth/p32/u1/render,sample,32768,836.267,836.977,839.424
synth/p32/u1/width,sample,32768,842.978,843.542,845.213
synth/p32/u1/width-changing,sample,32768,852.371,853.433,853.917
synth/p32/u1/pan-changing,sample,32768,867.556,868.396,870.714
synth/p32/u7/render,sample,32768,951.078,953.876,957.674
synth/p32/u7/width,sample,32768,952.955,957.154,960.406
synth/p32/u7/width-changing,sample,32768,1017.187,1020.093,1022.431
synth/p32/u7/pan-changing,sample,32768,1020.884,1025.276,1028.422
```

## shared-1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.953,28.058,28.120
synth/p1/u1/width,sample,1048576,33.037,33.314,33.551
synth/p1/u1/width-changing,sample,524288,47.179,47.474,47.661
synth/p1/u1/pan-changing,sample,524288,60.789,60.926,61.200
synth/p1/u7/render,sample,1048576,30.765,30.809,30.869
synth/p1/u7/width,sample,1048576,36.014,36.151,36.432
synth/p1/u7/width-changing,sample,262144,98.558,98.690,98.902
synth/p1/u7/pan-changing,sample,262144,98.246,98.299,98.322
synth/p8/u1/render,sample,131072,212.427,212.508,213.949
synth/p8/u1/width,sample,131072,217.875,218.200,219.650
synth/p8/u1/width-changing,sample,131072,230.696,231.300,231.663
synth/p8/u1/pan-changing,sample,131072,244.826,245.321,246.606
synth/p8/u7/render,sample,131072,240.636,240.917,241.009
synth/p8/u7/width,sample,131072,246.268,246.746,247.312
synth/p8/u7/width-changing,sample,65536,310.529,312.235,313.646
synth/p8/u7/pan-changing,sample,65536,310.196,310.913,311.479
synth/p32/u1/render,sample,32768,836.643,840.126,844.046
synth/p32/u1/width,sample,32768,845.334,847.767,850.562
synth/p32/u1/width-changing,sample,32768,854.622,855.711,856.996
synth/p32/u1/pan-changing,sample,32768,870.015,870.313,872.820
synth/p32/u7/render,sample,32768,954.496,958.593,969.521
synth/p32/u7/width,sample,32768,960.825,963.223,972.260
synth/p32/u7/width-changing,sample,32768,1027.972,1028.859,1030.098
synth/p32/u7/pan-changing,sample,32768,1025.424,1028.543,1036.722
```

## shared-2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.893,28.062,28.257
synth/p1/u1/width,sample,1048576,33.148,33.328,33.449
synth/p1/u1/width-changing,sample,524288,47.229,47.334,47.522
synth/p1/u1/pan-changing,sample,524288,61.660,61.685,61.792
synth/p1/u7/render,sample,1048576,30.780,30.803,30.842
synth/p1/u7/width,sample,1048576,36.013,36.117,36.137
synth/p1/u7/width-changing,sample,262144,98.787,98.878,98.942
synth/p1/u7/pan-changing,sample,262144,98.439,98.469,98.568
synth/p8/u1/render,sample,131072,212.378,212.583,214.090
synth/p8/u1/width,sample,131072,217.973,218.228,218.848
synth/p8/u1/width-changing,sample,131072,230.933,231.717,232.352
synth/p8/u1/pan-changing,sample,131072,245.144,245.374,246.662
synth/p8/u7/render,sample,131072,240.502,240.630,240.795
synth/p8/u7/width,sample,131072,245.708,246.396,248.077
synth/p8/u7/width-changing,sample,65536,309.313,309.907,313.685
synth/p8/u7/pan-changing,sample,65536,310.576,310.737,310.926
synth/p32/u1/render,sample,32768,838.426,840.725,842.003
synth/p32/u1/width,sample,32768,845.137,849.116,853.763
synth/p32/u1/width-changing,sample,32768,854.542,855.733,857.308
synth/p32/u1/pan-changing,sample,32768,869.225,869.695,874.747
synth/p32/u7/render,sample,32768,954.302,956.609,961.877
synth/p32/u7/width,sample,32768,961.479,964.503,970.090
synth/p32/u7/width-changing,sample,32768,1019.753,1022.459,1024.557
synth/p32/u7/pan-changing,sample,32768,1020.451,1021.831,1023.300
```

## shared-lut-0

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.920,28.043,28.148
synth/p1/u1/width,sample,1048576,33.107,33.295,33.456
synth/p1/u1/width-changing,sample,524288,47.629,47.743,47.970
synth/p1/u1/pan-changing,sample,524288,55.451,55.507,55.563
synth/p1/u7/render,sample,1048576,30.713,30.760,30.786
synth/p1/u7/width,sample,1048576,35.999,36.167,36.200
synth/p1/u7/width-changing,sample,524288,74.982,75.000,75.035
synth/p1/u7/pan-changing,sample,524288,75.438,75.453,75.481
synth/p8/u1/render,sample,131072,212.224,212.323,212.445
synth/p8/u1/width,sample,131072,218.040,218.528,218.616
synth/p8/u1/width-changing,sample,131072,230.927,231.532,232.252
synth/p8/u1/pan-changing,sample,131072,238.717,239.221,239.391
synth/p8/u7/render,sample,131072,239.562,239.731,239.862
synth/p8/u7/width,sample,131072,245.900,246.055,246.440
synth/p8/u7/width-changing,sample,131072,283.444,283.590,284.144
synth/p8/u7/pan-changing,sample,131072,284.209,284.457,284.592
synth/p32/u1/render,sample,32768,837.230,837.359,838.228
synth/p32/u1/width,sample,32768,843.597,844.135,849.993
synth/p32/u1/width-changing,sample,32768,853.978,854.736,856.800
synth/p32/u1/pan-changing,sample,32768,861.090,862.781,864.800
synth/p32/u7/render,sample,32768,946.090,948.735,952.818
synth/p32/u7/width,sample,32768,954.237,954.822,960.728
synth/p32/u7/width-changing,sample,32768,989.485,990.389,992.090
synth/p32/u7/pan-changing,sample,32768,994.363,995.621,997.755
```

## shared-lut-1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.936,27.996,28.152
synth/p1/u1/width,sample,1048576,33.170,33.227,33.337
synth/p1/u1/width-changing,sample,524288,47.660,47.793,47.945
synth/p1/u1/pan-changing,sample,524288,55.353,55.380,55.417
synth/p1/u7/render,sample,1048576,30.772,30.834,30.960
synth/p1/u7/width,sample,1048576,36.049,36.166,36.374
synth/p1/u7/width-changing,sample,524288,74.987,75.026,75.053
synth/p1/u7/pan-changing,sample,524288,75.366,75.400,75.428
synth/p8/u1/render,sample,131072,212.328,212.498,212.759
synth/p8/u1/width,sample,131072,218.078,218.301,218.641
synth/p8/u1/width-changing,sample,131072,231.375,231.679,232.415
synth/p8/u1/pan-changing,sample,131072,239.064,239.412,240.615
synth/p8/u7/render,sample,131072,240.566,240.693,240.912
synth/p8/u7/width,sample,131072,246.151,246.636,250.007
synth/p8/u7/width-changing,sample,131072,284.316,284.400,284.468
synth/p8/u7/pan-changing,sample,131072,285.393,285.656,285.701
synth/p32/u1/render,sample,32768,838.053,838.708,840.409
synth/p32/u1/width,sample,32768,843.653,845.673,847.177
synth/p32/u1/width-changing,sample,32768,854.695,855.575,857.463
synth/p32/u1/pan-changing,sample,32768,865.633,866.518,867.779
synth/p32/u7/render,sample,32768,954.763,957.666,961.462
synth/p32/u7/width,sample,32768,963.555,964.545,971.950
synth/p32/u7/width-changing,sample,32768,1003.544,1009.008,1016.063
synth/p32/u7/pan-changing,sample,32768,1009.240,1019.101,1021.097
```

## shared-lut-2

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.934,27.984,28.165
synth/p1/u1/width,sample,1048576,33.087,33.206,33.317
synth/p1/u1/width-changing,sample,524288,47.722,47.892,48.324
synth/p1/u1/pan-changing,sample,524288,55.259,55.314,55.358
synth/p1/u7/render,sample,1048576,30.694,30.753,30.782
synth/p1/u7/width,sample,1048576,35.984,36.082,36.161
synth/p1/u7/width-changing,sample,524288,75.171,75.185,75.452
synth/p1/u7/pan-changing,sample,524288,75.481,75.502,75.522
synth/p8/u1/render,sample,131072,212.363,212.445,212.482
synth/p8/u1/width,sample,131072,217.865,218.576,219.445
synth/p8/u1/width-changing,sample,131072,231.499,232.190,233.534
synth/p8/u1/pan-changing,sample,131072,239.079,239.371,239.800
synth/p8/u7/render,sample,131072,239.488,239.682,239.838
synth/p8/u7/width,sample,131072,244.873,245.912,246.036
synth/p8/u7/width-changing,sample,131072,283.144,283.288,283.733
synth/p8/u7/pan-changing,sample,131072,284.463,284.585,284.715
synth/p32/u1/render,sample,32768,835.596,836.534,838.021
synth/p32/u1/width,sample,32768,841.978,842.309,843.043
synth/p32/u1/width-changing,sample,32768,853.826,856.249,861.329
synth/p32/u1/pan-changing,sample,32768,863.310,864.417,869.799
synth/p32/u7/render,sample,32768,948.444,950.150,953.572
synth/p32/u7/width,sample,32768,954.161,956.829,959.028
synth/p32/u7/width-changing,sample,32768,995.887,1000.368,1004.127
synth/p32/u7/pan-changing,sample,32768,1011.019,1013.295,1016.133
```

## 波形と係数の誤差

```json
{
  "shared-lut vs shared": {
    "samples": 2064384,
    "bit_differences": 1478222,
    "max_absolute_error": 1.1909441759883066e-05,
    "relative_rms": 2.4249035907485296e-07,
    "worst_case_relative_rms": 5.397094816393574e-07
  },
  "combined-lut vs combined": {
    "samples": 2064384,
    "bit_differences": 1478332,
    "max_absolute_error": 1.1909441759883066e-05,
    "relative_rms": 2.424903591104101e-07,
    "worst_case_relative_rms": 5.397094817097771e-07
  },
  "combined-lut vs shared": {
    "samples": 2064384,
    "bit_differences": 1486771,
    "max_absolute_error": 1.190944172435593e-05,
    "relative_rms": 2.424903590927301e-07,
    "worst_case_relative_rms": 5.397094817427637e-07
  },
  "gains": {
    "max_absolute_gain_error": 4.1597257882663996e-07,
    "max_absolute_power_sum_error": 1.176548298564839e-06,
    "max_relative_power_sum_error": 5.882741492824195e-07
  }
}
```

## PR実装の再測定

bf363659eceab1ea683fbdff3fe30386e6a03de5

### before 0

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,28.467,28.479,28.498
synth/p1/u1/unchanged,sample,1048576,33.922,34.038,34.114
synth/p1/u1/automation,sample,524288,59.540,59.696,59.846
synth/p1/u1/idle,sample,2097152,17.998,18.005,18.207
synth/p1/u1/released,sample,2097152,17.990,18.001,18.056
synth/p1/u1/sine,sample,524288,41.229,41.413,41.450
synth/p1/u1/detune,sample,262144,113.542,113.658,113.822
synth/p1/u1/width,sample,1048576,33.977,34.069,34.179
synth/p1/u1/width-changing,sample,524288,49.393,49.809,50.043
synth/p1/u1/pan-changing,sample,524288,59.615,59.718,59.790
synth/p1/u7/render,sample,1048576,32.063,32.142,32.179
synth/p1/u7/unchanged,sample,1048576,36.999,37.041,37.104
synth/p1/u7/automation,sample,524288,64.210,64.306,64.393
synth/p1/u7/idle,sample,2097152,17.988,17.998,18.005
synth/p1/u7/released,sample,2097152,17.989,17.996,18.008
synth/p1/u7/sine,sample,524288,56.066,56.106,56.110
synth/p1/u7/detune,sample,262144,139.127,139.190,139.277
synth/p1/u7/width,sample,1048576,37.053,37.090,37.111
synth/p1/u7/width-changing,sample,262144,106.494,106.641,106.691
synth/p1/u7/pan-changing,sample,262144,103.985,104.065,104.129
synth/p8/u1/render,sample,131072,221.292,221.540,222.730
synth/p8/u1/unchanged,sample,131072,226.601,229.418,230.093
synth/p8/u1/automation,sample,131072,268.535,268.702,268.921
synth/p8/u1/idle,sample,262144,93.552,93.846,94.638
synth/p8/u1/released,sample,262144,93.959,94.404,95.027
synth/p8/u1/sine,sample,131072,286.815,287.704,288.233
synth/p8/u1/detune,sample,65536,373.301,373.414,373.545
synth/p8/u1/width,sample,131072,226.707,227.953,229.748
synth/p8/u1/width-changing,sample,131072,247.693,248.449,248.686
synth/p8/u1/pan-changing,sample,65536,337.842,338.052,338.133
synth/p8/u7/render,sample,131072,245.792,246.016,246.345
synth/p8/u7/unchanged,sample,131072,253.257,253.532,254.263
synth/p8/u7/automation,sample,131072,293.015,293.218,293.372
synth/p8/u7/idle,sample,262144,93.329,94.081,94.605
synth/p8/u7/released,sample,262144,93.813,94.012,94.834
synth/p8/u7/sine,sample,65536,404.067,405.356,405.571
synth/p8/u7/detune,sample,65536,585.799,586.198,586.324
synth/p8/u7/width,sample,131072,253.276,253.972,255.585
synth/p8/u7/width-changing,sample,32768,694.635,694.934,695.246
synth/p8/u7/pan-changing,sample,32768,686.453,686.554,686.966
synth/p32/u1/render,sample,32768,899.501,904.569,909.445
synth/p32/u1/unchanged,sample,32768,897.158,913.554,919.998
synth/p32/u1/automation,sample,32768,995.368,1002.833,1009.997
synth/p32/u1/idle,sample,65536,364.368,365.840,369.350
synth/p32/u1/released,sample,65536,360.907,364.829,365.551
synth/p32/u1/sine,sample,32768,1161.227,1161.947,1162.644
synth/p32/u1/detune,sample,16384,1294.357,1296.113,1296.474
synth/p32/u1/width,sample,32768,901.146,906.809,916.226
synth/p32/u1/width-changing,sample,32768,932.318,940.001,945.432
synth/p32/u1/pan-changing,sample,16384,1290.016,1294.499,1295.462
synth/p32/u7/render,sample,32768,1007.311,1009.966,1015.972
synth/p32/u7/unchanged,sample,32768,1015.753,1033.168,1044.475
synth/p32/u7/automation,sample,32768,1092.825,1101.081,1109.910
synth/p32/u7/idle,sample,65536,364.302,366.205,368.024
synth/p32/u7/released,sample,65536,363.717,365.642,368.921
synth/p32/u7/sine,sample,16384,1607.888,1609.434,1609.681
synth/p32/u7/detune,sample,16384,2142.693,2144.505,2144.743
synth/p32/u7/width,sample,32768,1020.978,1041.200,1048.940
synth/p32/u7/width-changing,sample,8192,2720.384,2723.826,2725.159
synth/p32/u7/pan-changing,sample,8192,2681.917,2682.740,2684.693
```

### before 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,28.497,28.517,28.529
synth/p1/u1/unchanged,sample,1048576,34.192,34.241,34.287
synth/p1/u1/automation,sample,524288,59.226,59.329,59.480
synth/p1/u1/idle,sample,2097152,17.997,18.004,18.191
synth/p1/u1/released,sample,2097152,17.996,18.002,18.012
synth/p1/u1/sine,sample,524288,41.612,41.653,41.764
synth/p1/u1/detune,sample,262144,113.847,113.992,114.501
synth/p1/u1/width,sample,1048576,34.107,34.275,34.349
synth/p1/u1/width-changing,sample,524288,49.529,49.817,49.982
synth/p1/u1/pan-changing,sample,524288,59.709,59.776,60.009
synth/p1/u7/render,sample,1048576,32.049,32.140,32.345
synth/p1/u7/unchanged,sample,1048576,37.119,37.179,37.303
synth/p1/u7/automation,sample,524288,64.313,64.378,64.640
synth/p1/u7/idle,sample,2097152,17.998,18.000,18.066
synth/p1/u7/released,sample,2097152,17.997,18.007,18.061
synth/p1/u7/sine,sample,524288,56.372,56.398,56.415
synth/p1/u7/detune,sample,262144,139.423,139.533,139.728
synth/p1/u7/width,sample,1048576,37.119,37.191,37.203
synth/p1/u7/width-changing,sample,262144,106.273,106.426,106.619
synth/p1/u7/pan-changing,sample,262144,104.010,104.073,104.199
synth/p8/u1/render,sample,131072,221.314,222.232,222.677
synth/p8/u1/unchanged,sample,131072,226.727,226.847,228.428
synth/p8/u1/automation,sample,131072,268.314,268.473,268.838
synth/p8/u1/idle,sample,262144,93.357,93.798,94.796
synth/p8/u1/released,sample,262144,93.517,94.725,95.018
synth/p8/u1/sine,sample,131072,287.124,287.668,288.555
synth/p8/u1/detune,sample,65536,373.424,373.523,373.774
synth/p8/u1/width,sample,131072,226.953,229.384,230.100
synth/p8/u1/width-changing,sample,131072,247.565,247.899,248.250
synth/p8/u1/pan-changing,sample,65536,337.863,338.033,338.354
synth/p8/u7/render,sample,131072,245.855,246.041,246.163
synth/p8/u7/unchanged,sample,131072,253.085,253.714,254.348
synth/p8/u7/automation,sample,131072,293.078,293.319,293.577
synth/p8/u7/idle,sample,262144,93.845,94.173,95.303
synth/p8/u7/released,sample,262144,93.261,94.222,94.923
synth/p8/u7/sine,sample,65536,404.269,405.324,405.643
synth/p8/u7/detune,sample,65536,586.304,586.533,586.639
synth/p8/u7/width,sample,131072,253.173,253.754,255.599
synth/p8/u7/width-changing,sample,32768,694.304,694.552,698.511
synth/p8/u7/pan-changing,sample,32768,686.553,686.797,689.042
synth/p32/u1/render,sample,32768,892.440,894.755,905.900
synth/p32/u1/unchanged,sample,32768,894.749,904.384,912.630
synth/p32/u1/automation,sample,32768,981.623,984.477,987.297
synth/p32/u1/idle,sample,65536,363.084,366.335,371.332
synth/p32/u1/released,sample,65536,363.890,364.480,368.731
synth/p32/u1/sine,sample,32768,1150.571,1152.479,1156.703
synth/p32/u1/detune,sample,16384,1286.198,1287.565,1289.917
synth/p32/u1/width,sample,32768,895.402,899.165,900.909
synth/p32/u1/width-changing,sample,32768,935.590,937.790,941.708
synth/p32/u1/pan-changing,sample,16384,1286.696,1289.975,1290.989
synth/p32/u7/render,sample,32768,1006.156,1016.787,1026.035
synth/p32/u7/unchanged,sample,32768,999.941,1019.729,1030.212
synth/p32/u7/automation,sample,32768,1088.490,1093.175,1096.780
synth/p32/u7/idle,sample,65536,362.457,363.284,367.757
synth/p32/u7/released,sample,65536,361.267,364.597,368.110
synth/p32/u7/sine,sample,16384,1604.239,1605.174,1605.696
synth/p32/u7/detune,sample,16384,2136.627,2139.539,2141.685
synth/p32/u7/width,sample,32768,1008.864,1024.431,1030.325
synth/p32/u7/width-changing,sample,8192,2718.496,2719.568,2720.533
synth/p32/u7/pan-changing,sample,8192,2676.284,2678.429,2679.389
```

### after 0

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.747,27.875,28.041
synth/p1/u1/unchanged,sample,1048576,32.769,32.820,32.961
synth/p1/u1/automation,sample,524288,68.872,69.515,69.964
synth/p1/u1/idle,sample,2097152,18.104,18.115,18.121
synth/p1/u1/released,sample,2097152,18.100,18.110,18.232
synth/p1/u1/sine,sample,524288,40.563,40.623,40.660
synth/p1/u1/detune,sample,262144,118.301,118.733,118.815
synth/p1/u1/width,sample,1048576,32.747,32.824,32.857
synth/p1/u1/width-changing,sample,524288,58.137,58.194,58.314
synth/p1/u1/pan-changing,sample,524288,62.418,62.755,62.964
synth/p1/u7/render,sample,1048576,30.747,30.753,30.815
synth/p1/u7/unchanged,sample,1048576,35.837,35.875,36.058
synth/p1/u7/automation,sample,524288,73.030,73.329,73.830
synth/p1/u7/idle,sample,2097152,18.097,18.110,18.127
synth/p1/u7/released,sample,2097152,18.096,18.110,18.124
synth/p1/u7/sine,sample,524288,55.258,55.275,55.336
synth/p1/u7/detune,sample,262144,144.330,144.366,144.465
synth/p1/u7/width,sample,1048576,35.772,35.800,35.839
synth/p1/u7/width-changing,sample,262144,78.112,78.309,79.009
synth/p1/u7/pan-changing,sample,262144,79.499,79.642,80.058
synth/p8/u1/render,sample,131072,212.543,212.656,212.790
synth/p8/u1/unchanged,sample,131072,218.403,218.655,218.938
synth/p8/u1/automation,sample,131072,266.046,267.448,268.778
synth/p8/u1/idle,sample,262144,92.850,93.749,94.217
synth/p8/u1/released,sample,262144,93.283,93.933,94.265
synth/p8/u1/sine,sample,131072,279.411,281.119,281.657
synth/p8/u1/detune,sample,65536,369.776,369.876,369.901
synth/p8/u1/width,sample,131072,218.165,218.415,219.132
synth/p8/u1/width-changing,sample,131072,238.536,240.535,243.154
synth/p8/u1/pan-changing,sample,131072,243.335,244.837,247.457
synth/p8/u7/render,sample,131072,240.806,241.130,241.317
synth/p8/u7/unchanged,sample,131072,246.745,247.344,248.506
synth/p8/u7/automation,sample,131072,297.985,298.293,299.169
synth/p8/u7/idle,sample,262144,92.914,93.485,94.357
synth/p8/u7/released,sample,262144,93.470,93.799,94.353
synth/p8/u7/sine,sample,65536,397.021,398.251,400.451
synth/p8/u7/detune,sample,65536,583.046,583.563,585.069
synth/p8/u7/width,sample,131072,246.943,247.237,247.846
synth/p8/u7/width-changing,sample,131072,288.146,288.231,288.482
synth/p8/u7/pan-changing,sample,131072,289.594,289.767,290.085
synth/p32/u1/render,sample,32768,839.083,840.157,844.713
synth/p32/u1/unchanged,sample,32768,844.671,846.863,847.550
synth/p32/u1/automation,sample,32768,946.710,948.172,949.774
synth/p32/u1/idle,sample,65536,363.264,365.411,367.943
synth/p32/u1/released,sample,65536,360.555,363.427,366.907
synth/p32/u1/sine,sample,32768,1118.606,1120.561,1123.625
synth/p32/u1/detune,sample,16384,1252.037,1252.273,1259.747
synth/p32/u1/width,sample,32768,843.570,845.753,852.579
synth/p32/u1/width-changing,sample,32768,865.181,866.380,874.240
synth/p32/u1/pan-changing,sample,32768,870.263,871.463,871.920
synth/p32/u7/render,sample,32768,957.991,959.854,961.828
synth/p32/u7/unchanged,sample,32768,962.960,964.200,966.391
synth/p32/u7/automation,sample,32768,1066.945,1068.712,1070.228
synth/p32/u7/idle,sample,65536,360.906,362.447,364.750
synth/p32/u7/released,sample,65536,361.592,364.593,365.324
synth/p32/u7/sine,sample,16384,1569.029,1569.847,1570.647
synth/p32/u7/detune,sample,16384,2102.663,2103.954,2105.944
synth/p32/u7/width,sample,32768,963.095,963.584,966.787
synth/p32/u7/width-changing,sample,32768,1004.484,1007.081,1008.595
synth/p32/u7/pan-changing,sample,32768,1007.913,1008.448,1011.633
```

### after 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.707,27.924,27.996
synth/p1/u1/unchanged,sample,1048576,32.833,32.878,32.995
synth/p1/u1/automation,sample,524288,59.762,59.811,60.317
synth/p1/u1/idle,sample,2097152,18.066,18.080,18.233
synth/p1/u1/released,sample,2097152,18.052,18.068,18.084
synth/p1/u1/sine,sample,524288,40.584,40.623,40.694
synth/p1/u1/detune,sample,262144,114.354,114.410,114.755
synth/p1/u1/width,sample,1048576,32.891,33.023,33.071
synth/p1/u1/width-changing,sample,524288,48.793,48.821,49.036
synth/p1/u1/pan-changing,sample,524288,56.234,56.329,56.399
synth/p1/u7/render,sample,1048576,30.646,30.664,30.692
synth/p1/u7/unchanged,sample,1048576,35.776,35.817,35.852
synth/p1/u7/automation,sample,524288,64.394,64.570,64.606
synth/p1/u7/idle,sample,2097152,18.054,18.062,18.112
synth/p1/u7/released,sample,2097152,18.059,18.075,18.209
synth/p1/u7/sine,sample,524288,55.306,55.317,55.577
synth/p1/u7/detune,sample,262144,140.667,140.834,140.908
synth/p1/u7/width,sample,1048576,35.760,35.818,35.871
synth/p1/u7/width-changing,sample,262144,77.315,77.481,77.574
synth/p1/u7/pan-changing,sample,262144,78.666,78.718,78.855
synth/p8/u1/render,sample,131072,212.474,212.578,213.989
synth/p8/u1/unchanged,sample,131072,217.999,218.510,218.756
synth/p8/u1/automation,sample,131072,259.726,259.845,260.050
synth/p8/u1/idle,sample,262144,92.949,93.921,95.000
synth/p8/u1/released,sample,262144,93.381,93.567,93.888
synth/p8/u1/sine,sample,131072,279.276,280.966,281.845
synth/p8/u1/detune,sample,65536,367.946,368.056,368.291
synth/p8/u1/width,sample,131072,218.328,218.601,220.359
synth/p8/u1/width-changing,sample,131072,233.254,233.648,234.344
synth/p8/u1/pan-changing,sample,131072,241.307,241.372,241.693
synth/p8/u7/render,sample,131072,239.902,239.983,241.417
synth/p8/u7/unchanged,sample,131072,245.674,246.054,246.754
synth/p8/u7/automation,sample,131072,288.550,288.978,289.339
synth/p8/u7/idle,sample,262144,93.063,93.886,94.199
synth/p8/u7/released,sample,262144,92.821,93.762,94.988
synth/p8/u7/sine,sample,65536,397.055,398.871,399.815
synth/p8/u7/detune,sample,65536,581.457,581.823,582.430
synth/p8/u7/width,sample,131072,245.777,246.088,246.299
synth/p8/u7/width-changing,sample,131072,286.524,286.791,286.809
synth/p8/u7/pan-changing,sample,131072,287.886,287.997,288.213
synth/p32/u1/render,sample,32768,838.283,839.472,840.937
synth/p32/u1/unchanged,sample,32768,847.617,851.239,854.623
synth/p32/u1/automation,sample,32768,938.996,941.264,945.391
synth/p32/u1/idle,sample,65536,359.904,363.652,369.099
synth/p32/u1/released,sample,65536,361.329,363.621,369.609
synth/p32/u1/sine,sample,32768,1103.985,1105.335,1105.936
synth/p32/u1/detune,sample,16384,1242.771,1243.243,1252.498
synth/p32/u1/width,sample,32768,844.157,846.482,848.268
synth/p32/u1/width-changing,sample,32768,856.912,858.314,860.832
synth/p32/u1/pan-changing,sample,32768,865.304,867.681,871.576
synth/p32/u7/render,sample,32768,952.873,955.832,957.922
synth/p32/u7/unchanged,sample,32768,963.847,965.674,966.561
synth/p32/u7/automation,sample,32768,1053.996,1056.911,1063.495
synth/p32/u7/idle,sample,65536,362.265,363.992,365.629
synth/p32/u7/released,sample,65536,361.402,364.757,366.651
synth/p32/u7/sine,sample,16384,1564.943,1565.661,1567.126
synth/p32/u7/detune,sample,16384,2097.758,2101.010,2103.017
synth/p32/u7/width,sample,32768,960.890,961.870,969.700
synth/p32/u7/width-changing,sample,32768,998.404,1000.964,1001.850
synth/p32/u7/pan-changing,sample,32768,1004.300,1005.833,1007.125
```
