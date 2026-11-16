# 誤差を許す場合の組合せ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

通常波形の線形テーブルとフィルタの有理式近似を、厳密な処理削減と組み合わせた結果を示す。これらは絶対RMS −80 dBFSを超える別枠の候補である。

| 候補 | 組合せ |
|---|---|
| C07 | C03＋同一密度の線形テーブルR04＋プリワープ5段近似AFX18。WindowsはCompressorのexp換算AFX20を併用。 |
| C08 | C03＋3倍密度の線形テーブルR06＋プリワープ7段近似AFX19。WindowsはAFX20を併用。 |
| C10 | C07＋SVF状態の配置変更AFX24＋SVFのFMA演算AFX3。 |

比較基準はmain `ba12d024181de0270be8b067b2f3d8b894181ebf`。基準はgeneric、候補はAVX2/FMA有効。Linux x86_64とWindows x86_64 MSVC/Wine 11を分けて比較した。

## 音声誤差

同じサンプル位置で左右別にf64とf32のRMSを求め、大きい方を表に記す。準備2秒後の全4秒を使用し、位相合わせ・時間ずらしは行わない。標準条件は41ケース×44.1/48/96 kHz、block256。追加条件はblock128。

| 同位相32ノートの参照出力（左右共通・両OS） | 実効値 | peak |
|---|---:|---:|
| Master0 dB・全Voice単純加算 | 7.66904472（+17.69 dBFS） | 17.9030451（+25.06 dBFS） |

誤差はこの出力で正規化せず、指定の絶対dBFSを基準に判定する。

| 候補・環境 | 標準123条件 最大RMS | 同位相32ノート 最大RMS | 後段Compressor 最大RMS | 境界超過／設定数 |
|---|---:|---:|---:|---:|
| C07 / linux | 1.0136493e-05 (-99.88 dBFS) | 0.021384543 (-33.40 dBFS) | 0.00018827759 (-74.50 dBFS) | 19/576 |
| C07 / windows | 1.0136493e-05 (-99.88 dBFS) | 0.021384543 (-33.40 dBFS) | 0.00018951215 (-74.45 dBFS) | 19/576 |
| C08 / linux | 1.0753176e-06 (-119.37 dBFS) | 0.0024299463 (-52.29 dBFS) | 0.00018796574 (-74.52 dBFS) | 21/576 |
| C08 / windows | 1.0753176e-06 (-119.37 dBFS) | 0.0024299463 (-52.29 dBFS) | 0.00018882163 (-74.48 dBFS) | 19/576 |
| C10 / linux | 1.0136493e-05 (-99.88 dBFS) | 0.021384543 (-33.40 dBFS) | 0.00018796998 (-74.52 dBFS) | 21/576 |
| C10 / windows | 1.0136493e-05 (-99.88 dBFS) | 0.021384543 (-33.40 dBFS) | 0.00018882598 (-74.48 dBFS) | 19/576 |

最大絶対誤差も併記する。RMSは全4秒、peakはその区間内の最大1サンプル差であり、同じ値ではない。

| 候補・環境 | 標準 最大絶対誤差 | 同位相32ノート 最大絶対誤差 | 後段Compressor 最大絶対誤差 |
|---|---:|---:|---:|
| C07 / linux | 0.00016681477 (-75.56 dBFS) | 1.4559373 (3.26 dBFS) | 0.039812256 (-28.00 dBFS) |
| C07 / windows | 0.00016681477 (-75.56 dBFS) | 1.4559373 (3.26 dBFS) | 0.039809518 (-28.00 dBFS) |
| C08 / linux | 1.956196e-05 (-94.17 dBFS) | 0.15776949 (-16.04 dBFS) | 0.039810497 (-28.00 dBFS) |
| C08 / windows | 1.956196e-05 (-94.17 dBFS) | 0.15776949 (-16.04 dBFS) | 0.039810624 (-28.00 dBFS) |
| C10 / linux | 0.00016681477 (-75.56 dBFS) | 1.4559373 (3.26 dBFS) | 0.039812256 (-28.00 dBFS) |
| C10 / windows | 0.00016681477 (-75.56 dBFS) | 1.4559373 (3.26 dBFS) | 0.0398104 (-28.00 dBFS) |

![各組合せのRMS誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/accuracy.svg)

標準123条件は全て目標内だった。追加のcoherent条件は96 kHz、MIDI36〜43の低音、Osc1 Sine、Osc2 Square/Mod200%、Osc2/3音量−∞、Poly32、同一ノートを32個同位相で加算、Phase Zero、Unison1、Filter/FX/EQ/Limiter Off、Master0。線形テーブルの誤差が加算され、Compressorを使用しなくても目標を超えた。

Compressor境界はsaw-bass/slow-pad/auto-cutoff-amount/auto-reverb-mix×3レートの12入力を比較。上流のFX/EQ/LimiterをOff、Master0にし、各側のCompressorを後段へ追加した。Ratio4、Attack/Release0、Makeup0、Mix100%。同じ時点の入力peakが異なる箇所から正規化Thresholdを求め、±4 ULPを走査し、最大8個の固定Thresholdを選んだ。各Thresholdは4秒間変更せず、Knee0/1e−200/1e−12/1e−6/.1/6を全区間へ適用した。瞬間誤差だけで合否を決めず、全4秒のRMSを使用する。

標準automationは初期設定をfull set、変更サンプルではD08の既知候補mask付き入口を使用する。Pitchは同じ専用経路。Randomの初期seedだけを両側で固定し、xoshiro256+とDSPの処理式を維持した。

## 速度

各環境の全41条件をmainに対して対応する10ブロックで測定。平均時間が最大だったケースと、その平均値を示す。

| 候補・環境 | 最大ケース | 最大平均 ns/stereo sample | 200 ns以下 | 短縮／差未検出／悪化 |
|---|---|---:|---:|---:|
| C07 / linux | auto-reverb-mix | 215.392 | 38/41 | 40/1/0 |
| C08 / linux | auto-reverb-mix | 218.245 | 38/41 | 39/2/0 |
| C10 / linux | auto-reverb-mix | 202.279 | 40/41 | 40/1/0 |
| C10 / windows | auto-chorus-depth | 212.642 | 38/41 | 36/2/3 |

C10はWindowsで3条件が有意に悪化した。誤差を許す構成でも、全ての設定で高速化する結果にはなっていない。

| Windowsで悪化したケース | main平均 ns | C10平均 ns | 平均差 ns |
|---|---:|---:|---:|
| square-lead | 34.812 | 40.172 | +5.361 |
| hard-lead | 31.556 | 36.962 | +5.406 |
| delay-lead | 33.642 | 37.380 | +3.738 |

## 詳細データ

- C07 / linux: 標準 [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c07-final-linux-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c07-final-linux-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c07-final-linux-standard-96000.json)、[同位相32ノート](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c07-linux-coherent-pm-96000.json)。
- C07 / windows: 標準 [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c07-final-windows-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c07-final-windows-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c07-final-windows-standard-96000.json)、[同位相32ノート](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c07-windows-coherent-pm-96000.json)。
- C08 / linux: 標準 [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c08-final-linux-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c08-final-linux-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c08-final-linux-standard-96000.json)、[同位相32ノート](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c08-linux-coherent-pm-96000.json)。
- C08 / windows: 標準 [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c08-final-windows-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c08-final-windows-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c08-final-windows-standard-96000.json)、[同位相32ノート](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c08-windows-coherent-pm-96000.json)。
- C10 / linux: 標準 [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-final-linux-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-final-linux-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-final-linux-standard-96000.json)、[同位相32ノート](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-linux-coherent-pm-96000.json)。
- C10 / windows: 標準 [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-final-windows-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-final-windows-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-final-windows-standard-96000.json)、[同位相32ノート](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-windows-coherent-pm-96000.json)。

[集計・最悪条件・source hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/summary.json)。個々の比較は同ディレクトリの`c07/c08/c10-final-{linux,windows}-standard-{44100,48000,96000}.json`、`*-coherent-pm-96000.json`、`*-compressor-boundary-<rate>-<case>.json`へ保存した。

[単独候補の速度・誤差一覧](AVX2-FMA-error-tradeoffs-2026-11-14)。


## C10の差分波形とスペクトル

coherent32とLinux側の最大Compressor境界について、評価4秒全体から誤差を集計した。上段2図は最大差の近傍256サンプル、下段は4秒全体のWelch出力・差分スペクトル（Hann4096、50%重複）である。位相合わせは行わない。差分スペクトルには正規高調波や時変パラメータの差も含まれる。

![C10 coherent-pm](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-coherent-pm.svg)

![C10 compressor-boundary](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-compressor-boundary.svg)

[全条件・RMS・参照レベル・解析設定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/relaxed-combinations/c10-error-plots.json)。Compressorは選択したThreshold/Kneeを全4秒で固定し、波形窓とは独立にRMSを算出した。
