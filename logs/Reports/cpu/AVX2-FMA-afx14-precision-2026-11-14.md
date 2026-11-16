# AFX14: Phaserラティス4出力のAVX2

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：各allpass段のwet左右と次state左右を4laneで同時計算し、乗算を削減する。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `483579b4f02358cad68b4846767792295423d4e6`。本体+19/−5行、State/依存追加0。FMAを使用しない。

44.1/48/96/192kHz、Center100/1000/4000Hz、Depth0/1200/2400cent、Feedback−0.95/0/+0.95の108条件。317sampleごとのCenter/Rate/Feedback/Mix変更、片側符号違い、reset、不正prepare後の処理継続を比較した。

10,262,700ステレオframeでbit不一致0。絶対RMS/peak差0。Phaserの既存5単体テストも合格。

![レート別比較量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx14-precision/precision.svg)

Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`、FTZ/DAZ有効。

静的asm probe（codegen-units=1）では、乗算29→21、shuffle5→21、全体111→120命令となった。compilerがaddsubを個別add/subへ展開し、pack/unpackの命令も残った。命令削減が明瞭ではないため、性能面の採用判断は保留する。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx14-precision/measurements.csv)、[条件・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx14-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx14-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx14-precision/phaser-four-audio.rs)。

再現時は基準commitを`baseline`へ、そのコピーを`effects-phaser-four`へ置いてpatchを適用する。両ディレクトリと同じ親へ比較用ソースを配置する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma phaser-four-audio.rs -o check
./check > measurements.csv
```

[調査の索引](AVX2-FMA-2026-11-14)
