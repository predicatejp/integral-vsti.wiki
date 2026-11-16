# Dynamics: 無入力の状態と丸め

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](https://github.com/predicatejp/integral-vsti/wiki/Effects-2026-11-05) / [Compressor](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-2026-11-05) / [Limiter](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-2026-11-05)

完全な無入力へ移行すると、Compressorの小さい内部値がsubnormalに停滞する場合がある。一方、linear gainやLimiter包絡が1付近の通常値に収束する際の丸め停滞は別の現象で、FTZを有効にしても残った。

## 試験

48kHz、DC1を1秒処理後、完全0を120秒継続した。Compressor6方式×f64/f32、Limiter2方式×f64/mixedを、gradual underflowとFTZ+DAZの2環境で処理した計32条件。1秒ごとに読み取り専用のStateを記録し、その後1e−5の小入力0.25秒を同じ設定の新規個体と比較した。

全32条件で、無入力へ移った最初の1秒を過ぎた出力は厳密に0だった。Limiterの遅延は5msなので、最初の1秒には遅延内に残る入力を含める。

Compressorはthreshold−18dB、ratio4、knee6dB、attack10ms、release100ms、makeup0。RMS IIR時定数10ms、RMS窓20ms。Limiterはceiling−1dB、Input Gain+6dB、release100ms、先読み5ms。

## Subnormal

[[logs/assets/effects-2026-11-05/dynamics/results/silence/state-decay.png|alt=内部値の減衰]]

| 方式 | f64で最初にsubnormalを観測 | f32で最初にsubnormalを観測 |
|---|---:|---:|
| peaklog | 72s | 9s |
| peaklinear | 71s | 9s |
| rmsiir | 8s | 1s |
| rmswindow | 72s | 10s |
| gainlinear | 観測なし | 観測なし |
| decoupled | 72s | 9s |

観測間隔は1秒であり、表の時刻は最初の観測時刻。gradual underflowでは120秒後も小さい値が残った。FTZ+DAZを有効にした同じ16条件では、subnormalが観測されず、Compressor5方式のdetector/reductionが0へ到達した。

[Intelの説明](https://www.intel.com/content/www/us/en/docs/dpcpp-cpp-compiler/developer-guide-reference/2023-2/set-the-ftz-and-daz-flags.html)では、FTZは小さい結果を0へ、DAZはsubnormal入力を0として扱う。研究用guardはスレッドのMXCSRを保存して試験間で復元し、サンプルごとに変更しない。この状態調査は、今回のCPU測定値とは別の試験である。

## 通常値の丸め停滞

[[logs/assets/effects-2026-11-05/dynamics/results/silence/normal-rounding.png|alt=小入力の相対誤差]]

| 方式 | 120秒後gain | 次の小入力の最大相対差 | 振幅のdB差相当 |
|---|---:|---:|---:|
| f32 gainlinear | 0.999856948853 | 0.0143064% | -0.00124272dB |
| mixed box | 0.999814510345 | 0.0185522% | -0.00161157dB |
| mixed invbox | 0.999884188175 | 0.0115689% | -0.00100492dB |

これはsubnormalの残留ではない。`a*old + (1−a)*target`の更新量が通常値の丸め幅より小さくなると、目標へ到達する前に同じ値が繰り返される。FTZ+DAZの有無で同じ値となった。今回の振幅差は約0.001〜0.002dBと小さいが、完全なgain=1へ戻ることと数学上の漸近性を同一視できない。

Limiterの移動和だけをf64にしたmixed構成は、10分の大きいドリフトを抑える一方、包絡そのものはf32なのでこの小差が残る。[数値型・長時間比較](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Precision-Buffer-2026-11-05)と併せて型の選択材料とする。

## 再現

[固定方針](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence/PLAN.md.txt)、[試験CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence/main.rs)、[読み取り専用の状態抽出を加える生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence/prepare_sources.py)、[元source hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence/sources.json)、[全32条件・全121時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/silence-state.json)、[項目名・source/binary hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/silence/metadata.json)、[図表生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence/summarize.py)。

```sh
python3 silence/prepare_sources.py
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 silence/main.rs -o silence/state-check
silence/state-check > results/silence-state.json
python3 silence/summarize.py
```

固定元は[Comp f64](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/precision-buffer/compressor_f64.rs)、[Comp f32](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/precision-buffer/compressor_f32.rs)、[Limiter f64](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/precision-buffer/limiter_f64.rs)、[Limiter mixed](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/precision-buffer/limiter_mixed.rs)。処理式は同じで、状態抽出だけを追加した。

## 無音尾部のCPU比較

[DX09](Effects-Dynamics-Silence-Performance-2026-11-06)では、この120秒後の状態から始めてgradual underflowとFTZ+DAZの処理時間を比較した。
