# CPU測定のburn-in時間に対する感度

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [共通規約](Effects-Protocol-2026-11-05)

## 問い

探索測定に使った実時間10msのburn-inを100ms、3秒へ延ばすと、同じ処理の測定値が変わるか。DSPへ通す音声秒数とは分けて評価する。

9処理×3条件、10無作為化ブロック、ブロック間5秒。各条件は新しいプロセスで起動し、固定バイナリ・同じ入力・同じ2秒分の準備音声・4秒分の測定音声を使った。状態をresetしてから準備を通す。観測方法とFTZ/DAZの設定は各試作のものを維持し、同一ケース内だけを比較した。全270実行がそれぞれ指定したburn-in時間を満たすことを生値で確認した。

[[logs/assets/effects-2026-11-05/common/burnin-audit/figures/burnin-sensitivity.png|alt=Burn-in duration sensitivity with paired confidence intervals]]

| 処理 | 10ms 平均±SD | 100ms 平均±SD | 3秒 平均±SD | 3秒/10msの差 | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: |
| delay | 1.267 ± 0.043 | 1.264 ± 0.033 | 1.264 ± 0.027 | -0.241% | 1 |
| chorus | 19.725 ± 0.119 | 19.697 ± 0.070 | 19.726 ± 0.097 | +0.005% | 1 |
| flanger | 7.500 ± 0.088 | 7.456 ± 0.067 | 7.459 ± 0.083 | -0.554% | 1 |
| eq | 5.202 ± 0.066 | 5.214 ± 0.068 | 5.155 ± 0.055 | -0.905% | 1 |
| phaser | 10.527 ± 0.057 | 10.503 ± 0.040 | 10.526 ± 0.064 | -0.014% | 1 |
| compressor | 16.031 ± 0.046 | 16.073 ± 0.223 | 16.011 ± 0.034 | -0.124% | 1 |
| limiter | 23.726 ± 0.211 | 23.675 ± 0.126 | 23.799 ± 0.265 | +0.305% | 1 |
| plate | 16.828 ± 0.228 | 16.595 ± 0.143 | 16.582 ± 0.094 | -1.464% | 0.2295 |
| convolution | 345.864 ± 1.169 | 345.999 ± 0.554 | 346.015 ± 0.844 | +0.044% | 1 |

単位はns/stereo-frame。18比較のHolm補正後に有意差は検出されなかった。ただし差がないことの証明ではない。Plateでは100ms/3秒が約1.4〜1.5%速い点推定となり、ケースごとの95%CIと補正後のp値は別に読む必要がある。ごく小さい改善を10msの測定だけから強く結論しない。

正常完了した初回24比較族は、別登録した3秒burn-inの確認測定でも評価した。[全比較の確認結果](Effects-Confirmation-2026-11-05)から、生値・差・信頼区間・分類の変化を参照できる。探索と確認の結果は混ぜて平均していない。

- [全生値・検定・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/burnin-audit/performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/burnin-audit/plan.json)、[固定バイナリ指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/burnin-audit/binary-sha256.json)
- [図生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/burnin-audit/report_burnin.py)
