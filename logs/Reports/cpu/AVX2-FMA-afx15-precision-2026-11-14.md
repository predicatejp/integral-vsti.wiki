# AFX15: Reverb系列内呼出しの削減

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：定常区間のloop内へ同じsample本体を展開し、sampleごとの呼出しと係数の再loadを省く。公開単sample入口はnoinline、private本体はalways inlineとし、Effectsの系列分岐から新しいprocess_samplesを使う。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `17b65139d0121e37510f0d7fcaaeb0d18b6a49f1`。本体+14/−3行、State/unsafe/依存追加0。

44.1/48/96/192kHz、区間長0/1/2/3/7/31/32/127/256でbaselineの単sample連続処理と比較。Size/Decay/Damping/Mix変更、reset、不正prepare後の状態を含む。

72条件、6,841,800ステレオframeでbit不一致0。絶対RMS/peak差0。既存単体テスト4件合格。

![レート別比較量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx15-precision/precision.svg)

Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`、FTZ/DAZ有効。

性能判定：不採用。3短縮37差未検出1悪化。狙ったReverbの2ケースには有意改善がなく、autoCompressorが約2ns悪化。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx15-precision/measurements.csv)、[条件・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx15-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx15-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx15-precision/reverb-series-audio.rs)。

再現時は基準commitを`baseline`へ、そのコピーを`effects-reverb-series`へ置いてpatchを適用する。両ディレクトリと同じ親へ比較用ソースを配置する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma reverb-series-audio.rs -o check
./check > measurements.csv
```

[調査の索引](AVX2-FMA-2026-11-14)
