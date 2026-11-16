# 位相変調の性能測定生データ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

## before, run 0

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,2293.947,2294.431,2296.132
synth/p32/u7/unchanged,sample,16384,2303.707,2306.769,2316.525
synth/p32/u7/automation,sample,16384,2337.942,2338.999,2340.982
synth/p32/u7/idle,sample,32768,644.292,645.835,646.728
synth/p32/u7/released,sample,32768,645.394,646.545,647.346
synth/p32/u7/sine,sample,8192,2709.773,2713.979,2717.403
synth/p32/u7/noise,sample,16384,2352.781,2357.213,2363.636
synth/p32/u7/detune,sample,8192,3677.741,3678.571,3680.090
synth/p32/u7/width,sample,16384,2303.029,2305.771,2307.422
synth/p32/u7/width-changing,sample,16384,2339.181,2341.107,2342.473
synth/p32/u7/pan-changing,sample,16384,2346.614,2349.497,2360.978
```

## after, run 0

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1668.521,1670.987,1673.090
synth/p32/u7/unchanged,sample,16384,1669.983,1672.784,1677.921
synth/p32/u7/automation,sample,16384,1713.715,1719.398,1725.661
synth/p32/u7/idle,sample,65536,484.326,485.657,487.395
synth/p32/u7/released,sample,65536,482.483,487.499,490.554
synth/p32/u7/sine,sample,16384,2195.326,2197.955,2203.566
synth/p32/u7/noise,sample,16384,1741.749,1742.994,1745.513
synth/p32/u7/detune,sample,8192,2704.290,2708.155,2715.233
synth/p32/u7/width,sample,16384,1667.849,1671.315,1678.778
synth/p32/u7/width-changing,sample,16384,1707.433,1712.091,1713.050
synth/p32/u7/pan-changing,sample,16384,1707.515,1714.184,1719.269
```

## enabled, run 0

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,2304.498,2306.687,2312.999
synth/p32/u7/unchanged,sample,16384,2310.598,2313.765,2318.444
synth/p32/u7/automation,sample,16384,2344.518,2349.278,2363.051
synth/p32/u7/idle,sample,65536,481.484,483.076,487.405
synth/p32/u7/released,sample,65536,481.165,483.115,487.594
synth/p32/u7/sine,sample,8192,3005.372,3009.013,3012.881
synth/p32/u7/noise,sample,16384,2080.710,2084.486,2094.921
synth/p32/u7/detune,sample,8192,3152.618,3157.039,3172.114
synth/p32/u7/width,sample,16384,2313.394,2313.610,2316.512
synth/p32/u7/width-changing,sample,16384,2349.046,2351.904,2356.196
synth/p32/u7/pan-changing,sample,16384,2354.696,2356.801,2358.765
```

## before, run 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,2289.988,2291.334,2293.190
synth/p32/u7/unchanged,sample,16384,2297.133,2300.726,2304.609
synth/p32/u7/automation,sample,16384,2329.878,2332.482,2334.960
synth/p32/u7/idle,sample,32768,648.047,650.110,651.661
synth/p32/u7/released,sample,32768,646.915,649.319,650.812
synth/p32/u7/sine,sample,8192,2689.551,2691.086,2692.591
synth/p32/u7/noise,sample,16384,2358.482,2360.147,2366.183
synth/p32/u7/detune,sample,8192,3666.560,3668.329,3671.946
synth/p32/u7/width,sample,16384,2298.304,2300.411,2304.175
synth/p32/u7/width-changing,sample,16384,2331.927,2333.201,2334.596
synth/p32/u7/pan-changing,sample,16384,2335.936,2336.664,2339.741
```

## after, run 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,1665.150,1668.929,1672.751
synth/p32/u7/unchanged,sample,16384,1673.124,1676.504,1678.011
synth/p32/u7/automation,sample,16384,1727.171,1730.017,1731.618
synth/p32/u7/idle,sample,65536,475.944,481.167,485.185
synth/p32/u7/released,sample,65536,475.340,477.702,480.078
synth/p32/u7/sine,sample,16384,2191.973,2195.652,2201.086
synth/p32/u7/noise,sample,16384,1740.625,1743.733,1745.021
synth/p32/u7/detune,sample,8192,2700.564,2707.190,2715.110
synth/p32/u7/width,sample,16384,1670.153,1675.782,1678.218
synth/p32/u7/width-changing,sample,16384,1712.824,1714.761,1716.740
synth/p32/u7/pan-changing,sample,16384,1718.678,1726.746,1744.116
```

## enabled, run 1

```csv
case,unit,iterations,min_ns,median_ns,max_ns
synth/p32/u7/render,sample,16384,2299.949,2305.489,2309.443
synth/p32/u7/unchanged,sample,16384,2311.874,2318.139,2322.627
synth/p32/u7/automation,sample,16384,2347.341,2351.795,2353.160
synth/p32/u7/idle,sample,65536,478.741,481.830,486.379
synth/p32/u7/released,sample,65536,479.395,480.951,482.232
synth/p32/u7/sine,sample,8192,3006.741,3009.544,3010.218
synth/p32/u7/noise,sample,16384,2073.207,2081.546,2087.484
synth/p32/u7/detune,sample,8192,3144.082,3147.951,3154.459
synth/p32/u7/width,sample,16384,2312.259,2314.330,2316.011
synth/p32/u7/width-changing,sample,16384,2358.788,2359.872,2366.960
synth/p32/u7/pan-changing,sample,16384,2356.802,2359.819,2364.558
```
