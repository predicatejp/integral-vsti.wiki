# AFX11: Filterの種類・段数の静的化の精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：出力選択と1段/2段をconst genericへ渡し、2段使用中のstateマスク書込みを省く。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `aecfa195b7ecff1b43b0090f28321f72e0f119c7`。
Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化。

44.1/48/96kHz、6応答、固定1kHz・20kHz/Q10・29sampleごとの端点変更・連続掃引・タイプ混在/不正入力/reset、振幅0.25/1/100000。270実行のうちタイプ遷移パターンは同じ設定を6回繰り返す。

270実行、16,929,000ステレオframe、bit不一致0、絶対RMS/peak差0。単体テスト10件合格。

![レート別比較量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx11-precision/precision.svg)

静的asm probeは`codegen-units=1`で生成し、命令数は性能測定とは区別する。基準 360 → 試作 442 命令。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx11-precision/measurements.csv)、[構成・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx11-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx11-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx11-precision/filter-static-audio.rs)。

再現時は基準commitを`baseline`へ、そのコピーを`effects-filter-static`へ置いてpatchを適用する。両ディレクトリと同じ親へ比較用ソースを配置する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma filter-static-audio.rs -o check
./check > measurements.csv
```

[調査の索引](AVX2-FMA-2026-11-14)
