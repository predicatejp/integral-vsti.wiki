# AFX4: EQの明示2lane FMAの精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：左右の積分器を連続配置し、同帯域の左右をpacked FMAで処理する。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `aec3a0f16d3ceee4225a43ac45642bfd10a186e2`。
Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化する。絶対波形差のRMSを−80dBFS（1e−4）と比較し、f64/f32とpeakを区別する。

44.1/48/96/192kHz、固定/20kHz端点/29サンプルごとの急速変更/連続Mid掃引/20Hz impulse-tailの5パターン、入力振幅1/128/1024/100000、Limiter On/Offの160条件。各条件2秒。

| Limiter | 条件数 | 最大f64 RMS | 最大f32 RMS | 最大f64 peak | 最大f32 peak | RMS不合格 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| false | 80 | 1.852133e-09 | 8.914755e-06 | 1.699664e-08 | 0.0078125 | 0 |
| true | 80 | 1.389613e-11 | 7.901539e-10 | 5.77155e-11 | 5.960464e-08 | 0 |

通常160条件に加え、入力振幅1e5→Compressor 3段（Ratio1、各Makeup+24dB）→EQ→Limiter→Masterという順序で、Master0/+12dBを含む80条件を比較した。全240条件で絶対RMSを満たした。最大f64 RMSは2.9817274e−5、最大f32 RMSは7.1318041e−5。
AFX4とAFX1の大振幅40条件を直接比較したところ、f64/f32の数値差は0だった。

![検証結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx4-precision/precision.svg)

既存の対象コンポーネント単体テスト3件が合格。

静的asm probeは`codegen-units=1`で生成し、命令数は性能測定とは区別する。`process_sample`本体の機械命令を、数字を含むmnemonicまで集計した。
基準 104 → 試作 69 命令。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx4-precision/measurements.csv)、[構成・source/binary hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx4-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx4-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx4-precision/eq-simd-audio.rs)。

再現する場合は基準commitを`baseline`へcheckoutし、そのコピーを`effects-eq-simd`へ置いてpatchを適用する。比較用ソースを両ディレクトリと同じ親へ保存し、次で実行する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma eq-simd-audio.rs -o check
./check > measurements.csv
```

[調査の索引](AVX2-FMA-2026-11-14)
