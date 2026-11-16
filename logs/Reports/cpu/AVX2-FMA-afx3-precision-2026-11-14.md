# AFX3: Filter FMAと後続Compressorの精度の精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：SVFの積和をFMAへ変更したとき、単体の微小差が後続処理で増幅されないか検査する。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `b0a76cb292d7a84fdd5fd5e719643a3cad981c0a`。
Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化する。絶対波形差のRMSを−80dBFS（1e−4）と比較し、f64/f32とpeakを区別する。


課題はステレオTPT SVFの積和依存列の短縮である。基準式の乗算・加減算をFMAへ変え、係数計算、履歴の配置と処理順序は維持した。

Filter単体では216条件（44.1/48/96kHz、6応答、固定/急速切替/連続掃引の4パターン、入力振幅0.25/1/100000）を比較し、全て絶対RMS 1e−4以内だった。

ただし後続にCompressorを置く実際の直列経路では、極小の正Kneeで丸め差が増幅される。単体Filterの差だけでは音源全体の精度保証にならない。

| 比較 | 最大f64 RMS | 最大f32 RMS | 判定 |
| --- | ---: | ---: | --- |
| Filter単体216条件 | 4.1242581e−9 | 3.4823262e−8 | 合格 |
| Filter→Compressor連続1秒 | 1.31529718e−4 | 1.31529713e−4 | 不合格 |

後者は1サンプルだけを使い回すproxyではなく、1秒の連続ステレオ正弦入力をFilterへ入れ、同じ固定ThresholdのCompressorへ全出力を逐次入力したRMSである。CompressorはRatio=4、Attack/Release=0ms、Knee=1e−200dB、Makeup=0dB、Mix=100%。詳細の応答種類・周波数・ThresholdはCSVの`filter-compressor`行に記録した。FTZ/DAZを有効化し、AVX2/FMAターゲットのRust release最適化で比較した。

目標−80dBFSに対して−77.62dBFSとなるため採用しない。既存Compressorの境界動作を変えてこの最適化を成立させる変更は加えない。

判定：精度不合格。誤差目標を無視した場合の速度比較として別枠で測定する。採用候補には混ぜない。


![検証結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx3-precision/precision.svg)

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx3-precision/measurements.csv)、[構成・source/binary hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx3-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx3-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx3-precision/filter-fma-audio.rs)。

再現する場合は基準commitを`baseline`へcheckoutし、そのコピーを`effects-filter-fma`へ置いてpatchを適用する。比較用ソースを両ディレクトリと同じ親へ保存し、次で実行する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma filter-fma-audio.rs -o check
./check > measurements.csv
```

[調査の索引](AVX2-FMA-2026-11-14)

標準41ケース×44.1/48/96kHzの123条件を固定main音声とblock256で比較した追加検証では、全条件の絶対RMSが1e−4未満だった。最大の左右別f64/f32 RMSは`4.8093290952436836e-11`。通常の標準条件の精度合格と、上記の極小Knee・高振幅ストレスでの誤差超過を区別する。[標準123条件の元データ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx3-precision/standard-audio.json)。
