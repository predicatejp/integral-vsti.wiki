# AFX5: Chorusの左右LFO更新の精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：遅延buffer処理から独立した左右LFO更新を分離し、2lane演算を生成する。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `6d1b81aae1ec79c74e94bbf4a7531bafdfb37b71`。
Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化する。絶対波形差のRMSを−80dBFS（1e−4）と比較し、f64/f32とpeakを区別する。

108条件、10,262,700ステレオframe、bit不一致0、最大絶対差0。
44.1/48/96/192kHz、Depth 0/2/10ms、Detune −0.1/0/+0.1、Feedback −0.95/0/+0.95。Depth/Rate/Time/Mix変更、reset、不正prepare後の継続を含む。


![検証結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx5-precision/precision.svg)

既存の対象コンポーネント単体テスト4件が合格。

静的asm probeは`codegen-units=1`で生成し、命令数は性能測定とは区別する。`process_sample`本体の機械命令を、数字を含むmnemonicまで集計した。
基準 122 → 試作 115 命令。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx5-precision/measurements.csv)、[構成・source/binary hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx5-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx5-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx5-precision/chorus-lfo-audio.rs)。

再現する場合は基準commitを`baseline`へcheckoutし、そのコピーを`effects-chorus-lfo`へ置いてpatchを適用する。比較用ソースを両ディレクトリと同じ親へ保存し、次で実行する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma chorus-lfo-audio.rs -o check
./check > measurements.csv
```

[調査の索引](AVX2-FMA-2026-11-14)
