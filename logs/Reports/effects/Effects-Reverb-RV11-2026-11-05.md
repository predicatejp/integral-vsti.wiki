# RV11: 入力拡散と周波数着色を分ける

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV11

## 課題

RV05では入力allpassによって反射密度が早く高まった。ここでは、この変化が各入出力経路の振幅特性も平坦化するのか、左右を同時に励起したために見える変化なのかを分ける。

## 変わるものと変わらないもの

入力allpassを左右の前へ置く場合、2ch伝達関数は `H_D(z)=H_0(z) diag(AP_L(z),AP_R(z))` となる。固定allpassは振幅1なので、各入力→各出力の振幅は変わらない。時間方向の位相分散と反射密度は変わり得る。

左右へ同じ入力を与える場合、左出力は `(H_LL AP_L + H_LR AP_R) x` となる。左右で異なるallpassの相対位相によって合成時の打消しや強調が変わるため、単一経路とは異なる振幅の変化が生じる。この変化をネットワーク内の全モードの励起が均一になったこととは扱わない。

モードの励起分布と反射密度を別々に設計する比較軸は [Dal Santo et al. (2023)](https://www.dafx.de/paper-archive/2023/DAFx23_paper_32.pdf) も参照した。ここでのallpassの恒等式は上の線形伝達関数から直接得られる。

## 条件と結果

RV05と同じ4/8/16線、Householder/Hadamard、DCT入力、低域T60設定2秒、減衰6 kHz。入力allpass0段と4段を比較した。48 kHz、6秒のIR、左のみの単位インパルスと左右同時の単位インパルスを別々に与える。全応答へ矩形窓を使い、ゼロ埋めFFTで比較する。

単一経路の複素応答は、allpassなしの応答へallpassの解析式を掛けた結果と最大7.19e−9で一致した。20〜20,000 Hzかつ基準応答の最大振幅から−100 dB以上の点では、振幅比の最大差は1.05e−6 dB。有限長IRの切取りと浮動小数点誤差を含む値であり、全時間の線形系では振幅は不変である。単一入力の全出力エネルギー比も丸め誤差内で1になった。

[[logs/assets/effects-2026-11-05/reverb/rv11/single-path-versus-mono-magnitude.png|alt=Single-path magnitude identity and coherent-input interference]]

左右同時入力では、個々の周波数点における振幅比の絶対値の99パーセンタイルが約19.2〜19.6 dBになった。図は1/6オクターブ区間の中央値と10〜90パーセンタイルを示し、細かい打消しの移動と帯域全体のレベル変化を区別している。この局所的な比を音全体の音量差へ置き換えない。

[[logs/assets/effects-2026-11-05/reverb/rv11/density-versus-input-path.png|alt=Echo-density change for single and coherent inputs]]

| 構成 | 左のみAP0 / AP4: 最初のNED≥0.9 (ms) | 左右同時AP0 / AP4 (ms) | 単一路の最大振幅差 dB |
| --- | ---: | ---: | ---: |
| 4_house | 815 / 205 | 750 / 160 | 8.2e-07 |
| 4_hadamard | 750 / 210 | 755 / 185 | 3.25e-07 |
| 8_house | 495 / 130 | 340 / 120 | 1.05e-06 |
| 8_hadamard | 360 / 125 | 320 / 120 | 3.59e-07 |
| 16_house | 420 / 115 | 320 / 110 | 5.12e-07 |
| 16_hadamard | 215 / 115 | 195 / 110 | 2.14e-07 |

NEDは20 ms窓、5 ms間隔、ゼロ平均近似のRMS閾値とGaussianの期待割合による正規化。表は最初の閾値通過であり、その後ずっと同じ密度が続くことを意味しない。入力拡散は時間的な密度を変える手段として評価し、各経路のスペクトルの偏りは入出力係数や帰還構造など別の設計変数で評価する。処理時間の交換条件は[RV05](Effects-Reverb-RV05-2026-11-05)へ記録した。

## 再現資料

- [条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/conditions.json)、[全指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/metrics.json)、[NED経過](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/density-traces.npz)
- 周波数点ごとの振幅比: [4線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/spectral-ratios-n4.npz)、[8線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/spectral-ratios-n8.npz)、[16線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/spectral-ratios-n16.npz)
- 4線の全IR: [Householder](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/impulses-4_house.npz)、[Hadamard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/impulses-4_hadamard.npz)
- 8線の全IR: [Householder](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/impulses-8_house.npz)、[Hadamard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/impulses-8_hadamard.npz)
- 16線の全IR: [Householder](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/impulses-16_house.npz)、[Hadamard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/impulses-16_hadamard.npz)
- [実験ソース・図生成・環境・手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv11/reproduction.tar.gz)
