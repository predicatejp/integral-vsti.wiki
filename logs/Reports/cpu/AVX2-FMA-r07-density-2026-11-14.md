# R07: 16倍密度の線形波形テーブル

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

線形補間の格子を16倍へ増やし、3倍密度R06で残った強い位相変調の誤差をさらに減らせるか検証した。通常係数は128,806,160 bytes（122.84 MiB）。SineとADAA原始関数を維持し、通常Triangle/Square/Sawの格子だけを増やす。

比較基準は固定main。候補はAVX2/FMA有効、Linux x86_64。標準41ケース×44.1/48/96 kHzとcoherent32条件は全てblock256、準備2秒後の全4秒を同じサンプル位置で比較した。左右別のf64/f32 RMSの大きい方を用い、位相合わせ・時間ずらしはしない。

## 密度と誤差

| 候補 | 格子密度 | 通常表 MiB | 標準123条件 最大RMS | 同位相32ノート 最大RMS |
|---|---:|---:|---:|---:|
| R04 | 1× | 7.68 | 1.0136493e-05 (-99.88 dBFS) | 0.021384543 (-33.40 dBFS) |
| R06 | 3× | 23.03 | 1.0753176e-06 (-119.37 dBFS) | 0.0024299463 (-52.29 dBFS) |
| R07 | 16× | 122.84 | 6.3561146e-07 (-123.94 dBFS) | 0.0015596799 (-56.14 dBFS) |

最大絶対誤差は、同じ全4秒区間内の最大1サンプル差として併記する。

| 候補 | 標準 最大絶対誤差 | 同位相32ノート 最大絶対誤差 |
|---|---:|---:|
| R04 | 0.00016681477 (-75.56 dBFS) | 1.4559373 (3.26 dBFS) |
| R06 | 1.956196e-05 (-94.17 dBFS) | 0.15776949 (-16.04 dBFS) |
| R07 | 1.3277412e-05 (-97.54 dBFS) | 0.069468035 (-23.16 dBFS) |

R07の後段Compressor全576設定における最大絶対誤差は 0.039810248 (-28.00 dBFS)。

| coherent32条件の参照出力（左右共通） | 実効値 | peak |
|---|---:|---:|
| Master0 dB・全Voice単純加算 | 7.66904472（+17.69 dBFS） | 17.9030451（+25.06 dBFS） |

誤差はこの出力レベルで正規化せず、指定の絶対−80 dBFSを判定基準に維持する。

![格子密度とcoherent32誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/density-error.svg)


coherent32は96 kHz、MIDI36〜43、Osc1 Sine、Osc2 Square/Mod200%、Osc2/3音量−∞、Poly32、同一ノートを32個同位相で加算、Phase Zero、Unison1、Filter/FX/EQ/Limiter Off、Master0。R04/R06も同じblock256で測り直した。

16倍のRMSは0.00155968（−56.14 dBFS）で、密度の二乗則から見込んだ約8.5e−5には届かなかった。既存cubic係数のf32丸めやADAA差商による差も含まれており、格子間の補間誤差だけの二乗則では見積もれない。各要因を含む合成誤差を測定している。

標準123条件は全通過した。後段Compressorでは12入力×最大8個の固定Threshold×6種類のKnee、計576設定を全4秒で比較し、19設定がRMS目標を超えた。最大0.00018796556（−74.52 dBFS）は44.1 kHz、saw-bass、Threshold−28.0740482323237 dB、Knee1e−200 dB。Ratio4、Attack/Release0、Makeup0、Mix100%。格子拡大だけで厳格目標を満たす案にはならなかった。

## 速度と検査

速度はC01に対する41ケース・10ブロックの独立比較。各実験でauto-reverb-mixの平均時間を比較した値を示す。

| 候補 | C01平均 ns | 候補平均 ns | 平均差 ns | 短縮／差未検出／悪化 |
|---|---:|---:|---:|---:|
| R04 | 264.318 | 249.477 | -14.841 | 34/7/0 |
| R06 | 264.168 | 251.224 | -12.944 | 31/9/1 |
| R07 | 265.453 | 282.482 | 17.029 | 12/16/13 |

既存native167件中165件成功。ADAAの原始関数微分と波形の比較、および折返し近傍の差商との比較の2件は既存の厳密閾値を超えた。テスト閾値は変更していない。生成表の全端点と整数castの境界を確認するMiriは1.94秒で成功した。

最大2,097,152区間、折返し位置は最大1,048,576でi32へ収まる。各表は端点セルまで含み、実行中の確保・生成を行わない。係数はFourierサンプルをf32丸めしてf64へ戻し、隣接差をf64で保持する。NumPyと生成テーブルのhashを記録した。

[全集計・最悪設定・source/hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/summary.json)、[mainからのソースpatch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/source.patch)、[生成器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/generate-wavetables.py)、[native結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r07-linear-dense16-tests.log)、[Miri記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/miri-r07-generated_table_positions_fit_fast_integer_conversion.json)。大きいbinは生成器で再現する。

- R04: 標準 [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r04-final-linux-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r04-final-linux-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r04-final-linux-standard-96000.json)、[coherent32全条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r04-linux-coherent-pm-96000.json)。
- R06: 標準 [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r06-final-linux-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r06-final-linux-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r06-final-linux-standard-96000.json)、[coherent32全条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r06-linux-coherent-pm-96000.json)。
- R07: 標準 [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r07-final-linux-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r07-final-linux-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r07-final-linux-standard-96000.json)、[coherent32全条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r07-density/r07-linux-coherent-pm-96000.json)。

[誤差と速度の一覧](AVX2-FMA-error-tradeoffs-2026-11-14)。
