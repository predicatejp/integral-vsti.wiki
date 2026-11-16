# O16: 保持位相更新のSSE2並列化

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

最大7個のユニゾン位相について、加算・1周期の折返しをSSE2の2要素演算で同時に行う。奇数個の最後の1要素は従来のスカラー演算を使う。命令セットは対応対象x86_64の標準SSE2とする。比較元は`696e505`。

## 速度

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 37.048 ± 0.144 | 38.496 ± 0.290 | 1.448 ± 0.254 | +3.91% | 17.991 (9) | 9.221e-08 |
| saw-chords | 364.669 ± 2.497 | 372.474 ± 2.055 | 7.805 ± 3.336 | +2.14% | 7.399 (9) | 8.211e-05 |
| slow-pad | 466.623 ± 2.318 | 474.658 ± 1.918 | 8.035 ± 3.037 | +1.72% | 8.367 (9) | 4.634e-05 |
| phase-mod-bell | 175.326 ± 0.916 | 177.383 ± 0.932 | 2.057 ± 1.483 | +1.17% | 4.385 (9) | 0.001758 |

[[logs/assets/optimization-12h-2026-11-04/O16-simd-phase/simd-phase.png|alt=速度比較]]

Sine単音は3.91%、Saw和音は2.14%、パッドは1.72%、PMベルは1.17%有意に悪化した。小さい配列の状態更新では、明示した2要素ループへの変更が速度改善につながらなかった。この候補は採用しない。

## 精度

31個のOscillatorテストが成功し、4測定ケースの音声指紋は完全一致した。

[全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O16-simd-phase/simd-phase.json)・[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O16-simd-phase/simd-phase.patch)
