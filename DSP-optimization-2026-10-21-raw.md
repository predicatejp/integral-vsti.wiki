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

