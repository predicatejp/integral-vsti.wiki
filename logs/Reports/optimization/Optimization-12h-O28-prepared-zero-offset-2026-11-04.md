# O28: 準備済みの非変調経路で位相オフセット計算を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と方法

Voiceからの通常発音はModが無効ならphase_modulationも0になる。しかし公開Oscillatorの任意オフセットを扱うため、通常読出し経路には整数周期の抽出と0判定が残っている。公開入口の動作を維持し、Voice専用の準備済み入口で非変調時のoffsetを0へ限定した。既存本体を共通helperへ分け、局所的なOscillatorInputのコピーへ0を設定する。追加のconst引数やStateは使わない。20行追加・2行削除。

## 命令列と性能

Voiceの系列関数の静的命令数は1,868から1,622へ減り、cvttsd2siは28から14、cvtsi2sdは63から35へ減った。memcpy関数は呼び出さないが、局所Inputの一部をstackへstoreし、そのアドレスを帯域波形・ADAA関数へ渡す命令は残った。静的命令数の減少は実行時間の短縮を保証しない。

比較元cbdd7d2、Intel Core i9-14900K、CPU0固定、Rust 1.99.1、48 kHz・256 frames・4秒分生成。10ブロックで変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。対応のある両側t検定と全19ケースのHolm補正。±は標準偏差。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.907 ± 0.343 | 14.686 ± 0.263 | 0.779 ± 0.434 | +5.60% | 5.680 (9) | 0.00302 |
| saw-bass | 31.145 ± 0.321 | 34.048 ± 0.706 | 2.903 ± 0.418 | +9.32% | 21.976 (9) | 5.925e-08 |
| triangle-pluck | 52.889 ± 0.524 | 57.164 ± 0.626 | 4.275 ± 0.902 | +8.08% | 14.986 (9) | 1.593e-06 |
| square-lead | 32.458 ± 0.509 | 33.907 ± 0.293 | 1.449 ± 0.447 | +4.46% | 10.237 (9) | 3.237e-05 |
| saw-chords | 181.948 ± 1.587 | 197.783 ± 0.760 | 15.836 ± 0.998 | +8.70% | 50.200 (9) | 4.709e-11 |
| slow-pad | 270.523 ± 0.521 | 285.841 ± 1.048 | 15.318 ± 1.079 | +5.66% | 44.891 (9) | 1.216e-10 |
| three-osc-keys | 178.753 ± 2.399 | 187.581 ± 0.613 | 8.828 ± 1.975 | +4.94% | 14.132 (9) | 2.27e-06 |
| phase-mod-bell | 104.216 ± 0.637 | 110.206 ± 0.783 | 5.989 ± 0.639 | +5.75% | 29.660 (9) | 4.674e-09 |
| soft-bass | 40.734 ± 0.432 | 43.351 ± 0.225 | 2.617 ± 0.279 | +6.42% | 29.644 (9) | 4.674e-09 |
| hard-lead | 38.057 ± 0.489 | 39.826 ± 0.585 | 1.769 ± 0.375 | +4.65% | 14.907 (9) | 1.593e-06 |
| idle-pad | 0.964 ± 0.006 | 0.967 ± 0.006 | 0.003 ± 0.009 | +0.30% | 0.986 (9) | 1 |
| auto-cutoff | 243.577 ± 1.160 | 244.386 ± 1.848 | 0.808 ± 1.712 | +0.33% | 1.493 (9) | 1 |
| auto-resonance | 261.690 ± 1.067 | 263.281 ± 5.037 | 1.591 ± 4.956 | +0.61% | 1.015 (9) | 1 |
| auto-drive | 483.285 ± 0.482 | 487.241 ± 2.613 | 3.956 ± 2.391 | +0.82% | 5.233 (9) | 0.004859 |
| auto-mix | 484.135 ± 2.673 | 487.957 ± 4.411 | 3.822 ± 5.384 | +0.79% | 2.245 (9) | 0.4115 |
| auto-pan | 273.007 ± 2.276 | 272.381 ± 0.635 | -0.626 ± 2.494 | -0.23% | -0.794 (9) | 1 |
| auto-volume | 259.609 ± 0.636 | 259.262 ± 0.993 | -0.347 ± 1.147 | -0.13% | -0.955 (9) | 1 |
| auto-width | 266.138 ± 0.800 | 267.129 ± 2.419 | 0.992 ± 2.431 | +0.37% | 1.290 (9) | 1 |
| auto-phase-mod | 156.226 ± 1.015 | 157.984 ± 5.261 | 1.758 ± 4.961 | +1.13% | 1.121 (9) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-zero-offset.png|alt=局所Inputコピー方式の速度]]

固定音色10ケースは4.46〜9.32%遅くなり、Drive自動化も0.82%悪化したため採用しない。局所コピーを消し、offsetだけを引数で渡す小さい構成を別候補とする。

109テスト・Clippyが成功し、57標準条件と9可変長条件の最終波形はf64/f32とも数値として全サンプル一致した。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-zero-offset.json) / [測定差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-zero-offset.patch) / [命令集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-zero-offset-asm.json) / [変更後の系列命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-zero-offset-after-series.asm) / [57条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-zero-offset-standard/audio.json) / [9境界条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-zero-offset-stress/audio.json)

## Inputコピーをoffset引数へ置き換える

構造体をコピーせず、offsetだけをf64引数で既存の生成メソッドへ渡した。帯域波形への呼出しに局所Inputのstackアドレスを渡す処理は消えた。追加のconst引数・Stateは使わず、任意offsetを扱う公開入口も維持した。

同じcbdd7d2との19ケース×10ブロック比較を行った。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.867 ± 0.148 | 13.682 ± 0.357 | -0.185 ± 0.340 | -1.34% | -1.721 (9) | 1 |
| saw-bass | 31.147 ± 0.173 | 31.943 ± 0.218 | 0.796 ± 0.151 | +2.55% | 16.689 (9) | 7.123e-07 |
| triangle-pluck | 52.810 ± 0.437 | 53.732 ± 0.214 | 0.922 ± 0.384 | +1.75% | 7.598 (9) | 0.0004668 |
| square-lead | 32.254 ± 0.392 | 33.293 ± 0.163 | 1.039 ± 0.243 | +3.22% | 13.523 (9) | 4.149e-06 |
| saw-chords | 181.359 ± 0.386 | 184.607 ± 0.442 | 3.248 ± 0.456 | +1.79% | 22.545 (9) | 5.669e-08 |
| slow-pad | 270.516 ± 0.547 | 274.129 ± 0.611 | 3.613 ± 0.527 | +1.34% | 21.659 (9) | 7.635e-08 |
| three-osc-keys | 178.063 ± 0.482 | 179.043 ± 0.530 | 0.980 ± 0.468 | +0.55% | 6.622 (9) | 0.001259 |
| phase-mod-bell | 103.872 ± 0.375 | 104.904 ± 0.754 | 1.032 ± 0.739 | +0.99% | 4.416 (9) | 0.02018 |
| soft-bass | 40.830 ± 0.419 | 41.399 ± 0.332 | 0.569 ± 0.483 | +1.39% | 3.728 (9) | 0.05183 |
| hard-lead | 37.822 ± 0.107 | 38.965 ± 0.207 | 1.143 ± 0.125 | +3.02% | 28.840 (9) | 6.708e-09 |
| idle-pad | 0.970 ± 0.010 | 0.970 ± 0.008 | 0.001 ± 0.013 | +0.07% | 0.175 (9) | 1 |
| auto-cutoff | 245.462 ± 2.944 | 243.485 ± 1.747 | -1.977 ± 4.007 | -0.81% | -1.560 (9) | 1 |
| auto-resonance | 261.760 ± 1.459 | 261.723 ± 2.570 | -0.036 ± 2.737 | -0.01% | -0.042 (9) | 1 |
| auto-drive | 484.084 ± 0.635 | 482.904 ± 0.748 | -1.179 ± 1.116 | -0.24% | -3.342 (9) | 0.08629 |
| auto-mix | 482.923 ± 0.346 | 482.293 ± 1.746 | -0.630 ± 1.588 | -0.13% | -1.255 (9) | 1 |
| auto-pan | 274.357 ± 4.960 | 272.443 ± 1.981 | -1.914 ± 5.349 | -0.70% | -1.132 (9) | 1 |
| auto-volume | 259.699 ± 1.528 | 259.137 ± 0.922 | -0.563 ± 1.864 | -0.22% | -0.955 (9) | 1 |
| auto-width | 266.085 ± 1.278 | 266.671 ± 1.632 | 0.586 ± 1.823 | +0.22% | 1.017 (9) | 1 |
| auto-phase-mod | 156.407 ± 1.411 | 156.634 ± 0.576 | 0.227 ± 1.672 | +0.15% | 0.430 (9) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-offset-argument.png|alt=offset引数方式]]

有意な改善はなく、8ケースで0.55〜3.22%悪化したため採用しない。109テストとClippyが成功し、9可変長音声条件はf64/f32とも数値として全サンプル一致した。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-offset-argument.json) / [測定ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-offset-argument.patch) / [系列命令列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-offset-argument-after-series.asm) / [音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O28-prepared-zero-offset/prepared-offset-argument-stress/audio.json)
