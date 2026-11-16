# RV17: 完成した入力ブロックと畳み込みの追加遅延

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Reverb](Effects-Reverb-2026-11-05) / RV17

サンプルを逐次受け取る入口ではP sampleの出力シフトが生じる。同じFFT・IR・積和でも、callback全入力を利用して整合したpartitionの結果を現在の出力位置へ書けば、このシフトを0にできる。

## 条件

左右異なる2 IR、別FFT、P=64/256、IR=1024/96000、host B=256、48 kHz・f64。current-block入口はfill=0かつ入力長がPの整数倍を要求する。出力はcallback処理が完了した時点で利用可能になるため、0 sampleはホストや機器の待ち時間を0とする意味ではない。

## 音声・境界の確認

44.1/48/96 kHz、program／左右別impulse、P/2P/3P chunkの108条件で、stream出力をP sample揃えた後の全出力がbit一致した。SciPyの左右別畳み込みとIR末尾を含む24条件の最大絶対差は3.33067e-16。状態量は両方式で同じ。

[[logs/assets/effects-2026-11-05/reverb/rv17/schedule-waveform.png|alt=Signal alignment of stream and current-block convolution]]

## CPUと追加遅延

同じ新binaryの8条件を10ブロックで無作為化し、各ケース3秒以上のwall burn-in、準備2秒＋測定4秒分、5秒cooldown。4対応比較にHolm補正。左図は平均±SD、右図は対応差の個別95%CIをstream平均で割ったもの。

[[logs/assets/effects-2026-11-05/reverb/rv17/schedule-cost.png|alt=Convolution scheduling cost and paired differences]]

| P / IR長 | stream平均±SD ns/frame | current平均±SD ns/frame | 差% | 対応差95%CI ns/frame | t(9) | Holm p | 所有B | 遅延 stream→current |
| --- | ---: | ---: | ---: | --- | ---: | ---: | ---: | ---: |
| 64_1024 | 59.454242 ± 0.357123 | 58.756096 ± 0.389318 | -1.174 | [-0.980872, -0.415419] | -5.586 | 0.0013613 | 76128 | 64→0 |
| 64_96000 | 2531.342833 ± 18.476518 | 2526.824264 ± 12.829745 | -0.179 | [-20.464164, +11.427027] | -0.64104 | 1 | 6249568 | 64→0 |
| 256_1024 | 50.873227 ± 0.226765 | 50.135423 ± 0.629283 | -1.450 | [-1.131010, -0.344599] | -4.2447 | 0.0064781 | 103008 | 256→0 |
| 256_96000 | 626.790451 ± 4.756256 | 627.059222 ± 2.759501 | +0.043 | [-3.945148, +4.482690] | 0.14428 | 1 | 6205216 | 256→0 |

この結果はBがPの整数倍で境界整合した場合のスケジュール比較である。短い・不整合なcallbackへそのまま一般化せず、FFT分割とホストからの入力可用性を別々に評価する。

## 再現資料

- [全生値・統計・順序](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/plan.json)、[登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/registration.json)
- [実行条件・指紋・統計の独立監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/performance-audit.json)
- [全検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/validation.json)、[代表音声配列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/selected-waveforms.npz)
- [固定source/binary](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/manifest.json)、[再現archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/reproduction.tar.gz)
