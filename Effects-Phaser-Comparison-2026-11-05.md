# Phaserの選択に使う比較

[調査索引](Effects-2026-11-05) / [Phaser](Effects-Phaser-2026-11-05)

[Phaser索引](Effects-Phaser-2026-11-05) · [方式](Effects-Phaser-Methods-2026-11-05) · [音響実験](Effects-Phaser-Experiments-2026-11-05)

| 選択肢 | 今回の結果から見える性質 | 判断時に分けること |
|---|---|---|
| 一次DF1 | 小さい式、固定6段14.40 ns/frame | 係数変化時にエネルギーを増減させ得る。 |
| 一次Transposed | 固定6段13.36 ns/frame、1状態/段 | 固定時の等価性はDF1と同じ時変応答を保証しない。 |
| 一次TPT | 回路状態に対応する積分器形式、19.54 ns/frame | 正規化Latticeのような任意係数のエネルギー保存とは異なる。 |
| 正規化Lattice | 固定6段13.26 ns/frame、直交状態更新 | エネルギー保存を保つ設計。係数生成には平方根も必要。 |
| 二次オールパス | Qを独立に変えられる。3段9.77 ns/frame | 一次6段と同じノッチ数でも音響特性は異なる。 |

## EQPH01: 係数生成を含むCPU比較

48 kHz、stereo、256frame、4秒分の入力、準備2秒、実時間burn-in10 ms以上。Intel i9-14900K CPU0、Rust1.99.1、generic x86-64。10ブロック内で全36条件を無作為化、5秒cooldown、seed511051。グラフは平均±標本SD。事前登録35比較に対応t検定とHolm補正を用いた。

| 形式 | 固定6段 | 6段LFO/毎sample係数設計 | 6段LFO/64sample保持 | 12段LFO/帰還0.7 |
|---|---:|---:|---:|---:|
| DF1 | 14.404 ns | 110.305 ns | 16.207 ns | 211.964 ns |
| Transposed | 13.361 ns | 110.149 ns | 14.954 ns | 211.202 ns |
| TPT | 19.545 ns | 119.719 ns | 21.170 ns | 230.734 ns |
| Lattice | 13.264 ns | 122.978 ns | 15.428 ns | 233.727 ns |
| 二次（3/6段） | 9.767 ns | 101.865 ns | 11.438 ns | 205.955 ns |

[[assets/effects-2026-11-05/eq_phaser/figures/phaser-performance.png|alt=Phaserの処理負荷]]

LFOは0.5 Hz、80〜4000 Hz、左右90度差、各段を2octへ分散、Mix0.5。二次形式は半分の段数・Q1とする。係数の周波数変換を計時に含み、LFO波形の生成は事前計算した。試作のsetterは段の周波数配置も更新ごとに換算するため、その共通費用も含む。

固定6段でLatticeはDF1より−1.1395 ns、p Holm=3.00e−5。毎sample係数設計では+12.6724 ns、p Holm=3.68e−11に変わる。フィルタ本体と係数更新は別の負荷である。64sample保持は軽いが音響差を伴うため、補間の方式も含めて選ぶ必要がある。

全形式とも試作では最大12段分を予約し、stereo処理器の所有メモリは928 B。これは形式ごとの理論最小量ではない。追加アルゴリズム遅延は0サンプルで、帰還ループの1サンプルとオールパスの周波数依存群遅延を別に評価する。bypass平均3.117 ns/frameは差し引いていない。

[全条件の統計表](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/EQPH01-statistics.md) · [生値・実行順・環境JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/EQPH01-performance.json) · [事前登録plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/EQPH01-plan.json)
