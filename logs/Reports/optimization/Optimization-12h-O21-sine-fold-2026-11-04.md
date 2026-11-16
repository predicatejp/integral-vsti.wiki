# O21: Sineの2階原始関数を半周期へ折り畳む

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

SineのADAA用2階原始関数は、一般の大きな帯域テーブルと同じ奇対称性を持つ。4096区間の全周期保存を半周期保存に変更し、読出し時に反射する。共有データは98,304バイト減少する。生成スクリプトと静的データを同時に更新した。比較元は`696e505`。

## 速度

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| phase-mod-bell | 174.933 ± 0.417 | 186.920 ± 0.418 | 11.987 ± 0.571 | +6.85% | 66.355 (9) | 4.05e-13 |
| auto-phase-mod | 207.504 ± 2.504 | 218.391 ± 5.023 | 10.887 ± 6.240 | +5.25% | 5.517 (9) | 0.0003717 |

[[logs/assets/optimization-12h-2026-11-04/O21-sine-fold/sine-fold.png|alt=速度比較]]

PMベルは6.85%、Mod連続変更は5.25%有意に遅くなった。現在の全周期表は小さく、メモリ削減より反射処理の追加コストが大きい。この案は採用しない。

## 精度

Oscillatorの31テストが成功。stress 4ケース×3レート×6秒の最終音声差は最大1.172×10⁻⁵だった。

[統計量・全試行](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O21-sine-fold/sine-fold.json)・[実測ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O21-sine-fold/sine-fold.patch)・[音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O21-sine-fold/sine-fold-stress/audio.json)
