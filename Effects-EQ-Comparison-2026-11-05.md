# EQの選択に使う比較

[調査索引](Effects-2026-11-05) / [EQ](Effects-EQ-2026-11-05)

[EQ索引](Effects-EQ-2026-11-05) · [方式](Effects-EQ-Methods-2026-11-05) · [音響実験](Effects-EQ-Experiments-2026-11-05)

| 選択肢 | 適する判断軸 | 今回明らかになった交換条件 |
|---|---|---|
| f64 DF1 | 入出力履歴が明瞭な小さいIIR | 固定3段9.40 ns/frame。DCのBell操作では過渡がほぼ出なかった。任意時変の安定性は別問題。 |
| f64 TDF2 | 状態の少なさと固定設定の処理費用 | 固定3段7.63 ns/frame。DF1より18.81%短縮。ただしBell操作でDCにも過渡が出た。 |
| f64 TPT SVF混合 | 連続操作・内部状態の性質・低域精度 | 固定3段9.94 ns/frame。DF1より5.75%増。操作時とf32低域精度の面では有利な結果。 |
| 線形位相FIR | 周波数によらない群遅延 | タップ数と遅延が必要。4097タップでも80 Hz/Q8の狭帯域形状には大きな誤差が残った。 |
| Nyquistゲイン指定IIR | 高域のBell形状をアナログ原型へ近づける | 位相線形化とは別の設計軸。同じ数値のQと同じ物理帯域幅を区別して比較する。 |

## EQPH01: CPUと所有メモリ

Intel Core i9-14900KのCPU0、Rust 1.99.1、generic x86-64、`opt-level=3`・`panic=abort`・`codegen-units=16`。48 kHz、stereo、256 frame、4秒分の音声を処理した。入力・出力は事前確保し、準備2秒、本測定前の実時間burn-inは10 ms以上。全36条件をブロック内で無作為に並べた10ブロック、ブロック間5秒、seed511051。図は平均±標本SD、検定は対応t検定と事前登録35比較全体のHolm補正。

| 形式 | 固定3段 | 固定6段 | 1 Bellを毎sample更新 | 係数64sample保持 | 3段の所有メモリ |
|---|---:|---:|---:|---:|---:|
| DF1 | 9.398 ns | 13.878 ns | 25.207 ns | 9.785 ns | 488 B |
| TDF2 | 7.631 ns | 12.354 ns | 25.576 ns | 8.283 ns | 392 B |
| SVF | 9.939 ns | 17.621 ns | 25.768 ns | 10.483 ns | 440 B |

更新時には周波数・ゲインからの係数計算を含む。LFO自体の生成は事前計算とした。64sample保持は同じ時間応答を保つ最適化ではない。IIR3形式の追加アルゴリズム遅延は0サンプル。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-performance.png|alt=EQの処理負荷]]

対称直接畳み込みFIRは257/1025/4097タップで97.676/361.116/1451.867 ns/frame、所有メモリ9344/36992/147584 B。これはFFT畳み込みの費用ではなく、対称FIRを直接計算した試作の費用である。bypassの平均は3.117 ns/frameで、各測定値から差し引いていない。

固定3段のTDF2対DF1は−1.7677 ns、対応差95%CI [−1.9482,−1.5872]、p Holm=5.52e−8。SVF対DF1は+0.5407 ns、p Holm=0.00410。毎sample更新のTDF2では1つの大きい観測値も保持され、中央値24.431 nsに対し平均25.576 nsとなった。DF1との差のp Holm=0.765であり、同等性を示す結果ではない。

[全条件の統計表](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/EQPH01-statistics.md) · [生値・実行順・環境JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/EQPH01-performance.json) · [事前登録plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/EQPH01-plan.json)
