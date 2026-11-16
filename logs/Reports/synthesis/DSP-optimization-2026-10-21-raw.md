# DSP改善: 生データ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

## baseline-filter-LowPass2-decayed-tail-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/decayed-tail,sample,131072,204.159,204.304,204.530
```

## baseline-filter-LowPass2-decayed-tail-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/decayed-tail,sample,131072,204.305,204.467,204.574
```

## baseline-filter-LowPass2-decayed-tail-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/decayed-tail,sample,131072,204.425,204.474,204.729
```

## baseline-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2760.706,2762.526,2763.069
synth/p32/u7/unchanged,sample,8192,2762.672,2764.799,2766.315
synth/p32/u7/automation,sample,8192,2837.158,2838.901,2840.510
synth/p32/u7/idle,sample,32768,760.271,760.597,760.862
synth/p32/u7/released,sample,4096,6949.259,6954.652,6957.482
synth/p32/u7/sine,sample,8192,4002.104,4005.435,4008.317
```

## baseline-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2760.396,2763.420,2766.535
synth/p32/u7/unchanged,sample,8192,2764.872,2772.260,2800.616
synth/p32/u7/automation,sample,8192,2889.776,2892.963,2896.032
synth/p32/u7/idle,sample,32768,760.368,762.484,774.855
synth/p32/u7/released,sample,4096,6948.439,7077.339,7093.787
synth/p32/u7/sine,sample,8192,4005.513,4007.063,4011.098
```

## baseline-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2762.481,2763.557,2765.392
synth/p32/u7/unchanged,sample,8192,2764.541,2765.669,2766.555
synth/p32/u7/automation,sample,8192,2836.539,2838.695,2839.518
synth/p32/u7/idle,sample,32768,760.494,760.719,760.890
synth/p32/u7/released,sample,4096,6959.640,6963.652,6967.344
synth/p32/u7/sine,sample,8192,4002.691,4004.536,4006.951
```

## stage1-filter-LowPass2-decayed-tail-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/decayed-tail,sample,2097152,15.263,15.270,15.299
```

## stage1-filter-LowPass2-decayed-tail-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/decayed-tail,sample,2097152,15.549,15.588,15.683
```

## stage1-filter-LowPass2-decayed-tail-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/decayed-tail,sample,2097152,15.254,15.276,15.283
```

## stage1-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2758.669,2762.428,2767.570
synth/p32/u7/unchanged,sample,8192,2763.991,2765.409,2777.543
synth/p32/u7/automation,sample,8192,2836.137,2838.343,2846.447
synth/p32/u7/idle,sample,32768,760.559,760.776,761.923
synth/p32/u7/released,sample,32768,874.950,875.645,876.764
synth/p32/u7/sine,sample,8192,4002.158,4004.711,4009.105
```

## stage1-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2761.523,2764.657,2765.718
synth/p32/u7/unchanged,sample,8192,2907.986,2953.282,4268.956
synth/p32/u7/automation,sample,8192,2901.077,2955.969,3021.761
synth/p32/u7/idle,sample,32768,777.321,795.143,817.215
synth/p32/u7/released,sample,32768,892.299,892.941,893.980
synth/p32/u7/sine,sample,8192,4086.372,4098.004,4203.486
```

## stage1-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2761.208,2761.582,2762.852
synth/p32/u7/unchanged,sample,8192,2763.553,2765.012,2775.852
synth/p32/u7/automation,sample,8192,2836.460,2838.955,2840.961
synth/p32/u7/idle,sample,32768,760.473,760.785,760.980
synth/p32/u7/released,sample,32768,874.878,875.292,875.766
synth/p32/u7/sine,sample,8192,4003.311,4006.162,4011.318
```

## stage1-vs-stage2-stage1-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
```

## stage1-vs-stage2-stage1-filter-LowPass2-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/modulated,sample,1048576,19.348,19.368,19.398
filter/LowPass2/zero-state,sample,2097152,15.254,15.274,15.286
filter/LowPass2/decayed-tail,sample,2097152,15.257,15.270,15.297
```

## stage1-vs-stage2-stage1-filter-LowPass2-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/modulated,sample,1048576,19.357,19.376,19.413
filter/LowPass2/zero-state,sample,2097152,15.253,15.271,15.292
filter/LowPass2/decayed-tail,sample,2097152,15.253,15.265,15.286
```

## stage1-vs-stage2-stage1-filter-LowPass2-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/modulated,sample,1048576,19.356,19.371,19.396
filter/LowPass2/zero-state,sample,2097152,15.258,15.277,15.295
filter/LowPass2/decayed-tail,sample,2097152,15.262,15.265,15.297
```

## stage1-vs-stage2-stage1-oscillator-idle-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/idle/u7,sample,2097152,15.779,15.809,15.888
```

## stage1-vs-stage2-stage1-oscillator-idle-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/idle/u7,sample,2097152,15.921,15.930,15.939
```

## stage1-vs-stage2-stage1-oscillator-idle-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/idle/u7,sample,2097152,15.929,15.947,15.956
```

## stage1-vs-stage2-stage1-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2760.495,2761.814,2768.455
synth/p32/u7/unchanged,sample,8192,2763.298,2764.841,2767.415
synth/p32/u7/automation,sample,8192,2837.928,2839.171,2840.995
synth/p32/u7/idle,sample,32768,760.626,760.859,761.095
synth/p32/u7/released,sample,32768,874.479,875.428,876.261
synth/p32/u7/sine,sample,8192,4001.729,4005.383,4007.773
```

## stage1-vs-stage2-stage1-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2759.644,2761.515,2763.339
synth/p32/u7/unchanged,sample,8192,2764.087,2764.876,2767.662
synth/p32/u7/automation,sample,8192,2838.327,2839.874,2840.651
synth/p32/u7/idle,sample,32768,760.071,760.474,760.798
synth/p32/u7/released,sample,32768,873.962,875.091,875.480
synth/p32/u7/sine,sample,8192,4002.087,4005.694,4008.223
```

## stage1-vs-stage2-stage1-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2760.535,2763.035,2764.212
synth/p32/u7/unchanged,sample,8192,2763.535,2766.127,2768.504
synth/p32/u7/automation,sample,8192,2837.490,2840.164,2850.023
synth/p32/u7/idle,sample,32768,760.502,760.712,761.056
synth/p32/u7/released,sample,32768,874.966,875.386,875.971
synth/p32/u7/sine,sample,8192,4004.538,4007.095,4011.655
```

## stage1-vs-stage2-stage2-filter-LowPass2-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/modulated,sample,1048576,19.917,19.926,20.065
filter/LowPass2/zero-state,sample,8388608,4.093,4.093,4.094
filter/LowPass2/decayed-tail,sample,8388608,4.093,4.094,4.099
```

## stage1-vs-stage2-stage2-filter-LowPass2-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/modulated,sample,1048576,19.917,19.928,19.937
filter/LowPass2/zero-state,sample,8388608,4.093,4.094,4.094
filter/LowPass2/decayed-tail,sample,8388608,4.093,4.094,4.105
```

## stage1-vs-stage2-stage2-filter-LowPass2-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2/modulated,sample,1048576,19.914,19.923,19.932
filter/LowPass2/zero-state,sample,8388608,4.093,4.094,4.098
filter/LowPass2/decayed-tail,sample,8388608,4.093,4.094,4.094
```

## stage1-vs-stage2-stage2-oscillator-idle-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/idle/u7,sample,4194304,7.402,7.403,7.420
```

## stage1-vs-stage2-stage2-oscillator-idle-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/idle/u7,sample,4194304,7.400,7.403,7.404
```

## stage1-vs-stage2-stage2-oscillator-idle-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/idle/u7,sample,4194304,7.224,7.227,7.229
```

## stage1-vs-stage2-stage2-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2744.127,2745.483,2746.629
synth/p32/u7/unchanged,sample,8192,2746.578,2750.011,2755.684
synth/p32/u7/automation,sample,8192,2820.400,2821.790,2823.818
synth/p32/u7/idle,sample,131072,274.412,274.419,274.452
synth/p32/u7/released,sample,131072,290.675,290.834,292.279
synth/p32/u7/sine,sample,8192,3974.045,3978.280,3982.173
```

## stage1-vs-stage2-stage2-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2756.402,2758.036,2759.056
synth/p32/u7/unchanged,sample,8192,2760.037,2761.768,2762.396
synth/p32/u7/automation,sample,8192,2832.574,2833.983,2835.872
synth/p32/u7/idle,sample,131072,281.939,281.965,282.050
synth/p32/u7/released,sample,131072,291.164,291.327,291.602
synth/p32/u7/sine,sample,8192,3988.285,3991.503,3996.132
```

## stage1-vs-stage2-stage2-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2746.873,2748.139,2752.187
synth/p32/u7/unchanged,sample,8192,2749.592,2750.903,2752.210
synth/p32/u7/automation,sample,8192,2822.408,2823.914,2827.230
synth/p32/u7/idle,sample,131072,279.781,279.840,281.086
synth/p32/u7/released,sample,131072,290.736,290.908,291.018
synth/p32/u7/sine,sample,8192,3981.858,3986.249,3988.925
```

## stage2-vs-stage3-stage2-oscillator-Sawtooth-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sawtooth/u7/d30,sample,524288,67.457,67.573,67.658
oscillator/Sawtooth/u7/d0,sample,1048576,21.169,21.208,21.236
```

## stage2-vs-stage3-stage2-oscillator-Sawtooth-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sawtooth/u7/d30,sample,524288,67.467,67.545,67.626
oscillator/Sawtooth/u7/d0,sample,1048576,21.198,21.211,21.268
```

## stage2-vs-stage3-stage2-oscillator-Sawtooth-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sawtooth/u7/d30,sample,524288,67.628,67.675,67.788
oscillator/Sawtooth/u7/d0,sample,1048576,21.193,21.213,21.241
```

## stage2-vs-stage3-stage2-oscillator-Sine-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,262144,101.083,101.158,101.237
oscillator/Sine/u7/d0,sample,1048576,24.474,24.487,24.674
```

## stage2-vs-stage3-stage2-oscillator-Sine-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,262144,100.943,100.973,101.031
oscillator/Sine/u7/d0,sample,1048576,24.299,24.311,24.329
```

## stage2-vs-stage3-stage2-oscillator-Sine-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,262144,101.040,101.067,101.140
oscillator/Sine/u7/d0,sample,1048576,24.292,24.331,24.349
```

## stage2-vs-stage3-stage2-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2743.339,2744.683,2746.694
synth/p32/u7/unchanged,sample,8192,2745.733,2748.198,2749.183
synth/p32/u7/automation,sample,8192,2821.828,2823.417,2826.438
synth/p32/u7/idle,sample,131072,274.445,274.480,276.503
synth/p32/u7/released,sample,131072,290.873,291.147,291.186
synth/p32/u7/sine,sample,8192,3976.698,3981.125,3984.060
```

## stage2-vs-stage3-stage2-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2744.089,2746.319,2747.277
synth/p32/u7/unchanged,sample,8192,2745.156,2748.447,2749.599
synth/p32/u7/automation,sample,8192,2821.498,2822.275,2823.300
synth/p32/u7/idle,sample,131072,274.472,274.512,274.560
synth/p32/u7/released,sample,131072,290.803,290.909,291.042
synth/p32/u7/sine,sample,8192,3975.529,3979.784,3983.068
```

## stage2-vs-stage3-stage2-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2743.354,2746.223,2747.620
synth/p32/u7/unchanged,sample,8192,2746.962,2748.344,2749.378
synth/p32/u7/automation,sample,8192,2819.976,2823.575,2834.080
synth/p32/u7/idle,sample,131072,274.496,274.513,275.785
synth/p32/u7/released,sample,131072,290.971,290.994,291.227
synth/p32/u7/sine,sample,8192,3975.933,3977.553,3987.578
```

## stage2-vs-stage3-stage3-oscillator-Sawtooth-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sawtooth/u7/d30,sample,1048576,21.895,21.918,21.937
oscillator/Sawtooth/u7/d0,sample,2097152,16.369,16.374,16.382
```

## stage2-vs-stage3-stage3-oscillator-Sawtooth-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sawtooth/u7/d30,sample,1048576,22.050,22.066,22.080
oscillator/Sawtooth/u7/d0,sample,2097152,16.365,16.374,16.381
```

## stage2-vs-stage3-stage3-oscillator-Sawtooth-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sawtooth/u7/d30,sample,1048576,21.914,21.926,21.934
oscillator/Sawtooth/u7/d0,sample,2097152,16.374,16.379,16.400
```

## stage2-vs-stage3-stage3-oscillator-Sine-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,524288,57.390,57.474,57.492
oscillator/Sine/u7/d0,sample,1048576,19.400,19.428,19.441
```

## stage2-vs-stage3-stage3-oscillator-Sine-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,524288,57.365,57.399,57.422
oscillator/Sine/u7/d0,sample,1048576,19.416,19.423,19.459
```

## stage2-vs-stage3-stage3-oscillator-Sine-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,524288,57.233,57.288,57.326
oscillator/Sine/u7/d0,sample,1048576,19.421,19.435,19.454
```

## stage2-vs-stage3-stage3-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1274.509,1274.900,1282.957
synth/p32/u7/unchanged,sample,16384,1277.895,1278.070,1278.383
synth/p32/u7/automation,sample,16384,1354.100,1354.608,1355.056
synth/p32/u7/idle,sample,131072,252.391,252.496,252.958
synth/p32/u7/released,sample,131072,282.702,282.752,282.769
synth/p32/u7/sine,sample,8192,2594.537,2598.590,2601.436
```

## stage2-vs-stage3-stage3-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1274.372,1275.054,1275.451
synth/p32/u7/unchanged,sample,16384,1277.961,1278.231,1278.708
synth/p32/u7/automation,sample,16384,1354.647,1354.884,1355.056
synth/p32/u7/idle,sample,131072,252.437,252.494,252.597
synth/p32/u7/released,sample,131072,282.753,282.792,282.855
synth/p32/u7/sine,sample,8192,2592.438,2597.350,2601.820
```

## stage2-vs-stage3-stage3-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1274.952,1275.028,1275.387
synth/p32/u7/unchanged,sample,16384,1278.131,1278.259,1278.669
synth/p32/u7/automation,sample,16384,1354.672,1355.142,1355.268
synth/p32/u7/idle,sample,131072,252.443,252.499,252.636
synth/p32/u7/released,sample,131072,282.725,282.792,282.858
synth/p32/u7/sine,sample,8192,2601.079,2604.103,2606.944
```


















## stage3-vs-stage4-stage3-filter-LowPass2-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,2097152,15.833,15.836,15.843
filter/LowPass2/modulated,sample,1048576,19.919,19.924,19.998
filter/LowPass2/zero-state,sample,8388608,4.091,4.092,4.095
filter/LowPass2/decayed-tail,sample,8388608,4.093,4.095,4.097
```

## stage3-vs-stage4-stage3-filter-LowPass2-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,2097152,15.830,15.834,15.837
filter/LowPass2/modulated,sample,1048576,19.916,19.924,19.932
filter/LowPass2/zero-state,sample,8388608,4.089,4.093,4.098
filter/LowPass2/decayed-tail,sample,8388608,4.093,4.096,4.098
```

## stage3-vs-stage4-stage3-filter-LowPass2-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,2097152,15.833,15.835,15.844
filter/LowPass2/modulated,sample,1048576,19.916,19.921,19.932
filter/LowPass2/zero-state,sample,8388608,4.092,4.094,4.097
filter/LowPass2/decayed-tail,sample,8388608,4.092,4.093,4.095
```

## stage3-vs-stage4-stage3-svf-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,9.276,9.297,9.303
```

## stage3-vs-stage4-stage3-svf-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,9.284,9.301,9.330
```

## stage3-vs-stage4-stage3-svf-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,9.289,9.304,9.316
```

## stage3-vs-stage4-stage3-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1274.741,1274.991,1275.400
synth/p32/u7/unchanged,sample,16384,1277.962,1278.193,1278.533
synth/p32/u7/automation,sample,16384,1354.658,1354.888,1355.125
synth/p32/u7/idle,sample,131072,252.419,252.476,252.530
synth/p32/u7/released,sample,131072,282.687,282.710,283.424
synth/p32/u7/sine,sample,8192,2597.489,2599.562,2602.932
```

## stage3-vs-stage4-stage3-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1274.629,1274.811,1275.133
synth/p32/u7/unchanged,sample,16384,1277.942,1278.304,1286.665
synth/p32/u7/automation,sample,16384,1354.068,1354.347,1354.904
synth/p32/u7/idle,sample,131072,252.343,252.392,252.557
synth/p32/u7/released,sample,131072,282.695,282.733,282.846
synth/p32/u7/sine,sample,8192,2597.284,2598.923,2602.975
```

## stage3-vs-stage4-stage3-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1274.530,1274.634,1274.928
synth/p32/u7/unchanged,sample,16384,1277.636,1278.002,1278.541
synth/p32/u7/automation,sample,16384,1354.146,1354.423,1354.815
synth/p32/u7/idle,sample,131072,252.418,252.465,252.563
synth/p32/u7/released,sample,131072,282.735,282.809,282.861
synth/p32/u7/sine,sample,8192,2591.865,2596.970,2600.279
```

## stage3-vs-stage4-stage4-filter-LowPass2-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,4194304,9.141,9.143,9.153
filter/LowPass2/modulated,sample,2097152,18.776,18.781,18.787
filter/LowPass2/zero-state,sample,8388608,3.481,3.482,3.483
filter/LowPass2/decayed-tail,sample,8388608,3.482,3.482,3.482
```

## stage3-vs-stage4-stage4-filter-LowPass2-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,4194304,9.141,9.143,9.149
filter/LowPass2/modulated,sample,2097152,18.776,18.781,18.785
filter/LowPass2/zero-state,sample,8388608,3.482,3.482,3.484
filter/LowPass2/decayed-tail,sample,8388608,3.482,3.482,3.484
```

## stage3-vs-stage4-stage4-filter-LowPass2-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,4194304,9.142,9.143,9.144
filter/LowPass2/modulated,sample,2097152,18.778,18.784,18.787
filter/LowPass2/zero-state,sample,8388608,3.482,3.482,3.483
filter/LowPass2/decayed-tail,sample,8388608,3.482,3.482,3.482
```

## stage3-vs-stage4-stage4-svf-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,7.092,7.096,7.097
```

## stage3-vs-stage4-stage4-svf-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,7.091,7.096,7.101
```

## stage3-vs-stage4-stage4-svf-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,7.088,7.091,7.097
```

## stage3-vs-stage4-stage4-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,987.631,987.927,988.124
synth/p32/u7/unchanged,sample,32768,990.208,990.551,990.700
synth/p32/u7/automation,sample,16384,1324.914,1325.992,1326.620
synth/p32/u7/idle,sample,131072,267.780,267.805,267.827
synth/p32/u7/released,sample,131072,297.657,297.704,297.864
synth/p32/u7/sine,sample,16384,2330.585,2337.367,2340.776
```

## stage3-vs-stage4-stage4-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,987.469,987.632,987.905
synth/p32/u7/unchanged,sample,32768,990.263,990.472,990.720
synth/p32/u7/automation,sample,16384,1324.424,1325.576,1325.936
synth/p32/u7/idle,sample,131072,267.772,267.840,267.892
synth/p32/u7/released,sample,131072,297.657,297.774,297.931
synth/p32/u7/sine,sample,16384,2334.738,2340.348,2344.446
```

## stage3-vs-stage4-stage4-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,987.325,987.669,995.276
synth/p32/u7/unchanged,sample,32768,990.500,991.078,992.484
synth/p32/u7/automation,sample,16384,1324.733,1325.299,1326.980
synth/p32/u7/idle,sample,131072,267.856,267.876,267.936
synth/p32/u7/released,sample,131072,297.658,297.767,297.937
synth/p32/u7/sine,sample,16384,2330.758,2338.880,2342.421
```

## stage4-lut-baseline-vs-stage5-stage4-lut-baseline-oscillator-Sine-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,524288,57.319,57.355,57.437
oscillator/Sine/u7/d0,sample,1048576,19.372,19.383,19.387
oscillator/Sine/u7/detune-changing,sample,262144,91.089,91.232,91.325
```

## stage4-lut-baseline-vs-stage5-stage4-lut-baseline-oscillator-Sine-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,524288,57.357,57.393,57.675
oscillator/Sine/u7/d0,sample,1048576,19.375,19.386,19.404
oscillator/Sine/u7/detune-changing,sample,262144,91.008,91.061,91.092
```

## stage4-lut-baseline-vs-stage5-stage4-lut-baseline-oscillator-Sine-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,524288,57.327,57.403,57.430
oscillator/Sine/u7/d0,sample,1048576,19.381,19.394,19.412
oscillator/Sine/u7/detune-changing,sample,262144,91.058,91.130,91.205
```

## stage4-lut-baseline-vs-stage5-stage4-lut-baseline-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,987.237,987.439,987.638
synth/p32/u7/unchanged,sample,32768,990.226,990.411,990.701
synth/p32/u7/automation,sample,16384,1323.047,1323.592,1333.432
synth/p32/u7/idle,sample,131072,267.967,268.005,268.060
synth/p32/u7/released,sample,131072,298.516,298.550,298.626
synth/p32/u7/sine,sample,16384,2318.016,2323.846,2337.753
synth/p32/u7/detune,sample,8192,3421.213,3433.455,3448.343
```

## stage4-lut-baseline-vs-stage5-stage4-lut-baseline-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,987.439,987.638,992.138
synth/p32/u7/unchanged,sample,32768,990.339,990.550,990.970
synth/p32/u7/automation,sample,16384,1323.395,1324.268,1324.901
synth/p32/u7/idle,sample,131072,267.953,268.038,268.657
synth/p32/u7/released,sample,131072,298.547,298.563,299.194
synth/p32/u7/sine,sample,16384,2323.152,2333.599,2341.494
synth/p32/u7/detune,sample,8192,3422.236,3435.564,3438.418
```

## stage4-lut-baseline-vs-stage5-stage4-lut-baseline-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,987.097,987.538,987.758
synth/p32/u7/unchanged,sample,32768,990.619,990.987,1000.077
synth/p32/u7/automation,sample,16384,1323.301,1324.365,1325.483
synth/p32/u7/idle,sample,131072,267.935,268.050,268.072
synth/p32/u7/released,sample,131072,298.439,298.524,298.642
synth/p32/u7/sine,sample,16384,2317.175,2323.111,2329.834
synth/p32/u7/detune,sample,8192,3422.319,3434.545,3437.229
```

## stage4-lut-baseline-vs-stage5-stage5-oscillator-Sine-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,524288,46.079,46.150,46.175
oscillator/Sine/u7/d0,sample,2097152,18.398,18.423,18.431
oscillator/Sine/u7/detune-changing,sample,524288,67.715,67.751,67.796
```

## stage4-lut-baseline-vs-stage5-stage5-oscillator-Sine-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,524288,46.254,46.271,46.313
oscillator/Sine/u7/d0,sample,2097152,18.388,18.414,18.596
oscillator/Sine/u7/detune-changing,sample,524288,67.701,67.713,67.850
```

## stage4-lut-baseline-vs-stage5-stage5-oscillator-Sine-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
oscillator/Sine/u7/d30,sample,524288,46.107,46.149,46.157
oscillator/Sine/u7/d0,sample,2097152,18.415,18.428,18.434
oscillator/Sine/u7/detune-changing,sample,524288,67.768,67.777,67.820
```

## stage4-lut-baseline-vs-stage5-stage5-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,988.023,988.287,988.426
synth/p32/u7/unchanged,sample,32768,991.612,991.801,995.567
synth/p32/u7/automation,sample,16384,1326.203,1326.413,1327.109
synth/p32/u7/idle,sample,131072,267.991,268.024,268.139
synth/p32/u7/released,sample,131072,298.704,298.831,298.933
synth/p32/u7/sine,sample,16384,1945.984,1952.995,1954.778
synth/p32/u7/detune,sample,8192,2747.674,2749.431,2756.242
```

## stage4-lut-baseline-vs-stage5-stage5-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,988.085,988.320,989.970
synth/p32/u7/unchanged,sample,32768,991.595,991.790,992.462
synth/p32/u7/automation,sample,16384,1326.320,1326.753,1326.951
synth/p32/u7/idle,sample,131072,267.991,268.016,268.162
synth/p32/u7/released,sample,131072,298.521,298.657,299.119
synth/p32/u7/sine,sample,16384,1946.951,1952.559,1956.862
synth/p32/u7/detune,sample,8192,2750.686,2757.355,2761.425
```

## stage4-lut-baseline-vs-stage5-stage5-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,988.231,988.450,988.741
synth/p32/u7/unchanged,sample,32768,991.576,991.720,991.849
synth/p32/u7/automation,sample,16384,1326.383,1326.834,1327.039
synth/p32/u7/idle,sample,131072,267.918,268.027,268.235
synth/p32/u7/released,sample,131072,298.501,298.550,298.911
synth/p32/u7/sine,sample,16384,1918.823,1924.440,1927.639
synth/p32/u7/detune,sample,8192,2751.534,2761.709,2769.511
```


## audio-perf-filter-cache-working.csv

```csv
case,max_abs,rms_error
0,9.137183731855458e-08,6.479569558196358e-08
1,5.6621062838324576e-08,3.037113258302828e-08
2,1.148068946577041e-06,3.9202150385786786e-07
3,0.00032197077185092127,3.3461951410348356e-05
4,9.136936346409996e-08,6.472909363593873e-08
5,5.6638027379207756e-08,3.6738578637502566e-08
6,9.980612478699413e-07,3.8387450521849124e-07
7,0.00010817879747460069,1.6527275197177166e-05
```

## overall-baseline-final-48000-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2770.526,2772.550,2773.195
synth/p32/u7/unchanged,sample,8192,2773.120,2775.245,2775.700
synth/p32/u7/automation,sample,8192,2847.577,2848.512,2850.024
synth/p32/u7/idle,sample,32768,766.989,768.077,768.349
synth/p32/u7/released,sample,4096,6962.112,6963.192,6967.620
synth/p32/u7/sine,sample,8192,4003.258,4004.501,4008.748
synth/p32/u7/detune,sample,8192,4085.562,4093.460,4098.096
```

## overall-baseline-final-48000-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2793.629,2796.667,2797.559
synth/p32/u7/unchanged,sample,8192,2797.939,2798.609,2800.966
synth/p32/u7/automation,sample,8192,2870.990,2871.625,2874.319
synth/p32/u7/idle,sample,32768,789.515,789.972,790.806
synth/p32/u7/released,sample,4096,6973.209,6975.651,6979.909
synth/p32/u7/sine,sample,8192,4029.290,4031.577,4035.951
synth/p32/u7/detune,sample,8192,4108.517,4115.124,4120.224
```

## overall-baseline-final-48000-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2770.723,2772.382,2773.083
synth/p32/u7/unchanged,sample,8192,2773.659,2774.565,2775.742
synth/p32/u7/automation,sample,8192,2849.025,2849.845,2851.383
synth/p32/u7/idle,sample,32768,767.095,767.833,769.149
synth/p32/u7/released,sample,4096,6960.105,6969.663,6973.996
synth/p32/u7/sine,sample,8192,3999.019,4001.546,4005.618
synth/p32/u7/detune,sample,8192,4081.385,4088.478,4095.061
```

## overall-baseline-final-96000-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2756.224,2759.604,2761.788
synth/p32/u7/unchanged,sample,8192,2759.658,2762.664,2765.320
synth/p32/u7/automation,sample,8192,2831.470,2835.150,2838.201
synth/p32/u7/idle,sample,32768,768.416,768.823,770.024
synth/p32/u7/released,sample,4096,6833.328,6841.079,6844.819
synth/p32/u7/sine,sample,8192,3827.903,3829.940,3844.349
synth/p32/u7/detune,sample,8192,3904.231,3906.599,3911.670
```

## overall-baseline-final-96000-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2757.373,2760.815,2763.240
synth/p32/u7/unchanged,sample,8192,2758.758,2760.599,2762.911
synth/p32/u7/automation,sample,8192,2834.808,2837.988,2840.139
synth/p32/u7/idle,sample,32768,768.357,769.109,770.149
synth/p32/u7/released,sample,4096,6833.249,6837.475,6843.342
synth/p32/u7/sine,sample,8192,3815.660,3816.730,3819.570
synth/p32/u7/detune,sample,8192,3893.080,3895.122,3897.687
```

## overall-baseline-final-96000-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,8192,2695.758,2696.422,2709.765
synth/p32/u7/unchanged,sample,8192,2697.585,2698.516,2700.171
synth/p32/u7/automation,sample,8192,2771.648,2773.853,2774.864
synth/p32/u7/idle,sample,32768,767.382,767.721,769.741
synth/p32/u7/released,sample,4096,6828.767,6833.918,6835.675
synth/p32/u7/sine,sample,8192,3753.300,3755.711,3757.465
synth/p32/u7/detune,sample,8192,3829.481,3832.998,3834.869
```

## overall-stage5-48000-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,988.122,988.264,988.518
synth/p32/u7/unchanged,sample,32768,991.329,991.567,991.931
synth/p32/u7/automation,sample,16384,1326.612,1327.190,1327.525
synth/p32/u7/idle,sample,131072,267.953,268.031,268.093
synth/p32/u7/released,sample,131072,298.538,298.621,298.698
synth/p32/u7/sine,sample,16384,1946.261,1953.163,1954.849
synth/p32/u7/detune,sample,8192,2751.444,2755.288,2772.500
```

## overall-stage5-48000-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,988.079,988.231,988.734
synth/p32/u7/unchanged,sample,32768,991.564,991.749,991.942
synth/p32/u7/automation,sample,16384,1326.034,1326.681,1327.370
synth/p32/u7/idle,sample,131072,268.009,268.051,268.115
synth/p32/u7/released,sample,131072,298.536,298.628,298.748
synth/p32/u7/sine,sample,16384,1922.406,1928.531,1932.070
synth/p32/u7/detune,sample,8192,2754.415,2760.282,2765.281
```

## overall-stage5-48000-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,988.279,988.426,988.729
synth/p32/u7/unchanged,sample,32768,991.774,991.928,997.597
synth/p32/u7/automation,sample,16384,1326.244,1326.945,1327.252
synth/p32/u7/idle,sample,131072,268.042,268.153,268.218
synth/p32/u7/released,sample,131072,298.638,298.684,299.320
synth/p32/u7/sine,sample,16384,1919.016,1925.326,1928.336
synth/p32/u7/detune,sample,8192,2749.575,2755.810,2764.325
```

## overall-stage5-96000-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,988.023,988.323,988.861
synth/p32/u7/unchanged,sample,32768,991.374,991.615,991.776
synth/p32/u7/automation,sample,16384,1247.228,1247.348,1247.763
synth/p32/u7/idle,sample,131072,267.994,268.020,268.158
synth/p32/u7/released,sample,131072,298.490,298.594,299.329
synth/p32/u7/sine,sample,16384,1799.595,1802.819,1803.975
synth/p32/u7/detune,sample,8192,2643.465,2647.287,2650.811
```

## overall-stage5-96000-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,988.328,988.586,992.557
synth/p32/u7/unchanged,sample,32768,991.775,991.945,993.018
synth/p32/u7/automation,sample,16384,1246.976,1248.036,1249.169
synth/p32/u7/idle,sample,131072,267.931,268.023,268.162
synth/p32/u7/released,sample,131072,298.549,298.628,299.109
synth/p32/u7/sine,sample,16384,1818.407,1822.041,1824.029
synth/p32/u7/detune,sample,8192,2641.129,2644.443,2654.565
```

## overall-stage5-96000-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,988.223,988.603,993.849
synth/p32/u7/unchanged,sample,32768,991.658,991.773,995.471
synth/p32/u7/automation,sample,16384,1247.145,1247.748,1248.181
synth/p32/u7/idle,sample,131072,267.997,268.038,268.134
synth/p32/u7/released,sample,131072,298.500,298.629,298.715
synth/p32/u7/sine,sample,16384,1799.669,1802.498,1804.391
synth/p32/u7/detune,sample,8192,2643.130,2648.872,2655.775
```

## audio-perf-dsp-silence-perf-oscillator-cache.csv

```csv
case,max_abs,rms_error
0,0.0,0.0
1,0.0,0.0
2,0.0,0.0
3,0.0,0.0
4,0.0,0.0
5,0.0,0.0
6,0.0,0.0
7,0.0,0.0
```

## audio-perf-oscillator-cache-perf-filter-cache.csv

```csv
case,max_abs,rms_error
0,0.0,0.0
1,0.0,0.0
2,0.0,0.0
3,0.0,0.0
4,0.0,0.0
5,0.0,0.0
6,0.0,0.0
7,0.0,0.0
```
