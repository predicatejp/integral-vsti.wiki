# リバーブ: 3秒burn-inによる独立確認

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / 再測定

初回探索の結果を保存したまま、同じ実行ファイルを使い、各ケースに実時間3秒以上のburn-inを置いて再測定した。10ブロック、ブロック間5秒、各ブロック内の方式とケースの順序を無作為化する。初回と確認の測定値を混ぜず、それぞれの比較族内で対応t検定とHolm補正を行う。

図の区間は各ペアの差の95%信頼区間を参照側の平均で割った値であり、平均比そのものの信頼区間ではない。多重比較補正は表のp値へ適用する。有意差なしは同等性を意味しない。音響条件が異なる比較は、速度が低い側を品質で優れていると判定するものではない。

## RV01

[[assets/effects-2026-11-05/reverb/confirmation/RV01-confirmation.png|alt=RV01 original and 3-second confirmation]]

| 比較 | 前 平均±SD ns/frame | 後 平均±SD ns/frame | 差 平均±SD ns/frame | 差の95%CI | t (df=9) | 両側p | Holm p |
| --- | ---: | ---: | ---: | --- | ---: | ---: | ---: |
| comb4 → comb8 | 11.745 ± 0.144 | 18.237 ± 0.538 | +6.493 ± 0.492 | [+6.140, +6.845] | 41.716 | 1.303e-11 | 5.213e-11 |
| comb4 → fdn4_house | 11.745 ± 0.144 | 3.096 ± 0.018 | -8.649 ± 0.146 | [-8.754, -8.544] | -186.807 | 1.836e-17 | 1.836e-16 |
| comb4 → fdn4_hadamard | 11.745 ± 0.144 | 3.423 ± 0.049 | -8.322 ± 0.171 | [-8.445, -8.200] | -153.764 | 1.058e-16 | 8.464e-16 |
| comb4 → fdn8_house | 11.745 ± 0.144 | 8.539 ± 0.050 | -3.206 ± 0.127 | [-3.296, -3.115] | -80.079 | 3.739e-14 | 2.617e-13 |
| comb4 → fdn8_hadamard | 11.745 ± 0.144 | 9.208 ± 0.098 | -2.537 ± 0.157 | [-2.649, -2.424] | -51.098 | 2.114e-12 | 1.057e-11 |
| comb4 → fdn16_house | 11.745 ± 0.144 | 29.014 ± 0.746 | +17.269 ± 0.721 | [+16.753, +17.785] | 75.737 | 6.171e-14 | 3.702e-13 |
| comb4 → fdn16_hadamard | 11.745 ± 0.144 | 31.580 ± 0.407 | +19.835 ± 0.363 | [+19.575, +20.095] | 172.755 | 3.711e-17 | 3.34e-16 |
| fdn4_house → fdn4_hadamard | 3.096 ± 0.018 | 3.423 ± 0.049 | +0.327 ± 0.057 | [+0.286, +0.367] | 18.234 | 2.048e-08 | 6.121e-08 |
| fdn8_house → fdn8_hadamard | 8.539 ± 0.050 | 9.208 ± 0.098 | +0.669 ± 0.116 | [+0.586, +0.752] | 18.243 | 2.04e-08 | 6.121e-08 |
| fdn16_house → fdn16_hadamard | 29.014 ± 0.746 | 31.580 ± 0.407 | +2.566 ± 0.904 | [+1.919, +3.212] | 8.978 | 8.71e-06 | 8.71e-06 |

[全生値・中央値・範囲・順序・検定統計量](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/confirmation/RV01-performance.json)、[事前plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/confirmation/RV01-plan.json)

## RV04

[[assets/effects-2026-11-05/reverb/confirmation/RV04-confirmation.png|alt=RV04 original and 3-second confirmation]]

| 比較 | 前 平均±SD ns/frame | 後 平均±SD ns/frame | 差 平均±SD ns/frame | 差の95%CI | t (df=9) | 両側p | Holm p |
| --- | ---: | ---: | ---: | --- | ---: | ---: | ---: |
| generic_fixed → integer_fixed | 23.153 ± 0.098 | 13.501 ± 0.139 | -9.652 ± 0.159 | [-9.766, -9.538] | -191.840 | 1.445e-17 | 4.336e-17 |
| generic_mod → integer_mod | 23.188 ± 0.136 | 16.598 ± 0.151 | -6.589 ± 0.218 | [-6.745, -6.433] | -95.506 | 7.671e-15 | 1.534e-14 |
| integer_fixed → integer_mod | 13.501 ± 0.139 | 16.598 ± 0.151 | +3.097 ± 0.249 | [+2.919, +3.275] | 39.294 | 2.227e-11 | 2.227e-11 |

[全生値・中央値・範囲・順序・検定統計量](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/confirmation/RV04-performance.json)、[事前plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/confirmation/RV04-plan.json)

## 再現資料

- [初回と確認の集計・音声照合結果](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/confirmation/summary.json)
- [登録内容](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/confirmation/registration.json)
- [図・表生成スクリプト](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/confirmation/report_confirmation.py)
- 初回の実験ソースと音響データは各RVページの再現資料へ収録している。
