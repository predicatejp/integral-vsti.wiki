# RV08: 遅延長に応じた減衰フィルタの設計

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV08

このページのCPU表・図は初回探索（実時間burn-in 10 ms以上）の記録。[同じ全条件を3秒burn-inで確認した結果](Effects-Reverb-Confirmation-2026-11-05#rv08)を別に保存している。

## 課題

FDNの帰還利得を遅延長に応じて設定するだけでは、高域の残響時間は揃わない。全線へ共通の1極LPFを置く方法と、遅延長ごとにLPFを設計する方法を比較し、設計値・実際の残響時間・CPUを分けて調べる。

## 計算

遅延線の長さをL、サンプルレートをfs、低域の目標T60をTl、高域の目標T60をThとする。帰還利得は `g = 10^(−3 L/(fs Tl))`。LPFは `H(z) = (1−p)/(1−p z⁻¹)` とする。参照周波数ωで必要なLPF振幅は `r = 10^(−3 Ldesign/fs × (1/Th−1/Tl))`。

`D = (1−r² cos ω)/(1−r²)` とおけば、安定側の極は `p = 1/(D + sqrt(D²−1))` となる。r=1ではp=0。共通方式はLdesignへ全線の平均長、個別方式は各線の長さを使う。各線を単独のループと見なしたT60は `−3L/(fs log10 |gH|)` である。この計算では減衰フィルタ自身の位相遅延を無視している。

周波数別のT60を合わせるために遅延長別の吸収フィルタを設計する考え方と、フィルタの振幅誤差がT60へ与える影響は [Schlecht & Habets (2017), Accurate Reverberation Time Control in Feedback Delay Networks](https://www.dafx17.eca.ed.ac.uk/papers/DAFx17_paper_11.pdf) を参照した。ここで比較する1極設計とその条件は本実験の設計値である。

## 音響条件と結果

48 kHz、4/8/16線、Householder/Hadamard、入力allpass 2段、DCTの直交した2列による入力。低域T60は0.8/2/4秒、高域8 kHzのT60はその1/4。左右同時単位インパルスから16秒の応答を生成し、36条件を比較した。T20は−5〜−25 dBの回帰を60 dBへ外挿する。オクターブ帯域と8 kHzの1/12オクターブ帯域は左chを測定した。

[[logs/assets/effects-2026-11-05/reverb/rv08/damping-design-and-measurement.png|alt=Designed loop decay and measured FDN decay]]

各線を単独で計算した8 kHzのT60は、個別方式で目標との差が1e−12秒未満になった。一方、FDN全体の1/12オクターブT20では、目標に対する絶対相対誤差の平均は共通方式7.56%、個別方式4.24%、最大値は20.70%と10.02%だった。全条件で個別方式の方が近くなる結果ではない。モードの励起、有限帯域の回帰、LPFの位相を含むネットワーク全体の減衰は、単一ループの振幅設計とは一致しない。

[[logs/assets/effects-2026-11-05/reverb/rv08/damping-anchor-errors.png|alt=Measured 8 kHz decay errors in 36 FDN cases]]

## 処理時間

比較元はRV05の共通スカラー係数、比較先は遅延長別配列。前者の減衰は6 kHzから設計した既存係数、後者は上記のT60設計であり、同じ音響応答の最適化比較ではない。両方ともサンプルごとのLPF演算式は `state += a × (input−state)`。係数設計は計時外。48 kHz、256 frame、準備2秒＋測定4秒分、10無作為化ブロック、5秒間隔、6比較へのHolm補正。

[[logs/assets/effects-2026-11-05/reverb/rv08/damping-coefficient-cost.png|alt=Scalar and per-delay damping processing cost]]

| 構成 | スカラー平均±SD ns/frame | 配列平均±SD ns/frame | 差% | 差の95%CI ns/frame | t (df=9) | Holm p |
| --- | ---: | ---: | ---: | --- | ---: | ---: |
| 4_house | 7.440 ± 0.191 | 7.541 ± 0.119 | +1.37 | [-0.025, +0.229] | 1.81 | 0.227 |
| 4_hadamard | 7.499 ± 0.078 | 7.736 ± 0.074 | +3.15 | [+0.154, +0.319] | 6.49 | 0.000566 |
| 8_house | 13.036 ± 0.135 | 13.393 ± 0.145 | +2.74 | [+0.190, +0.524] | 4.83 | 0.00374 |
| 8_hadamard | 13.749 ± 0.084 | 14.001 ± 0.102 | +1.83 | [+0.184, +0.320] | 8.37 | 9.26e-05 |
| 16_house | 27.885 ± 0.757 | 28.473 ± 0.659 | +2.11 | [-0.075, +1.251] | 2.01 | 0.227 |
| 16_hadamard | 32.013 ± 0.572 | 32.044 ± 0.337 | +0.10 | [-0.529, +0.592] | 0.13 | 0.902 |

この2実装の平均差はこの比較で約+0.1〜+3.2%。スカラー係数の共有はわずかに有利な条件があるが、減衰時間を周波数別・遅延長別に指定する自由度との交換条件になる。初期化時だけの係数設計時間は、このサンプル処理時間から評価しない。

## 再現資料

- [条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv08/conditions.json)、[係数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv08/coefficients.json)、[全音響指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv08/metrics.json)
- [孤立ループの周波数別T60](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv08/loop-decay-curves.npz)、[代表インパルス応答](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv08/selected-impulses.npz)
- [全生値・統計・実行順序](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv08/performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv08/performance-plan.json)、[分割・サンプルレート照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv08/validation.json)
- [実験ソース・環境・手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv08/reproduction.tar.gz)
