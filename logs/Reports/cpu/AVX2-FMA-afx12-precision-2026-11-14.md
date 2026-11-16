# AFX12: Reverbのexact更新を組み合わせるの精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：cursor集約更新、warmupの冷経路分離、有界u32 counterを組み合わせる。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `f8159ab502fab078d7a86eb12d5c5e0e11da8f59`。
Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化。

44.1/48/96/192kHz、Size0.5/1/2、Damping500/6000/20000Hz、Decay0.1/10秒。prepare/reset/不正prepare後の履歴、設定変更とsample rate端点を含む。

72実行、6,841,800ステレオframe、bit不一致0、絶対RMS/peak差0。単体テスト4件合格。

![レート別比較量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx12-precision/precision.svg)

静的asm probeは`codegen-units=1`で生成し、命令数は性能測定とは区別する。基準 323 → 試作 255 命令。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx12-precision/measurements.csv)、[構成・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx12-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx12-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx12-precision/reverb-combined-audio.rs)。

再現時は基準commitを`baseline`へ、そのコピーを`effects-reverb-combined`へ置いてpatchを適用する。両ディレクトリと同じ親へ比較用ソースを配置する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma reverb-combined-audio.rs -o check
./check > measurements.csv
```

[調査の索引](AVX2-FMA-2026-11-14)
