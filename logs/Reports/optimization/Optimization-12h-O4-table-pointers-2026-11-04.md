# O4: 通常波形テーブルの参照を保持

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

帯域別波形は周波数が変わった時点でテーブル番号を選んでいるが、各サンプルで波形種別からテーブル配列を探し、番号で再び要素を引いていた。選択時に2つのテーブルへの静的参照を保持し、サンプル生成では直接参照する。テーブルの値・補間式・混合式は同じ。変更量は15行追加・10行削除、コミット`ecfb02d`。

## 速度

比較元は`696e505`（基準`27ecc45`へ消音状態更新APIを追加）。Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後の実行を無作為化し、各実行10ms以上のburn-in、ブロック間5秒。対応のある両側t検定と19ケースのHolm補正（有意水準0.05）を使った。表の±は標準偏差。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 変化率 | t | Holm p |
|---|---:|---:|---:|---:|---:|
| sine-mono | 37.129 ± 0.420 | 36.056 ± 0.272 | -2.89% | -7.163 | 0.0006877 |
| saw-bass | 61.959 ± 0.517 | 60.834 ± 0.644 | -1.82% | -4.979 | 0.00836 |
| triangle-pluck | 113.587 ± 0.909 | 111.817 ± 1.956 | -1.56% | -3.064 | 0.09436 |
| square-lead | 61.332 ± 0.392 | 59.977 ± 0.254 | -2.21% | -10.682 | 3.503e-05 |
| saw-chords | 366.866 ± 12.389 | 357.971 ± 2.848 | -2.42% | -2.904 | 0.105 |
| slow-pad | 465.023 ± 1.209 | 457.884 ± 2.809 | -1.54% | -7.063 | 0.0007081 |
| three-osc-keys | 304.223 ± 1.568 | 294.511 ± 0.669 | -3.19% | -18.501 | 3.425e-07 |
| phase-mod-bell | 174.824 ± 0.459 | 174.189 ± 1.385 | -0.36% | -1.615 | 0.4224 |
| soft-bass | 87.481 ± 2.408 | 85.705 ± 0.654 | -2.03% | -2.228 | 0.2116 |
| hard-lead | 72.184 ± 0.558 | 71.706 ± 0.796 | -0.66% | -1.611 | 0.4224 |
| idle-pad | 140.385 ± 1.119 | 136.122 ± 1.260 | -3.04% | -8.772 | 0.0001684 |
| auto-cutoff | 377.375 ± 0.932 | 371.127 ± 1.859 | -1.66% | -12.634 | 8.929e-06 |
| auto-resonance | 417.933 ± 2.185 | 414.304 ± 3.053 | -0.87% | -3.586 | 0.05287 |
| auto-drive | 602.829 ± 1.063 | 599.684 ± 3.449 | -0.52% | -2.814 | 0.105 |
| auto-mix | 603.578 ± 2.136 | 597.431 ± 1.615 | -1.02% | -8.279 | 0.0002523 |
| auto-pan | 411.041 ± 3.990 | 402.997 ± 2.555 | -1.96% | -7.249 | 0.0006748 |
| auto-volume | 390.963 ± 3.158 | 383.245 ± 3.432 | -1.97% | -4.494 | 0.01502 |
| auto-width | 403.341 ± 1.660 | 398.615 ± 4.314 | -1.17% | -3.398 | 0.06321 |
| auto-phase-mod | 206.736 ± 2.576 | 207.491 ± 1.608 | +0.37% | 0.658 | 0.5268 |

[[logs/assets/optimization-12h-2026-11-04/O4-table-pointers/table-pointers-full.png|alt=標準19ケースの速度差]]

19ケース中10ケースで有意な短縮を検出し、有意な悪化はなかった。短縮幅は通常約1〜3%。

## 精度と結論

標準19ケース×3レート×6秒でも全サンプルの数値が一致した。測定音声の指紋・ピーク・RMSも全ケース一致。32 Voice・7 Unison・高いMaster/Gain・毎サンプルのパラメータ変更などを含む4 stressケース×3レート×6秒でも、最終出力の全サンプルの数値が一致した。発振器の31テストは成功した。

[[logs/assets/optimization-12h-2026-11-04/O4-table-pointers/table-pointers-stress/absolute-error.png|alt=stressの最大絶対サンプル誤差]]

採用候補。処理式を変えず、既に判明している参照先を再検索する処理を省ける。

[全統計量・実行順序](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O4-table-pointers/table-pointers-full.json)・[stress精度測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O4-table-pointers/table-pointers-stress/audio.json)・[候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O4-table-pointers/table-pointers.patch)
