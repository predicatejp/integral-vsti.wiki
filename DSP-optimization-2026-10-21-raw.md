# DSP改善: 生データ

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
filter/LowPass2,sample,2097152,15.834,15.838,15.843
filter/LowPass2/modulated,sample,1048576,19.918,19.923,19.942
filter/LowPass2/zero-state,sample,8388608,4.092,4.094,4.099
filter/LowPass2/decayed-tail,sample,8388608,4.092,4.095,4.097
```

## stage3-vs-stage4-stage3-filter-LowPass2-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,2097152,15.831,15.834,15.842
filter/LowPass2/modulated,sample,1048576,19.913,19.926,19.927
filter/LowPass2/zero-state,sample,8388608,4.090,4.095,4.146
filter/LowPass2/decayed-tail,sample,8388608,4.094,4.094,4.097
```

## stage3-vs-stage4-stage3-filter-LowPass2-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,2097152,15.833,15.835,15.839
filter/LowPass2/modulated,sample,1048576,19.922,19.928,19.933
filter/LowPass2/zero-state,sample,8388608,4.090,4.093,4.099
filter/LowPass2/decayed-tail,sample,8388608,4.091,4.092,4.096
```

## stage3-vs-stage4-stage3-svf-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,9.286,9.301,9.310
```

## stage3-vs-stage4-stage3-svf-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,9.285,9.299,9.315
```

## stage3-vs-stage4-stage3-svf-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,9.292,9.298,9.317
```

## stage3-vs-stage4-stage3-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1274.693,1275.289,1276.297
synth/p32/u7/unchanged,sample,16384,1278.290,1278.600,1278.979
synth/p32/u7/automation,sample,16384,1354.846,1355.250,1355.345
synth/p32/u7/idle,sample,131072,252.402,252.467,253.091
synth/p32/u7/released,sample,131072,282.725,282.742,283.098
synth/p32/u7/sine,sample,8192,2603.406,2605.889,2610.390
```

## stage3-vs-stage4-stage3-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1293.225,1293.685,1293.833
synth/p32/u7/unchanged,sample,16384,1296.422,1296.888,1297.316
synth/p32/u7/automation,sample,16384,1373.411,1373.881,1374.307
synth/p32/u7/idle,sample,131072,252.697,252.801,252.861
synth/p32/u7/released,sample,131072,283.221,283.296,283.338
synth/p32/u7/sine,sample,8192,2619.498,2624.141,2628.081
```

## stage3-vs-stage4-stage3-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1274.809,1275.146,1275.313
synth/p32/u7/unchanged,sample,16384,1278.298,1278.413,1279.237
synth/p32/u7/automation,sample,16384,1354.683,1355.311,1355.546
synth/p32/u7/idle,sample,131072,252.401,252.509,252.623
synth/p32/u7/released,sample,131072,282.709,282.762,282.858
synth/p32/u7/sine,sample,8192,2596.775,2600.268,2601.809
```

## stage3-vs-stage4-stage4-filter-LowPass2-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,4194304,9.336,9.338,9.340
filter/LowPass2/modulated,sample,2097152,18.753,18.756,18.784
filter/LowPass2/zero-state,sample,8388608,3.557,3.558,3.561
filter/LowPass2/decayed-tail,sample,8388608,3.558,3.560,3.565
```

## stage3-vs-stage4-stage4-filter-LowPass2-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,4194304,9.335,9.337,9.339
filter/LowPass2/modulated,sample,2097152,18.749,18.777,18.785
filter/LowPass2/zero-state,sample,8388608,3.558,3.558,3.560
filter/LowPass2/decayed-tail,sample,8388608,3.558,3.558,3.560
```

## stage3-vs-stage4-stage4-filter-LowPass2-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
filter/LowPass2,sample,4194304,9.337,9.338,9.367
filter/LowPass2/modulated,sample,2097152,18.747,18.768,18.795
filter/LowPass2/zero-state,sample,8388608,3.558,3.559,3.560
filter/LowPass2/decayed-tail,sample,8388608,3.557,3.559,3.559
```

## stage3-vs-stage4-stage4-svf-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,7.119,7.125,7.128
```

## stage3-vs-stage4-stage4-svf-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,7.121,7.124,7.127
```

## stage3-vs-stage4-stage4-svf-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
svf/one-stage,sample,4194304,7.120,7.123,7.132
```

## stage3-vs-stage4-stage4-synth-p32-u7-0.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1039.315,1039.623,1039.876
synth/p32/u7/unchanged,sample,32768,1042.277,1042.915,1043.076
synth/p32/u7/automation,sample,16384,1590.297,1591.195,1591.712
synth/p32/u7/idle,sample,65536,344.935,347.296,350.841
synth/p32/u7/released,sample,65536,373.699,374.127,375.184
synth/p32/u7/sine,sample,16384,2366.323,2372.271,2376.355
```

## stage3-vs-stage4-stage4-synth-p32-u7-1.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1039.021,1039.421,1040.925
synth/p32/u7/unchanged,sample,32768,1042.181,1042.454,1042.610
synth/p32/u7/automation,sample,16384,1587.508,1588.857,1590.086
synth/p32/u7/idle,sample,65536,338.094,341.301,345.029
synth/p32/u7/released,sample,65536,371.363,371.579,372.156
synth/p32/u7/sine,sample,16384,2361.882,2368.029,2373.451
```

## stage3-vs-stage4-stage4-synth-p32-u7-2.csv

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,32768,1039.022,1039.180,1039.780
synth/p32/u7/unchanged,sample,32768,1042.473,1042.970,1057.380
synth/p32/u7/automation,sample,16384,1589.101,1589.317,1590.222
synth/p32/u7/idle,sample,65536,339.305,341.051,342.339
synth/p32/u7/released,sample,65536,370.326,371.350,371.964
synth/p32/u7/sine,sample,16384,2363.101,2370.620,2379.034
```

