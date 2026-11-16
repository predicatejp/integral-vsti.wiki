# RV05: FDNの入力配分と拡散段数

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV05

このページのCPU表・図は初回探索（実時間burn-in 10 ms以上）の記録。[同じ全条件を3秒burn-inで確認した結果](Effects-Reverb-Confirmation-2026-11-05#rv05)を別に保存している。

## 問い

遅延線の本数や帰還行列を変える以外に、入力の配分と入力allpassの段数で、初期の反射密度・左右相関・CPUをどこまで変えられるか。

## 条件

[RV01](Effects-Reverb-RV01-2026-11-05)と同じ遅延群、Householder/Hadamard帰還、2秒の低域RT60設定、6kHz相当の1極damping、固定出力行列を使う。左右入力ごとに0/2/4個のallpassを追加し、FDNへ送る。allpass係数0.7、48kHzの遅延長241/359/499/719、右は各13sample増、直上の素数へ丸めた。

入力行列の2列はどの構成も長さ1・相互直交とする。

- `original`: `b0=1/√N`、`b1=(−1)^i/√N`。同じ値の左右入力では半分の遅延線への直接入力が0になる。
- `rotate`: `(b0+b1)/√2`、`(b0−b1)/√2`。同じ値の左右入力は全遅延線へ同じ符号で入る。
- `dct`: `√(2/N) cos(π(i+0.5)k/N)`、k=1/2の2列。

これは具体的な3配分の比較である。入力列の直交性だけで、残響の音色・密度・ステレオ像が決まるわけではない。FDNの入出力行列と帰還行列の役割は[FDNTB (2020)](https://dafx.de/paper-archive/2020/proceedings/papers/DAFx2020_paper_53.pdf)の定式化に従う。

## 音響比較

4/8/16本×2帰還行列×3入力行列×3拡散段数の54条件。48kHz・6秒・左右同時の単位インパルス。NEDは左20ms窓/5ms hop、IACCは80〜1000ms内の±1ms最大絶対相関。energyは出力stereoの二乗和、dB表示の基準は1で、入力は左右各1のインパルス。

[[logs/assets/effects-2026-11-05/reverb/rv05/input-diffusion-tradeoffs.png|alt=FDN input matrix diffusion density and stereo metrics]]

[[logs/assets/effects-2026-11-05/reverb/rv05/density-growth.png|alt=FDN normalized echo density trajectories]]

- 8本/Householder/originalでは、NED最初≥0.9が380→190→110msとなった。入力allpassを加える費用と初期密度の交換を比較できる。
- 入力行列だけでもIACCは変わる。16本/Householder/拡散0ではoriginal0.501、rotate0.127、dct0.051。これは同じ帰還行列でも入力・出力の組合せが左右相関へ効く例になる。
- 拡散段数を増やすと本試験では密度の立ち上がりが早まったが、NED到達時刻だけを音質の点数にはしない。タンクのモード構造、帯域別の減衰、入力拡散を別の設計軸として扱う。
- 行列・段数ごとのenergy差も保存した。音量を合わせる補正はこの数値評価へ加えていない。

## 処理時間

入力行列をoriginalに固定した18条件を10無作為化ブロックで測定。48kHz/f64/stereo/256frame、準備2秒＋4秒分の音声。21比較へHolm補正。図の誤差棒は標本SD。

[[logs/assets/effects-2026-11-05/reverb/rv05/diffusion-performance.png|alt=FDN diffusion CPU tradeoffs]]

| 本数/行列 | AP0平均±SD | AP2平均±SD | AP4平均±SD |
| --- | ---: | ---: | ---: |
| 4/house | 3.417 ± 0.029 | 7.398 ± 0.181 | 9.703 ± 0.202 |
| 4/hadamard | 3.765 ± 0.052 | 7.616 ± 0.123 | 9.930 ± 0.348 |
| 8/house | 10.579 ± 0.093 | 13.034 ± 0.105 | 15.290 ± 0.114 |
| 8/hadamard | 11.240 ± 0.098 | 13.712 ± 0.110 | 15.981 ± 0.213 |
| 16/house | 25.223 ± 0.269 | 27.712 ± 0.882 | 33.922 ± 0.982 |
| 16/hadamard | 28.848 ± 0.591 | 31.923 ± 0.446 | 37.240 ± 0.758 |

単位はns/stereo-frame。入力を一般の2列係数として扱うこの試作内で比較した。RV01の符号を直接扱うループとは生成命令が異なるため、上記の同一試作内の測定で費用を評価する。

| 比較 | 対応差ns/frame | 差の95%CI | t | Holm p |
| --- | ---: | --- | ---: | ---: |
| 4_house_original_0 → 4_house_original_2 | +3.982 | [+3.865, +4.098] | 77.02 | 9.02e-13 |
| 4_house_original_0 → 4_house_original_4 | +6.287 | [+6.137, +6.437] | 94.80 | 1.56e-13 |
| 4_hadamard_original_0 → 4_hadamard_original_2 | +3.851 | [+3.744, +3.958] | 81.44 | 5.78e-13 |
| 4_hadamard_original_0 → 4_hadamard_original_4 | +6.165 | [+5.898, +6.432] | 52.21 | 2.44e-11 |
| 4_house_original_0 → 4_hadamard_original_0 | +0.349 | [+0.301, +0.396] | 16.53 | 3.39e-07 |
| 4_house_original_2 → 4_hadamard_original_2 | +0.218 | [+0.080, +0.356] | 3.58 | 0.0118 |
| 4_house_original_4 → 4_hadamard_original_4 | +0.227 | [-0.117, +0.572] | 1.49 | 0.17 |
| 8_house_original_0 → 8_house_original_2 | +2.455 | [+2.400, +2.511] | 99.54 | 1.06e-13 |
| 8_house_original_0 → 8_house_original_4 | +4.712 | [+4.608, +4.815] | 103.15 | 8.06e-14 |
| 8_hadamard_original_0 → 8_hadamard_original_2 | +2.472 | [+2.385, +2.558] | 64.82 | 3.99e-12 |
| 8_hadamard_original_0 → 8_hadamard_original_4 | +4.740 | [+4.575, +4.906] | 64.84 | 3.99e-12 |
| 8_house_original_0 → 8_hadamard_original_0 | +0.661 | [+0.580, +0.743] | 18.42 | 1.87e-07 |
| 8_house_original_2 → 8_hadamard_original_2 | +0.678 | [+0.614, +0.742] | 23.89 | 2.07e-08 |
| 8_house_original_4 → 8_hadamard_original_4 | +0.690 | [+0.561, +0.820] | 12.04 | 3.75e-06 |
| 16_house_original_0 → 16_house_original_2 | +2.489 | [+1.783, +3.195] | 7.98 | 9.07e-05 |
| 16_house_original_0 → 16_house_original_4 | +8.699 | [+8.029, +9.369] | 29.36 | 3.61e-09 |
| 16_hadamard_original_0 → 16_hadamard_original_2 | +3.075 | [+2.673, +3.477] | 17.29 | 2.62e-07 |
| 16_hadamard_original_0 → 16_hadamard_original_4 | +8.392 | [+7.796, +8.987] | 31.89 | 1.87e-09 |
| 16_house_original_0 → 16_hadamard_original_0 | +3.625 | [+3.176, +4.073] | 18.28 | 1.87e-07 |
| 16_house_original_2 → 16_hadamard_original_2 | +4.210 | [+3.521, +4.900] | 13.82 | 1.38e-06 |
| 16_house_original_4 → 16_hadamard_original_4 | +3.317 | [+2.206, +4.429] | 6.75 | 0.000251 |

## 照合・再現資料

44.1/48/96kHz・54構成、1/3/127/256/511frameの分割で全出力が一致した。初期化時に入力列の直交性を1e−12以内で検証。AP0/originalの6構成はRV01の6秒IRと数値差0だった。

- [実験条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/conditions.json)、[全54音響指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/metrics.json)、[密度曲線の数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/density-traces.npz)
- IR: [4本Householder](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/impulses-n4-house.npz)・[4本Hadamard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/impulses-n4-hadamard.npz)、[8本Householder](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/impulses-n8-house.npz)・[8本Hadamard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/impulses-n8-hadamard.npz)、[16本Householder](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/impulses-n16-house.npz)・[16本Hadamard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/impulses-n16-hadamard.npz)
- [全性能生値・統計・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/performance-plan.json)
- [分割照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/validation.json)、[RV01との一致](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/rv01-equivalence.json)、[実験ソースと手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv05/reproduction.tar.gz)
