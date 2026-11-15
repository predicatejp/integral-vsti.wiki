# 乱数生成器統一の測定生データ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

## after-0-oscillator.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Noise/u1/d0,sample,2097152,11.888,11.899,11.910
oscillator/Noise/u4/d30,sample,2097152,15.518,15.538,15.546
oscillator/Noise/u7/d30,sample,2097152,18.771,18.780,18.812
oscillator/Noise/u7/d0,sample,2097152,11.889,11.903,11.916
```

## after-0-random-phase.csv

```csv
random-phase/note-on,sample,524288,42.767,42.823,42.855
case,unit,iterations,min_ns,median_ns,max_ns
```

## after-0-synth.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.781,27.806,27.827
synth/p1/u1/unchanged,sample,1048576,33.849,33.861,34.026
synth/p1/u1/automation,sample,524288,57.989,58.063,58.170
synth/p1/u1/idle,sample,2097152,17.176,17.185,17.215
synth/p1/u1/released,sample,2097152,17.174,17.192,17.218
synth/p1/u1/sine,sample,524288,39.495,39.535,39.563
synth/p1/u1/noise,sample,1048576,34.396,34.418,34.435
synth/p1/u1/detune,sample,262144,112.650,112.707,112.816
synth/p1/u1/width,sample,1048576,33.851,33.875,33.903
synth/p1/u1/width-changing,sample,524288,46.573,46.623,46.684
synth/p1/u1/pan-changing,sample,524288,55.541,55.584,55.846
synth/p1/u7/render,sample,1048576,30.142,30.159,30.178
synth/p1/u7/unchanged,sample,1048576,35.051,35.079,35.195
synth/p1/u7/automation,sample,524288,63.375,63.556,63.639
synth/p1/u7/idle,sample,2097152,17.163,17.186,17.264
synth/p1/u7/released,sample,2097152,17.183,17.200,17.255
synth/p1/u7/sine,sample,524288,54.109,54.141,54.252
synth/p1/u7/noise,sample,524288,40.774,40.805,40.885
synth/p1/u7/detune,sample,262144,139.019,139.063,139.169
synth/p1/u7/width,sample,1048576,35.083,35.136,35.195
synth/p1/u7/width-changing,sample,524288,73.344,73.438,73.603
synth/p1/u7/pan-changing,sample,524288,74.407,74.436,74.456
synth/p8/u1/render,sample,131072,219.305,219.645,219.902
synth/p8/u1/unchanged,sample,131072,224.826,225.271,225.709
synth/p8/u1/automation,sample,131072,251.031,251.995,252.745
synth/p8/u1/idle,sample,262144,88.099,88.678,89.682
synth/p8/u1/released,sample,262144,87.829,88.978,89.533
synth/p8/u1/sine,sample,131072,271.274,271.399,271.952
synth/p8/u1/noise,sample,131072,226.979,227.448,227.655
synth/p8/u1/detune,sample,65536,359.160,359.342,359.434
synth/p8/u1/width,sample,131072,224.834,225.146,225.948
synth/p8/u1/width-changing,sample,131072,236.436,236.864,237.288
synth/p8/u1/pan-changing,sample,131072,244.478,245.038,245.855
synth/p8/u7/render,sample,131072,234.000,234.245,235.266
synth/p8/u7/unchanged,sample,131072,239.731,239.848,240.089
synth/p8/u7/automation,sample,131072,282.065,282.156,282.280
synth/p8/u7/idle,sample,262144,88.234,88.814,89.363
synth/p8/u7/released,sample,262144,87.885,88.669,89.370
synth/p8/u7/sine,sample,65536,389.162,389.194,389.478
synth/p8/u7/noise,sample,131072,280.477,280.980,282.124
synth/p8/u7/detune,sample,65536,573.134,573.340,573.642
synth/p8/u7/width,sample,131072,239.557,239.649,239.769
synth/p8/u7/width-changing,sample,131072,274.536,274.711,275.623
synth/p8/u7/pan-changing,sample,131072,276.098,276.345,277.717
synth/p32/u1/render,sample,32768,865.926,866.604,868.651
synth/p32/u1/unchanged,sample,32768,870.723,872.761,873.696
synth/p32/u1/automation,sample,32768,907.039,908.015,910.278
synth/p32/u1/idle,sample,65536,340.210,344.010,346.058
synth/p32/u1/released,sample,65536,337.974,342.967,345.129
synth/p32/u1/sine,sample,32768,1074.643,1076.661,1078.199
synth/p32/u1/noise,sample,32768,894.383,895.086,896.999
synth/p32/u1/detune,sample,32768,1215.446,1216.279,1217.374
synth/p32/u1/width,sample,32768,870.788,872.188,873.799
synth/p32/u1/width-changing,sample,32768,882.495,884.083,885.908
synth/p32/u1/pan-changing,sample,32768,891.535,893.055,893.299
synth/p32/u7/render,sample,32768,926.736,929.271,930.548
synth/p32/u7/unchanged,sample,32768,932.353,936.390,937.568
synth/p32/u7/automation,sample,32768,1035.852,1037.637,1044.277
synth/p32/u7/idle,sample,65536,341.261,343.762,344.287
synth/p32/u7/released,sample,65536,341.798,345.327,346.766
synth/p32/u7/sine,sample,16384,1536.071,1537.013,1537.408
synth/p32/u7/noise,sample,32768,1091.562,1092.600,1094.691
synth/p32/u7/detune,sample,16384,2076.151,2077.469,2079.768
synth/p32/u7/width,sample,32768,934.516,935.676,939.545
synth/p32/u7/width-changing,sample,32768,969.839,972.437,975.594
synth/p32/u7/pan-changing,sample,32768,974.483,978.721,981.126
```

## after-1-oscillator.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Noise/u1/d0,sample,2097152,11.883,11.905,11.918
oscillator/Noise/u4/d30,sample,2097152,15.542,15.557,15.560
oscillator/Noise/u7/d30,sample,2097152,18.749,18.776,18.831
oscillator/Noise/u7/d0,sample,2097152,11.885,11.895,11.910
```

## after-1-random-phase.csv

```csv
random-phase/note-on,sample,524288,42.880,42.899,43.198
case,unit,iterations,min_ns,median_ns,max_ns
```

## after-1-synth.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,27.788,27.792,27.827
synth/p1/u1/unchanged,sample,1048576,33.840,33.857,33.883
synth/p1/u1/automation,sample,524288,57.937,58.061,58.272
synth/p1/u1/idle,sample,2097152,17.166,17.173,17.268
synth/p1/u1/released,sample,2097152,17.169,17.182,17.194
synth/p1/u1/sine,sample,524288,39.459,39.511,39.558
synth/p1/u1/noise,sample,1048576,34.411,34.432,34.462
synth/p1/u1/detune,sample,262144,112.328,112.353,112.476
synth/p1/u1/width,sample,1048576,33.846,33.867,33.878
synth/p1/u1/width-changing,sample,524288,46.488,46.637,46.772
synth/p1/u1/pan-changing,sample,524288,55.479,55.563,55.678
synth/p1/u7/render,sample,1048576,30.123,30.162,30.262
synth/p1/u7/unchanged,sample,1048576,34.988,35.057,35.155
synth/p1/u7/automation,sample,524288,63.336,63.438,63.512
synth/p1/u7/idle,sample,2097152,17.162,17.167,17.200
synth/p1/u7/released,sample,2097152,17.150,17.191,17.258
synth/p1/u7/sine,sample,524288,54.107,54.139,54.176
synth/p1/u7/noise,sample,524288,40.770,40.832,40.889
synth/p1/u7/detune,sample,262144,138.691,138.752,138.786
synth/p1/u7/width,sample,1048576,34.994,35.103,35.204
synth/p1/u7/width-changing,sample,524288,73.373,73.432,73.741
synth/p1/u7/pan-changing,sample,524288,74.399,74.427,74.478
synth/p8/u1/render,sample,131072,219.249,219.630,219.899
synth/p8/u1/unchanged,sample,131072,224.765,225.265,225.779
synth/p8/u1/automation,sample,131072,250.747,251.400,252.581
synth/p8/u1/idle,sample,262144,88.702,89.271,91.174
synth/p8/u1/released,sample,262144,88.000,89.084,89.351
synth/p8/u1/sine,sample,131072,271.152,271.685,271.806
synth/p8/u1/noise,sample,131072,227.118,227.408,228.948
synth/p8/u1/detune,sample,65536,358.652,358.959,359.078
synth/p8/u1/width,sample,131072,224.878,225.370,225.863
synth/p8/u1/width-changing,sample,131072,236.642,237.002,238.199
synth/p8/u1/pan-changing,sample,131072,245.273,245.539,245.697
synth/p8/u7/render,sample,131072,234.116,234.168,234.363
synth/p8/u7/unchanged,sample,131072,239.798,240.070,240.579
synth/p8/u7/automation,sample,131072,282.084,282.144,282.299
synth/p8/u7/idle,sample,262144,88.355,88.813,89.565
synth/p8/u7/released,sample,262144,88.528,88.862,89.512
synth/p8/u7/sine,sample,65536,389.127,389.447,389.700
synth/p8/u7/noise,sample,131072,280.630,280.925,282.380
synth/p8/u7/detune,sample,65536,572.566,572.781,573.076
synth/p8/u7/width,sample,131072,239.561,239.849,240.305
synth/p8/u7/width-changing,sample,131072,274.596,274.703,274.825
synth/p8/u7/pan-changing,sample,131072,276.088,276.191,276.391
synth/p32/u1/render,sample,32768,865.768,867.713,874.444
synth/p32/u1/unchanged,sample,32768,873.927,876.297,877.326
synth/p32/u1/automation,sample,32768,916.271,924.489,929.304
synth/p32/u1/idle,sample,65536,340.943,343.815,346.261
synth/p32/u1/released,sample,65536,340.044,342.757,345.243
synth/p32/u1/sine,sample,32768,1078.944,1079.245,1079.776
synth/p32/u1/noise,sample,32768,895.977,896.885,899.399
synth/p32/u1/detune,sample,32768,1208.470,1209.269,1209.481
synth/p32/u1/width,sample,32768,873.888,875.164,879.365
synth/p32/u1/width-changing,sample,32768,885.647,887.599,890.117
synth/p32/u1/pan-changing,sample,32768,896.005,899.028,900.644
synth/p32/u7/render,sample,32768,928.105,931.285,933.879
synth/p32/u7/unchanged,sample,32768,937.657,940.754,948.921
synth/p32/u7/automation,sample,32768,1042.361,1044.165,1055.879
synth/p32/u7/idle,sample,65536,341.896,344.625,346.232
synth/p32/u7/released,sample,65536,341.922,344.119,348.663
synth/p32/u7/sine,sample,16384,1534.466,1535.266,1536.213
synth/p32/u7/noise,sample,32768,1092.068,1092.493,1093.520
synth/p32/u7/detune,sample,16384,2068.552,2069.864,2070.646
synth/p32/u7/width,sample,32768,936.329,939.172,947.970
synth/p32/u7/width-changing,sample,32768,979.981,983.886,990.121
synth/p32/u7/pan-changing,sample,32768,989.420,994.984,998.752
```

## before-0-oscillator.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Noise/u1/d0,sample,2097152,11.881,11.890,11.915
oscillator/Noise/u4/d30,sample,2097152,15.522,15.545,15.598
oscillator/Noise/u7/d30,sample,2097152,18.683,18.722,18.841
oscillator/Noise/u7/d0,sample,2097152,11.883,11.899,11.909
```

## before-0-random-phase.csv

```csv
random-phase/note-on,sample,524288,44.248,44.265,44.296
case,unit,iterations,min_ns,median_ns,max_ns
```

## before-0-synth.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,26.978,27.068,27.140
synth/p1/u1/unchanged,sample,1048576,32.994,33.079,33.209
synth/p1/u1/automation,sample,524288,58.102,58.159,58.197
synth/p1/u1/idle,sample,2097152,17.028,17.047,17.078
synth/p1/u1/released,sample,2097152,17.033,17.042,17.058
synth/p1/u1/sine,sample,524288,39.496,39.536,39.607
synth/p1/u1/noise,sample,1048576,34.173,34.241,34.287
synth/p1/u1/detune,sample,262144,110.316,110.487,110.674
synth/p1/u1/width,sample,1048576,32.965,33.035,33.085
synth/p1/u1/width-changing,sample,524288,45.494,45.588,45.723
synth/p1/u1/pan-changing,sample,524288,55.324,55.904,56.122
synth/p1/u7/render,sample,1048576,30.114,30.140,30.149
synth/p1/u7/unchanged,sample,1048576,34.990,35.220,35.312
synth/p1/u7/automation,sample,524288,63.273,63.301,63.520
synth/p1/u7/idle,sample,2097152,17.035,17.046,17.051
synth/p1/u7/released,sample,2097152,17.037,17.048,17.053
synth/p1/u7/sine,sample,524288,54.099,54.132,54.145
synth/p1/u7/noise,sample,524288,40.645,40.669,40.711
synth/p1/u7/detune,sample,262144,136.668,136.784,136.805
synth/p1/u7/width,sample,1048576,35.037,35.122,35.259
synth/p1/u7/width-changing,sample,524288,73.615,73.678,73.791
synth/p1/u7/pan-changing,sample,524288,73.667,73.688,73.774
synth/p8/u1/render,sample,131072,211.857,212.117,212.247
synth/p8/u1/unchanged,sample,131072,217.666,218.173,219.133
synth/p8/u1/automation,sample,131072,252.937,253.782,253.986
synth/p8/u1/idle,sample,262144,86.809,87.410,88.326
synth/p8/u1/released,sample,262144,86.668,87.873,88.515
synth/p8/u1/sine,sample,131072,270.950,271.439,271.899
synth/p8/u1/noise,sample,131072,226.262,226.373,226.471
synth/p8/u1/detune,sample,65536,355.737,355.980,356.176
synth/p8/u1/width,sample,131072,217.845,218.231,218.499
synth/p8/u1/width-changing,sample,131072,229.473,229.706,229.949
synth/p8/u1/pan-changing,sample,131072,237.905,238.544,238.680
synth/p8/u7/render,sample,131072,233.694,233.808,234.455
synth/p8/u7/unchanged,sample,131072,239.593,239.816,240.438
synth/p8/u7/automation,sample,131072,281.621,281.756,282.119
synth/p8/u7/idle,sample,262144,86.968,88.208,88.736
synth/p8/u7/released,sample,262144,86.620,87.578,88.519
synth/p8/u7/sine,sample,65536,390.365,390.575,390.870
synth/p8/u7/noise,sample,131072,279.349,279.603,279.786
synth/p8/u7/detune,sample,65536,568.495,568.961,569.138
synth/p8/u7/width,sample,131072,239.770,240.068,240.530
synth/p8/u7/width-changing,sample,131072,275.251,275.344,275.648
synth/p8/u7/pan-changing,sample,131072,275.968,276.040,276.083
synth/p32/u1/render,sample,32768,837.072,840.376,842.993
synth/p32/u1/unchanged,sample,32768,841.321,842.754,844.565
synth/p32/u1/automation,sample,32768,910.830,912.920,913.391
synth/p32/u1/idle,sample,65536,338.599,343.016,347.325
synth/p32/u1/released,sample,65536,336.080,343.250,348.191
synth/p32/u1/sine,sample,32768,1065.307,1066.621,1069.694
synth/p32/u1/noise,sample,32768,889.925,891.086,891.398
synth/p32/u1/detune,sample,32768,1201.107,1202.952,1208.402
synth/p32/u1/width,sample,32768,840.959,843.054,844.018
synth/p32/u1/width-changing,sample,32768,854.241,854.712,857.110
synth/p32/u1/pan-changing,sample,32768,862.036,862.967,864.659
synth/p32/u7/render,sample,32768,922.423,928.495,932.570
synth/p32/u7/unchanged,sample,32768,928.506,931.362,935.998
synth/p32/u7/automation,sample,32768,1030.783,1034.699,1036.397
synth/p32/u7/idle,sample,65536,336.898,339.179,342.369
synth/p32/u7/released,sample,65536,336.780,340.158,345.844
synth/p32/u7/sine,sample,16384,1533.220,1535.456,1536.952
synth/p32/u7/noise,sample,32768,1085.678,1086.548,1088.504
synth/p32/u7/detune,sample,16384,2056.176,2058.647,2083.957
synth/p32/u7/width,sample,32768,929.892,932.574,933.203
synth/p32/u7/width-changing,sample,32768,967.450,968.646,969.600
synth/p32/u7/pan-changing,sample,32768,971.597,973.120,974.821
```

## before-1-oscillator.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Noise/u1/d0,sample,2097152,11.878,11.889,11.900
oscillator/Noise/u4/d30,sample,2097152,15.535,15.555,15.572
oscillator/Noise/u7/d30,sample,2097152,18.686,18.729,18.755
oscillator/Noise/u7/d0,sample,2097152,11.875,11.895,11.899
```

## before-1-random-phase.csv

```csv
random-phase/note-on,sample,524288,44.222,44.237,44.329
case,unit,iterations,min_ns,median_ns,max_ns
```

## before-1-synth.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p1/u1/render,sample,1048576,26.972,26.990,27.056
synth/p1/u1/unchanged,sample,1048576,33.030,33.078,33.295
synth/p1/u1/automation,sample,524288,58.033,58.118,58.178
synth/p1/u1/idle,sample,2097152,17.064,17.074,17.147
synth/p1/u1/released,sample,2097152,17.070,17.075,17.086
synth/p1/u1/sine,sample,524288,39.488,39.594,39.702
synth/p1/u1/noise,sample,1048576,34.272,34.344,34.406
synth/p1/u1/detune,sample,262144,110.411,110.558,110.643
synth/p1/u1/width,sample,1048576,33.042,33.122,33.209
synth/p1/u1/width-changing,sample,524288,45.613,45.722,45.942
synth/p1/u1/pan-changing,sample,524288,55.358,55.592,56.202
synth/p1/u7/render,sample,1048576,30.126,30.149,30.165
synth/p1/u7/unchanged,sample,1048576,35.088,35.353,35.557
synth/p1/u7/automation,sample,524288,63.244,63.310,63.330
synth/p1/u7/idle,sample,2097152,17.060,17.075,17.144
synth/p1/u7/released,sample,2097152,17.070,17.074,17.097
synth/p1/u7/sine,sample,524288,54.142,54.161,54.184
synth/p1/u7/noise,sample,524288,40.703,40.733,40.766
synth/p1/u7/detune,sample,262144,136.512,136.627,136.686
synth/p1/u7/width,sample,1048576,35.161,35.219,35.275
synth/p1/u7/width-changing,sample,524288,73.742,73.818,73.882
synth/p1/u7/pan-changing,sample,524288,73.775,73.811,74.124
synth/p8/u1/render,sample,131072,211.790,212.121,212.625
synth/p8/u1/unchanged,sample,131072,218.084,218.320,218.676
synth/p8/u1/automation,sample,131072,251.953,252.949,253.659
synth/p8/u1/idle,sample,262144,86.297,87.757,88.181
synth/p8/u1/released,sample,262144,86.890,88.193,89.025
synth/p8/u1/sine,sample,131072,270.930,271.268,271.842
synth/p8/u1/noise,sample,131072,226.345,226.440,226.508
synth/p8/u1/detune,sample,65536,355.875,356.068,356.269
synth/p8/u1/width,sample,131072,217.806,218.223,218.349
synth/p8/u1/width-changing,sample,131072,229.614,229.995,230.479
synth/p8/u1/pan-changing,sample,131072,237.627,238.668,239.380
synth/p8/u7/render,sample,131072,233.948,234.005,234.280
synth/p8/u7/unchanged,sample,131072,240.016,240.164,241.531
synth/p8/u7/automation,sample,131072,281.688,281.818,283.147
synth/p8/u7/idle,sample,262144,87.624,88.822,89.702
synth/p8/u7/released,sample,262144,87.549,88.058,88.729
synth/p8/u7/sine,sample,65536,389.982,390.391,390.970
synth/p8/u7/noise,sample,131072,279.440,279.640,279.759
synth/p8/u7/detune,sample,65536,568.406,568.595,569.007
synth/p8/u7/width,sample,131072,239.738,240.031,240.645
synth/p8/u7/width-changing,sample,131072,275.319,275.527,275.591
synth/p8/u7/pan-changing,sample,131072,275.845,276.126,276.289
synth/p32/u1/render,sample,32768,834.875,835.904,841.711
synth/p32/u1/unchanged,sample,32768,840.943,842.942,846.471
synth/p32/u1/automation,sample,32768,911.010,911.645,915.704
synth/p32/u1/idle,sample,65536,337.327,340.793,345.473
synth/p32/u1/released,sample,65536,337.636,338.741,342.546
synth/p32/u1/sine,sample,32768,1063.258,1065.048,1066.499
synth/p32/u1/noise,sample,32768,889.599,890.355,890.595
synth/p32/u1/detune,sample,32768,1203.274,1204.107,1204.944
synth/p32/u1/width,sample,32768,841.009,841.989,847.893
synth/p32/u1/width-changing,sample,32768,852.111,853.137,854.512
synth/p32/u1/pan-changing,sample,32768,860.649,862.292,867.587
synth/p32/u7/render,sample,32768,919.916,922.605,924.377
synth/p32/u7/unchanged,sample,32768,926.954,927.684,929.665
synth/p32/u7/automation,sample,32768,1028.687,1028.971,1032.498
synth/p32/u7/idle,sample,65536,336.633,340.367,343.061
synth/p32/u7/released,sample,65536,336.657,341.419,344.950
synth/p32/u7/sine,sample,16384,1530.860,1532.115,1533.874
synth/p32/u7/noise,sample,32768,1086.130,1086.700,1087.225
synth/p32/u7/detune,sample,16384,2057.626,2059.131,2061.196
synth/p32/u7/width,sample,32768,926.618,927.593,929.994
synth/p32/u7/width-changing,sample,32768,963.731,964.508,965.633
synth/p32/u7/pan-changing,sample,32768,964.405,965.572,965.968
```
