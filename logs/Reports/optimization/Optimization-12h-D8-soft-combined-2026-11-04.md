# Distortion: 線形表と通分の組合せ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

間隔1/256の線形tanh表と、一般差商を1回の除算へ通分する処理を組み合わせた。統合済み最適化の固定版`861639c`との20ブロック比較で、Softの3条件が2.72〜4.10%短縮した。標準19条件で有意な悪化は検出しなかった。

[[logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/performance.png|alt=処理時間]]

## 方法と変更量

[表方式の比較](Optimization-12h-D7-soft-tables-2026-11-04)から、区分線形波形を2回積分した3次F2を採用した。係数表は共有64KiBで、既存40KiBから24KiB増える。原始関数の読出しと積分値の履歴は従来どおり使用する。

ソート済み3点を`a≤b≤c`とし、`L=b−a, R=c−b, S=c−a`が十分大きい場合、ADAA2を

`2·[(Gc−Gb)·L − (Gb−Ga)·R] / (L·R·S)`

と評価する。`L,R≥0.001, |b|<8, S<1e90`を適用条件とし、近接点・漸近域には既存の安定な式を使う。[除算の実験](Optimization-12h-D6-division-simd-2026-11-04)で見つかった巨大な近接値の桁落ちを防ぐ条件も維持した。

DSPの`soft.rs`は39行追加・39行削除で、Stateは増やさない。生成スクリプトは5行追加・22行削除。生成値は1025行の3要素配列から2049個のtanh標本へ変わる。Soft用テストの許容差を1.6e−6とし、補間誤差と巨大な近接入力を検証した。

## 精度

44.1/48/96kHzで各6秒を生成し、時間・振幅の補正を行わず比較した。

[[logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/accuracy.png|alt=音声の最大差]]

| 条件群 | 比較数 | f64最大絶対差 | f32最大絶対差 |
|---|---:|---:|---:|
| 標準音色・オートメーション | 57 | 1.25847e−6 | 1.31130e−6 |
| 最大Voice・急速な設定変更等 | 12 | 3.74248e−5 | 3.81470e−5 |
| 同位相32Voice・Master +12dB | 18 | 0.000186948 | 0.000190735 |

87条件で0.001未満だった。500万組の単体3点入力では最大差1.46836e−6。最適化ビルドのDSPテスト93件が成功した。

[[logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/worst-waveform.png|alt=最大差の波形]]

## 速度

CPU0、48kHz、256sample、4秒分生成、20ブロック。各実行前10ms以上burn-in、ブロック間5秒cooldown、ケースと前後をブロック内で無作為化した。対応のある両側t検定、19条件でHolm補正α=0.05。図の区間は個別の対応差の95%信頼区間。

| ケース | 前 ns/sample | 後 ns/sample | 時間差 | Holm p |
|---|---:|---:|---:|---:|
| sine-mono | 23.0557 | 23.0431 | -0.055% | 1 |
| saw-bass | 45.5366 | 45.4965 | -0.088% | 1 |
| triangle-pluck | 78.5128 | 78.4132 | -0.127% | 1 |
| square-lead | 46.2379 | 46.3377 | +0.216% | 1 |
| saw-chords | 265.4875 | 265.6652 | +0.067% | 1 |
| slow-pad | 361.2323 | 362.2971 | +0.295% | 0.06364 |
| three-osc-keys | 245.8452 | 244.4262 | -0.577% | 0.02384 |
| phase-mod-bell | 150.9679 | 149.9540 | -0.672% | 0.009866 |
| soft-bass | 71.5401 | 69.5914 | -2.724% | 5.375e-07 |
| hard-lead | 58.6336 | 58.4086 | -0.384% | 1 |
| idle-pad | 2.6036 | 2.6173 | +0.525% | 1 |
| auto-cutoff | 278.7478 | 279.2143 | +0.167% | 1 |
| auto-resonance | 303.5680 | 302.2920 | -0.420% | 0.3111 |
| auto-drive | 520.0755 | 499.2263 | -4.009% | 2.592e-13 |
| auto-mix | 520.3289 | 499.0097 | -4.097% | 7.582e-19 |
| auto-pan | 306.7507 | 306.7833 | +0.011% | 1 |
| auto-volume | 294.0869 | 294.2053 | +0.040% | 1 |
| auto-width | 300.5140 | 299.5846 | -0.309% | 1 |
| auto-phase-mod | 174.6088 | 174.4666 | -0.081% | 1 |

Softを使用するsoft-bass、auto-drive、auto-mixの改善を主要な結果とする。three-osc-keysとphase-mod-bellにも有意な短縮が出たが、これらはDistortionを無効にしているため、Softの演算削減の直接効果としては数えない。

この組合せは候補として成立した。小振幅の直接多項式によって、表参照自体を省く案と比較して最終的な構成を選ぶ。

## 再現資料

- [全性能値・実行順序・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/performance.json)
- `27ecc45`からの[比較前ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/before-source-from-27ecc45.patch)と[比較後ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/after-source-from-27ecc45.patch)。別々の作業コピーへ適用して標準スイートを実行する。
- `861639c`からの[候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/candidate.patch)。生成スクリプトと説明の変更も含む。
- 音声結果: [標準](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/standard-audio.json)、[stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/stress-audio.json)、[同位相](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/coherent-audio.json)、[同位相試験コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/coherent-main.rs)
- [単体精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/combined-accuracy.log)、[最適化DSPテスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/combined-dsp-tests.log)

図は[plot.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D8-soft-combined/assets/distortion-soft-combined/plot.py)で再生成できる（NumPy・Matplotlib）。
