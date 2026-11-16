# RV01: comb/allpassとFDNの音響・処理負荷

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV01

このページのCPU表・図は初回探索（実時間burn-in 10 ms以上）の記録。[同じ全条件を3秒burn-inで確認した結果](Effects-Reverb-Confirmation-2026-11-05#rv01)を別に保存している。

## 問いと条件

残響の減衰時間を概ね揃えたとき、構造・次数・帰還行列が反射密度とCPU/状態メモリをどう変えるか。
48 kHz、f64ステレオ、256frame。低周波の目標T60=2秒、1極damping設定6 kHz。方式の数式と遅延長は[方式](Effects-Reverb-Methods-2026-11-05)。
性能は準備2秒+測定4秒の減衰和音/ノイズ、各実行10ms以上かつ全区間1周以上warm-up、10無作為化ブロック、ブロック間5秒。CPU0、全エージェントの重い処理を停止。Rust 1.99.1 / opt-level=3 / codegen-units=16、Intel Core i9-14900K。

## 音響特性

[[logs/assets/effects-2026-11-05/reverb/rv01/network-acoustics.png|alt=RV01 acoustic characteristics]]

6秒の同時左右unit impulseを解析。図左下はFFT 524288点・全IR矩形窓・1/6oct振幅二乗平均で、音量正規化をしていない。図右下はButterworth bandpass後の逆積分−5〜−25dBを直線回帰したT20の外挿値。NEDは20ms窓/5ms hop、Gaussian基準。

## 速度・状態メモリ

[[logs/assets/effects-2026-11-05/reverb/rv01/performance-tradeoffs.png|alt=RV01 performance tradeoffs]]

| 方式 | 平均ns/stereo-frame | SD | 48k単一コア時間比 | 状態KiB | NED初回0.9到達ms | 左右最大絶対相関 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| comb4 | 11.630 | 0.134 | 0.056% | 194.21 | 215 | 0.042 |
| comb8 | 18.380 | 0.182 | 0.088% | 348.46 | 110 | 0.048 |
| fdn4_house | 3.133 | 0.040 | 0.015% | 82.04 | 710 | 0.279 |
| fdn4_hadamard | 3.394 | 0.024 | 0.016% | 82.04 | 555 | 0.259 |
| fdn8_house | 8.530 | 0.087 | 0.041% | 158.70 | 380 | 0.222 |
| fdn8_hadamard | 9.218 | 0.109 | 0.044% | 158.70 | 365 | 0.052 |
| fdn16_house | 29.136 | 0.912 | 0.140% | 323.95 | 355 | 0.501 |
| fdn16_hadamard | 31.076 | 0.771 | 0.149% | 323.95 | 215 | 0.049 |

入出力copy基準は0.473 ns/frame。表はこの値を差し引かない。状態KiBは有効な処理器のstruct+所有heapで、共通入力/観測出力や計測器のenum格納領域を除く。CPU時間比は `ns/frame × 48000 / 10^9` の換算で、ホスト全体のCPU使用率ではない。

## 対応検定

事前登録の10比較を一つの族としてHolm補正。有意水準5%、両側、df=9。差は候補−基準、単位ns/frame。95%区間は比較ごとの区間。

| 基準 → 候補 | 平均差 | 差SD | 95%CI | t | p | Holm p |
| --- | ---: | ---: | --- | ---: | ---: | ---: |
| comb4 → comb8 | +6.751 | 0.169 | [+6.629, +6.872] | 125.968 | 6.36e-16 | 5.09e-15 |
| comb4 → fdn4_house | -8.497 | 0.144 | [-8.600, -8.395] | -187.241 | 1.8e-17 | 1.62e-16 |
| comb4 → fdn4_hadamard | -8.236 | 0.137 | [-8.334, -8.137] | -189.868 | 1.59e-17 | 1.59e-16 |
| comb4 → fdn8_house | -3.100 | 0.170 | [-3.222, -2.978] | -57.570 | 7.25e-13 | 3.62e-12 |
| comb4 → fdn8_hadamard | -2.412 | 0.183 | [-2.543, -2.282] | -41.743 | 1.3e-11 | 5.18e-11 |
| comb4 → fdn16_house | +17.506 | 0.850 | [+16.898, +18.114] | 65.150 | 2.39e-13 | 1.43e-12 |
| comb4 → fdn16_hadamard | +19.446 | 0.710 | [+18.939, +19.954] | 86.667 | 1.84e-14 | 1.29e-13 |
| fdn4_house → fdn4_hadamard | +0.262 | 0.049 | [+0.227, +0.297] | 16.862 | 4.07e-08 | 1.22e-07 |
| fdn8_house → fdn8_hadamard | +0.687 | 0.167 | [+0.568, +0.807] | 13.000 | 3.88e-07 | 7.77e-07 |
| fdn16_house → fdn16_hadamard | +1.940 | 0.535 | [+1.557, +2.323] | 11.463 | 1.14e-06 | 1.14e-06 |

## 比較から分かること

- 4本FDNは今回の試作で軽いが、NEDが0.9に初めて達するまで約555〜710msを要した。4comb+4allpassは約215ms。小さいFDNへ置き換えるだけでは、初期の拡散を同じに保てない。
- 同じ次数・遅延長ではHouseholderがHadamardより今回約6〜8%軽かった。一方、左右相関と反射密度は行列だけでなく入出力の符号列にも依存する。16本のHouseholderの相関0.501とHadamardの0.049を、方式固有の普遍的な広がりの差とは解釈しない。
- comb数を増やすと本実験の初期拡散は早くなった。FDNには入力diffuserを追加できるため、同じ初期拡散を目標とした追加構成が次の比較課題になる。
- 125〜500Hzの減衰は目標の約2秒、8kHzでは約0.62〜0.70秒になった。同じ6kHz設定は帰還フィルタの設定であり、全帯域の残響が2秒になる条件ではない。
- NEDの初回しきい値到達は単一窓の指標で、継続的な拡散や聴感の合格判定ではない。遅延長・入出力係数を変えた確認と、短い打音の聴取が比較を補う。

## 再現資料

- [全実測・順序・時刻・統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv01/performance.json)
- [固定した計測plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv01/performance-plan.json)
- [音響条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv01/conditions.json)、[音響指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv01/metrics.json)
- [再現ソース・環境・ビルド情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv01/reproduction.tar.gz)
- [全インパルス応答（f64、lossless NPZ）](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv01/impulses.npz)
