# Envelope：毎サンプルのAHDSR再計算の省略

## 課題と候補

比較元は `27ecc45`。AHDSRは各Voiceの音量・カットオフ用に独立して進み、元の実装は入力が一定でも各サンプルで時間換算と3回の除算を行う。

- E1（逆数キャッシュ）：パラメーター更新時に段時間の逆数を保持し、毎サンプルの除算を乗算にする。
- E2（線形加算）：段境界・入力変更・ノート境界で元の数式により値を求め、同じ線形区間では値とサンプルカウンターだけを更新する。追加状態は増分と境界までのサンプル数の16バイト。

## 測定条件

標準19ケース、48 kHz、ホストバッファ256サンプル、各測定4秒分の音声生成。各ケースは最低10 msかつシナリオ1巡のburn-in後、2秒分の準備を含んだ状態から計測。10ブロック、ブロック間5秒、同一ブロック内の変更前後・ケース順を無作為化。CPU 0固定、計測は排他ロックで直列化。差を対応のある両側t検定にかけ、19ケースをHolm補正する。平均差の95%区間はケース単位で示し、同等性の判定には使わない。

CPU: `Intel(R) Core(TM) i9-14900K`。乱数seedはE1=`61041`、E2=`61042`。コンパイラー・実行順・各ブロックの全値・t値・p値・信頼区間はJSONに保存した。

[[assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-performance.png|alt=Envelope performance]]

| ケース | E1 時間差 | E1 Holm判定 | E2 時間差 | E2 Holm判定 |
|---|---:|---|---:|---|
| sine-mono | -6.58% | 有意短縮 | -18.49% | 有意短縮 |
| saw-bass | -5.75% | 有意短縮 | -11.31% | 有意短縮 |
| triangle-pluck | +0.69% | 差未検出 | -4.20% | 有意短縮 |
| square-lead | -3.70% | 有意短縮 | -8.14% | 有意短縮 |
| saw-chords | -0.77% | 差未検出 | -5.82% | 有意短縮 |
| slow-pad | +0.37% | 差未検出 | -5.87% | 有意短縮 |
| three-osc-keys | +0.98% | 有意悪化 | -5.69% | 有意短縮 |
| phase-mod-bell | -0.61% | 差未検出 | -4.92% | 有意短縮 |
| soft-bass | +0.40% | 差未検出 | -0.63% | 有意短縮 |
| hard-lead | +0.62% | 差未検出 | -1.34% | 有意短縮 |
| idle-pad | -1.66% | 差未検出 | -9.28% | 有意短縮 |
| auto-cutoff | -0.23% | 差未検出 | -3.98% | 有意短縮 |
| auto-resonance | -1.06% | 有意短縮 | -4.61% | 有意短縮 |
| auto-drive | +1.22% | 有意悪化 | +2.55% | 有意悪化 |
| auto-mix | +1.04% | 有意悪化 | +1.26% | 差未検出 |
| auto-pan | +0.24% | 差未検出 | -4.15% | 有意短縮 |
| auto-volume | -0.63% | 差未検出 | -3.82% | 有意短縮 |
| auto-width | -0.83% | 差未検出 | -3.49% | 有意短縮 |
| auto-phase-mod | +0.24% | 差未検出 | -3.95% | 有意短縮 |

## 精度と判断

E1は12秒×4シナリオ×44.1/48/96 kHzのEnvelope比較で最大絶対差4.14×10⁻¹⁵。単純な音色は3.7〜6.6%短縮する一方、three-osc-keys・auto-drive・auto-mixで約1%の有意悪化が出た。また極小時間の逆数が無限大になる場合と負のゼロに追加処理が必要となる。採用候補から除外した。

E2は同じEnvelope比較で最大絶対差1.67×10⁻¹³。標準19ケース×3レートの6秒比較では最大絶対差3.25×10⁻¹⁰（auto-drive）で、57条件すべて0.001未満だった。全99単体テストに成功した。

E2はsine-monoで18.49%、saw-bassで11.31%短縮し、17ケースで有意短縮した。一方auto-driveが2.55%有意悪化したため、この版をそのまま確定せず、後続候補と組み合わせた最終実装でも再判定する。

[[assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-audio/absolute-error.png|alt=E2 maximum error]]

[[assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-audio/worst-error.png|alt=E2 worst waveform difference]]

## 生データと再現資料

- [reciprocal-paired.json](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/E1-E2-envelope/reciprocal-paired.json)、[recurrence-paired.json](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-paired.json)：条件、全10ブロック、各ケースの前後・差の平均/標準偏差/中央値/範囲、t値、自由度、両側p値、Holm補正p値、95%区間、差の正規性・自己相関の診断。
- [reciprocal-error.csv](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/E1-E2-envelope/reciprocal-error.csv)、[recurrence-error.csv](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-error.csv)：Envelope単体の全精度条件。
- [recurrence-audio/audio.json](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-audio/audio.json)：全57条件の最大誤差・RMS誤差。
- [envelope-reproduction.tar.gz](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-reproduction.tar.gz)：比較用コード、候補差分、図生成コード。測定はリポジトリの `scripts/bench-standard.py` を使用。
