# O33: 最新統合版でフィルタの段数だけをキャッシュする

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

1段フィルタでは毎サンプル、2段目の左右4積分器へbitwise ANDを行い0を書き込む。2段フィルタでも同じ4値を全bitが1のマスクで読み書きする。段数は設定が変わるまで一定なので、直前の有効段数をu8で保持し、1段へ切り替えたときだけ2段目を消去する構成を評価した。

比較元は最新統合版608f731。以前のF5／F11の結果とは分けて扱う。Noneは既存の係数キャッシュを用いた初回だけのリセットを維持する。追加はactive_stagesの1 byteで、paddingを含めFilterは288→296 bytes、Voiceは3560→3568 bytes。src/filter.rsの差分は+10／−4行。

## 数値と履歴

50万回の比較で、全7タイプ、Hz／Q、44.1 kHz以上と不正なレート、+0／−0、subnormal、大入力、NaN／無限大、reset、タイプ変更を組み合わせた。出力のf64 to_bitsと、左右・2段の8積分器および4係数キャッシュを展開した36個のu64 wordが全て一致した。新しい段数値は比較対象から除いた。

120区間のシンセサイザー全Stateの既存フィールドも一致した。69標準/control条件と12急変・高負荷条件の最終音声は、f64／f32とも全サンプルの数値が一致した。110テストとClippyが成功した。

[差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O33-filter-stage-count-cache/filter-stage-cache.patch) / [50万回のFilter履歴比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O33-filter-stage-count-cache/filter-stage-cache-history.json) / [全DSP State](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O33-filter-stage-count-cache/filter-stage-cache-state.json) / [Stateサイズ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O33-filter-stage-count-cache/filter-stage-cache-size.json) / [69標準条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O33-filter-stage-count-cache/filter-stage-cache-standard/audio.json) / [12急変条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O33-filter-stage-count-cache/filter-stage-cache-stress/audio.json)


## 性能

Intel Core i9-14900K、CPU0固定、Rust 1.99.1、48 kHz・256 frames・4秒分生成。23ケース×10ブロックで変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。事前seed703619。対応のある両側t検定と23ケースのHolm補正。±は標準偏差。全測定を保持し、外れた値も除外しない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.117 ± 0.205 | 13.091 ± 0.178 | -0.027 ± 0.293 | -0.20% | -0.286 (9) | 1 |
| saw-bass | 35.515 ± 1.148 | 35.341 ± 0.189 | -0.174 ± 1.194 | -0.49% | -0.462 (9) | 1 |
| triangle-pluck | 56.279 ± 1.444 | 56.024 ± 0.657 | -0.255 ± 1.714 | -0.45% | -0.470 (9) | 1 |
| square-lead | 33.675 ± 0.063 | 33.669 ± 0.129 | -0.007 ± 0.169 | -0.02% | -0.124 (9) | 1 |
| saw-chords | 188.268 ± 0.524 | 187.569 ± 0.209 | -0.699 ± 0.459 | -0.37% | -4.818 (9) | 0.02089 |
| slow-pad | 281.176 ± 0.445 | 281.461 ± 0.399 | 0.285 ± 0.364 | +0.10% | 2.478 (9) | 0.5264 |
| three-osc-keys | 185.197 ± 0.718 | 184.897 ± 0.610 | -0.299 ± 0.756 | -0.16% | -1.252 (9) | 1 |
| phase-mod-bell | 83.276 ± 1.357 | 82.954 ± 0.551 | -0.322 ± 1.430 | -0.39% | -0.711 (9) | 1 |
| soft-bass | 42.961 ± 0.042 | 43.134 ± 0.160 | 0.172 ± 0.183 | +0.40% | 2.978 (9) | 0.2478 |
| hard-lead | 35.999 ± 0.165 | 35.818 ± 0.070 | -0.181 ± 0.175 | -0.50% | -3.273 (9) | 0.1664 |
| idle-pad | 0.970 ± 0.016 | 0.965 ± 0.007 | -0.005 ± 0.019 | -0.56% | -0.914 (9) | 1 |
| auto-cutoff | 220.483 ± 0.648 | 221.366 ± 0.440 | 0.883 ± 0.806 | +0.40% | 3.466 (9) | 0.1349 |
| auto-resonance | 238.367 ± 0.432 | 239.378 ± 0.597 | 1.011 ± 0.855 | +0.42% | 3.737 (9) | 0.09292 |
| auto-drive | 460.004 ± 2.184 | 461.989 ± 3.124 | 1.985 ± 2.993 | +0.43% | 2.097 (9) | 0.9158 |
| auto-mix | 457.860 ± 0.563 | 459.311 ± 0.704 | 1.451 ± 0.766 | +0.32% | 5.990 (9) | 0.004714 |
| auto-pan | 250.639 ± 4.163 | 251.152 ± 2.410 | 0.513 ± 5.371 | +0.20% | 0.302 (9) | 1 |
| auto-volume | 235.456 ± 1.334 | 235.924 ± 0.592 | 0.467 ± 1.306 | +0.20% | 1.132 (9) | 1 |
| auto-width | 241.865 ± 1.749 | 243.420 ± 4.311 | 1.555 ± 4.898 | +0.64% | 1.004 (9) | 1 |
| auto-phase-mod | 151.097 ± 0.454 | 152.388 ± 0.685 | 1.290 ± 0.881 | +0.85% | 4.631 (9) | 0.02592 |
| extra-auto-detune | 509.852 ± 5.342 | 512.390 ± 1.412 | 2.539 ± 4.905 | +0.50% | 1.637 (9) | 1 |
| extra-auto-amp-sustain | 374.614 ± 1.597 | 375.868 ± 1.012 | 1.254 ± 1.202 | +0.33% | 3.299 (9) | 0.1664 |
| extra-auto-osc-volume | 265.038 ± 1.802 | 265.253 ± 1.123 | 0.215 ± 2.277 | +0.08% | 0.298 (9) | 1 |
| extra-auto-osc-tune | 292.962 ± 1.852 | 293.893 ± 1.181 | 0.931 ± 1.945 | +0.32% | 1.514 (9) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O33-filter-stage-count-cache/filter-stage-cache.png|alt=フィルタ段数キャッシュの比較]]

chordsは0.37%有意に短縮した。一方、Mix自動化は0.32%、Mod自動化は0.85%有意に悪化した。残る20ケースでは差を検出しなかった。既存の書込みを条件付きに変えても全体の改善にはならず、追加Stateを必要とするこの構成は採用しない。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O33-filter-stage-count-cache/filter-stage-cache.json)
