# O14: 位相変調履歴と保持位相の同時更新

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

位相変調履歴の周期補正と、その後の保持位相更新で、同じ「位相＋増分」と周期境界比較が現れる。ADAAループで次の保持位相も更新し、二度目の更新ループを省く。Noise・通常波形は従来の更新を使う。比較元は`696e505`。

## 速度

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 37.211 ± 0.382 | 38.083 ± 0.455 | 0.872 ± 0.172 | +2.34% | 16.050 (9) | 1.878e-07 |
| saw-chords | 365.398 ± 3.359 | 370.781 ± 5.703 | 5.382 ± 4.011 | +1.47% | 4.243 (9) | 0.002163 |
| phase-mod-bell | 176.010 ± 1.633 | 195.881 ± 1.975 | 19.871 ± 0.820 | +11.29% | 76.612 (9) | 2.226e-13 |
| auto-phase-mod | 207.600 ± 2.155 | 227.865 ± 5.425 | 20.265 ± 4.455 | +9.76% | 14.386 (9) | 3.241e-07 |

[[logs/assets/optimization-12h-2026-11-04/O14-pm-phase-update/pm-phase-once.png|alt=速度比較]]

算術の重複削除は速度改善につながらず、PMの2ケースが有意に悪化した。この実装は採用しない。

## 精度

31テストが成功し、stress 4ケース×3レート×6秒は全サンプルの数値が一致した。

[全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O14-pm-phase-update/pm-phase-once.json)・[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O14-pm-phase-update/pm-phase-once.patch)・[stress精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O14-pm-phase-update/pm-phase-once-stress/audio.json)
