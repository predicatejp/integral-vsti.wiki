# AFX22: Filterの共用cacheと積分器の分離の検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：各Voiceで未使用の3個の係数cacheを保持するコストを省く。

積分器とlow/band/high生成をSvfStage、要求Hz/Q/rateの照合と係数準備をSvfCoefficientCacheへ分ける。各コンポーネントが専用Stateを所有する。単体Svfは両者を所有し、従来のcacheを保つ。Filterは4つのStageと1つのcacheを所有する。式・評価順とinline指定は維持する。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `87690ea88e58d329c2a3953877d6601977f4da81`。Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化。

44.1/48/96kHz、6応答、cutoff1kHz/Q=.707、20kHz/Q10、29sampleごとの20Hz/Q=.5と20kHz/Q10切替、連続掃引、タイプ混在・不正入力・reset、振幅.25/1/100000。タイプ混在パターンは同設定を6回繰り返す。

270実行、16,929,000ステレオframe、bit不一致0、絶対RMS/peak差0。単体テスト10件合格。

![レート別比較量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-precision/precision.svg)

単体Svfも45条件・2,821,500sample・3出力すべてbit一致。Filterは256→112B、単体Svfは64→64B。32Voiceで144×32=4608Bの固定領域を削減する。cgu1静的命令数はFilter360→360、Svf157→157。単体Svfの命令列は、ローカルjumpラベルとconstant poolラベルの関数番号を正規化すると同じになる。

性能比較は3短縮36差未検出2悪化。Chorus Padは+0.89ns、Chain Padは+1.00nsの有意悪化で、cache縮小単体の採用は保留する。

[単体Svf CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-precision/svf-measurements.csv)・[単体Svf比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-precision/filter-compact-svf.rs)。

静的命令数は1つのasm probeの比較であり、標準41ケースの処理時間とは区別する。速度の採否は標準41ケースの対応ブロック測定によって判断する。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-precision/measurements.csv)、[構成・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-precision/candidate.patch)、[比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-precision/filter-compact-audio.rs)、[asm probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-precision/filter-compact-asm.rs)。

再現時は基準commitを`baseline`へ、そのコピーを`effects-filter-compact`へ置いてpatchを適用する。両ディレクトリと同じ親へ比較用ソースを配置する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma filter-compact-audio.rs -o check
./check > measurements.csv
rustc --edition=2024 -C opt-level=3 -C codegen-units=1 -C target-feature=+avx2,+fma --crate-type lib --emit=asm filter-compact-asm.rs
```

[調査の索引](AVX2-FMA-2026-11-14)
