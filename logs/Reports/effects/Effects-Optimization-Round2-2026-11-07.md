# 第2回候補と元draftの比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査概要](Effects-Optimization-2026-11-07) · [第2回の全統計](Effects-Optimization-Round2-Statistics-2026-11-07)

このページは、第2回の正式比較に投入した候補と、その比較結果を保存した記録である。元draftと425条件×20対応ブロックで比較し、残存する悪化を含めて記録した。この結果を受けて追加探索と候補の選び直しを行ったため、ここに示す候補は、新しい全体検証前の採用候補という位置付けである。最終的な採否は[調査概要](Effects-Optimization-2026-11-07)で示す。

同一ブロック内で新旧を対応付け、各ブロックの全実行順序を無作為化した。各実行は100 ms以上かつ最低1周のburn-in、ブロック間は5秒のクールタイムを設けた。各比較の両側対応t検定を一次判定とし、425比較全体へHolm補正を適用した。図の95%信頼区間はpointwiseで、Holm補正後の判定とは区別する。

## 第2回の比較結果

元draftに対する第2回候補を425条件×20対応ブロックで再測定した。Holm補正後は短縮183条件、差を検出せず222条件、増加20条件。音源全体とエフェクト単体を分けて示す。

| エフェクト | 単体固定On、元 → 第2回候補 ns/frame | 音源全体Saw chords On、元 → 第2回候補 ns/frame | 最悪誤差RMS比 |
| --- | ---: | ---: | ---: |
| [Delay](Effects-Optimization-Delay-2026-11-07) | 3.605 → 3.347 (-7.16%) | 190.876 → 190.166 (-0.37%) | -330.25 dB |
| [Reverb](Effects-Optimization-Reverb-2026-11-07) | 10.241 → 6.877 (-32.85%) | 197.908 → 195.624 (-1.15%) | -252.63 dB |
| [Chorus](Effects-Optimization-Chorus-2026-11-07) | 7.127 → 6.649 (-6.70%) | 192.978 → 192.255 (-0.37%) | -272.48 dB |
| [Flanger](Effects-Optimization-Flanger-2026-11-07) | 4.118 → 4.109 (-0.24%) | 190.848 → 190.880 (+0.02%) | -294.64 dB |
| [Phaser](Effects-Optimization-Phaser-2026-11-07) | 10.244 → 9.913 (-3.23%) | 197.671 → 197.449 (-0.11%) | -273.51 dB |
| [EQ](Effects-Optimization-EQ-2026-11-07) | 8.856 → 5.039 (-43.10%) | 197.213 → 193.571 (-1.85%) | -311.46 dB |
| [Compressor](Effects-Optimization-Compressor-2026-11-07) | 16.301 → 12.004 (-26.36%) | 205.075 → 199.737 (-2.60%) | -312.92 dB |
| [Limiter](Effects-Optimization-Limiter-2026-11-07) | 7.956 → 7.140 (-10.25%) | 199.727 → 195.675 (-2.03%) | -276.11 dB |

![Round 2 component costs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/unit-fixed.png)

![Round 2 standard On cases](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/standard-on-heatmap.png)

![Round 2 standard Off cases](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/standard-off-heatmap.png)

### 増加した全条件

| 条件 | 元 ns/frame | 第2回候補 ns/frame | 対応差 ns/frame | 変化率 | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: |
| `standard/delay/48000/off/phase-mod-bell` | 78.587 | 79.025 | +0.438 | +0.56% | 4.71e-06 |
| `standard/delay/48000/off/auto-drive` | 458.658 | 461.168 | +2.510 | +0.55% | 0.0143 |
| `standard/delay/48000/off/auto-phase-mod` | 156.984 | 158.582 | +1.598 | +1.02% | 0.00263 |
| `standard/delay/48000/on/auto-mix` | 461.189 | 462.969 | +1.780 | +0.39% | 0.000544 |
| `standard/delay/48000/fx/auto-feedback` | 244.868 | 247.422 | +2.554 | +1.04% | 0.000883 |
| `standard/delay/48000/fx/auto-mix` | 245.664 | 248.136 | +2.472 | +1.01% | 3.22e-06 |
| `standard/delay/96000/fx/auto-feedback` | 244.591 | 247.686 | +3.095 | +1.27% | 1.83e-07 |
| `standard/delay/96000/fx/auto-mix` | 246.221 | 248.887 | +2.666 | +1.08% | 3.17e-09 |
| `standard/reverb/48000/off/sine-mono` | 13.048 | 13.944 | +0.896 | +6.87% | 8.53e-08 |
| `standard/reverb/48000/off/square-lead` | 33.279 | 33.445 | +0.166 | +0.50% | 3.48e-05 |
| `standard/reverb/48000/off/slow-pad` | 280.888 | 281.828 | +0.940 | +0.33% | 2.89e-06 |
| `standard/chorus/48000/off/sine-mono` | 13.186 | 14.374 | +1.188 | +9.01% | 7.01e-07 |
| `standard/chorus/48000/off/hard-lead` | 36.250 | 36.337 | +0.087 | +0.24% | 0.0177 |
| `standard/chorus/48000/on/sine-mono` | 18.581 | 18.936 | +0.355 | +1.91% | 0.0202 |
| `standard/flanger/48000/off/phase-mod-bell` | 77.903 | 78.221 | +0.318 | +0.41% | 0.0169 |
| `standard/flanger/44100/on/phase-mod-bell` | 81.650 | 82.269 | +0.620 | +0.76% | 0.0321 |
| `standard/phaser/48000/on/auto-phase-mod` | 159.413 | 161.304 | +1.891 | +1.19% | 2.92e-09 |
| `standard/eq/48000/off/auto-width` | 241.372 | 245.810 | +4.438 | +1.84% | 0.0234 |
| `standard/limiter/48000/off/sine-mono` | 19.167 | 20.869 | +1.702 | +8.88% | 5.77e-06 |
| `standard/limiter/48000/on/sine-mono` | 19.469 | 20.960 | +1.491 | +7.66% | 1.12e-12 |

[第2回の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/formal/measurements.csv) · [実行順序と計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/formal/plan.json) · [音声照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/audio-audit.json)

## 感度分析と独立照合

一次の対応t検定＋Holm補正は短縮183・差未検出222・増加20条件、符号反転の感度分析＋Holm補正は短縮191・差未検出212・増加22条件だった。両判定で分類が異なる20条件を残し、一次判定を維持する。有意差を検出しないことは同等性の証明とはしない。

[独立レビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/round2-independent-review.md.txt) · [独立再計算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/round2-independent-statistics.json) · [感度分析](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/formal/permutation-sensitivity.json)

## エフェクト別の全条件図

各図は第2回候補と元draftの比較を示す。単体、音源全体、Off、パラメータ操作を分けて読む。

| エフェクト | 第2回の図 |
| --- | --- |
| Delay | [全条件の比較図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/delay-cases.png) |
| Reverb | [全条件の比較図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/reverb-cases.png) |
| Chorus | [全条件の比較図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/chorus-cases.png) |
| Flanger | [全条件の比較図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/flanger-cases.png) |
| Phaser | [全条件の比較図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/phaser-cases.png) |
| EQ | [全条件の比較図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/eq-cases.png) |
| Compressor | [全条件の比較図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/compressor-cases.png) |
| Limiter | [全条件の比較図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/figures/limiter-cases.png) |
