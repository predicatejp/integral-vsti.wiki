# Phaserの音響実験

[調査索引](Effects-2026-11-05) / [Phaser](Effects-Phaser-2026-11-05)

[Phaser索引](Effects-Phaser-2026-11-05) · [方式](Effects-Phaser-Methods-2026-11-05) · [比較](Effects-Phaser-Comparison-2026-11-05) · [参考資料](Effects-Phaser-References-2026-11-05)

## PH01: 固定時のノッチ・位相・帰還

課題は、多段化と帰還の音響的な役割を分けて示すことである。48 kHz、中心1 kHz、一次4/6/12段、Mix=0.5の振幅特性を描いた。DF1・Transposed・TPT・正規化Latticeのインパルスを131072サンプル生成し、独立した複素伝達関数と比較した。FFTは矩形窓、レベル補正なし。

一次4/6/12段では2/3/6個のノッチが生じる。Wet単体の群遅延は周波数に依存する。±0.7の帰還では振幅特性が変わり、極性によって強調位置も変わる。二次3段はQを独立に変えられ、一次6段と同じノッチ数でも幅と配置が異なる。

[[assets/effects-2026-11-05/eq_phaser/figures/phaser-fixed-response.png|alt=固定特性]]

## PH02: LFOと実現形式

課題は、固定時の等価性が時変の等価性を意味するかを確認することである。入力は振幅0.25の1 kHz正弦波。一次6段を2オクターブへ分散し、中心を80〜4000 Hzの対数軸上で掃引した。左右のLFO位相差は90度。48 kHzで8秒処理し、エネルギー比は最初の2秒を除いた6秒から、スペクトルは4〜8秒の4秒間に周期Hann窓を掛けて求めた。振幅は入力正弦波の0.25を基準とする。FFTの周波数間隔は0.25 Hzであり、0.1 HzのLFO成分を個別に分離する図ではない。

0.5 Hz・帰還なし・Wetのみの条件では、測定区間の出力/入力エネルギー比はDF1=1.00000928、Transposed=1.00000787、TPT=1.00000933、Lattice=1.00000000だった。いずれも変調サイドバンドを持つが、その振幅と短時間RMSは完全には一致しない。帰還0.7・LFO3 Hz・Mix0.5では共振と原音干渉も加わり、短時間の音量変化が大きくなる。

[[assets/effects-2026-11-05/eq_phaser/figures/phaser-lfo-realizations.png|alt=LFO時のスペクトルとRMS]]

## PH03: 入力停止後の係数急変

課題は、蓄積した内部状態がパラメーター変更でどのように出力されるかを調べることである。1 kHz正弦波を250 ms入力した後、入力を0にした。同時に中心を80/4000 Hzへ25 msごとに交互変更した。これは通常LFOより厳しい診断条件である。

帰還なし・Wetのみで、入力開始から残響終了までの出力/入力エネルギー比はDF1=1.03933、Transposed=1.03422、TPT=1.03955、正規化Lattice=1.00000000。Latticeの保存則は係数が変わっても成立するが、他形式では内部状態の尺度が係数とともに変わる。この差は静的周波数応答だけでは表せない。エネルギー保存を目的とする場合と、特定回路の変調音を再現する場合では評価の優先度も変わる。

[[assets/effects-2026-11-05/eq_phaser/figures/phaser-tail-transients.png|alt=入力停止後の応答]]

## 元データ

[固定特性JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/phaser-static.json) · [固定インパルスNPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/phaser-static.npz) · [時変JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/phaser-ltv.json) · [時変波形・スペクトルNPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/phaser-ltv.npz)
