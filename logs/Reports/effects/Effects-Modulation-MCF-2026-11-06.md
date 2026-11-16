# DM20: modified coupled formの音声・性能比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [LFO比較](Effects-Modulation-LFO-2026-11-06)

2D rotationとmodified coupled form（MCF）を、同じChorus／Flangerの中で比較する。MCFの2回の更新は順序を持ち、2行目で更新済みのsを使う。

```
e = 2 sin(ω/2)
s' = s + e c
c' = c - e s'
```

式はJulius O. Smith, *Physical Audio Signal Processing*, [Digital Sinusoid Generators](https://dsprelated.com/freebooks/pasp/Digital_Sinusoid_Generators.html)のMCFで、x1をs、x2をcと表記したもの。以下の状態対応とRate変更時の変換は、同じ意図した位相を比較するための導出である。

## 状態の意味とRate変更

意図した位相をφとすると、`s=sinφ`、`c=cos(φ+ω/2)`。cはsと直交するcosφそのものではない。保存した`e`から`h=e/2`、`g=sqrt(1-h²)`を計算し、初期値を`s=sinφ, c=cosφ*g−sinφ*h`とする。

Rateを変える時は、旧座標から`cosφ=(c+s*h_old)/g_old`を復元して、`c_new=cosφ*g_new−s*h_new`とする。sは変更しない。古いcをそのまま使ってeだけ変更する方式とは、変更時の状態の意味が異なる。固定時の不変量は`(s²+c²+e*s*c)/(1-e²/4)`で、診断用の半径は`sqrt(s²+cosφ²)`で求める。通常の`sqrt(s²+c²)`ではMCFの楕円座標の変形まで振幅ドリフトと誤認する。

今回の音声・性能版はf64。eの生成にはsin、gにはsqrtを用いる。状態更新は2乗算と2加減算。Rate変更時の座標変換・sin・sqrtも、操作中のCPU測定へ含める。再正規化や位相リセットは行わない。

## 固定条件

DM18のEffect・入力・4点Lagrange/Farrow補間・測定入口をコピーし、LFOのみ変更した。2D rotation対MCF、Chorus2/4とFlanger、固定Rate／64sample境界のRate操作で12ジョブ・6比較。48kHz、stereo f64、256frame、2秒の音声準備＋4秒分の計時。3秒以上の実時間burn-in、10無作為化ブロック、5秒間隔、seed2026110620。CPU0で実行する。MXCSRは0x1f80を指定して終了時に復帰する。

Chorusは20±2ms、基準Rate0.7Hz、全体tap数2/4、tapごとのRate比1/.83/1.19/.67、位相k/K、帰還0。Flangerは2.5±2ms、Rate0.25Hz、帰還0.7。Mix=.5。Rate操作は4秒周期で基準値の0.5〜2倍を三角形状に動かし、絶対sample番号の64点境界で更新する。

検証は44.1/48/96kHzの3レート、3効果、固定／操作中、program／18kHz tone、2方式の72出力を生成する。10秒のうち先頭2秒を除く36差分を保存する。MCF自身も9レート・周波数組×固定／操作の18条件について10秒間の全sampleを補償和位相のsinと照合し、Rate変更直後のsのbit保持と、1/7/31/64/127/256/511点chunkの一致を確認する。

## 再現

調査ルートから `sh delay_modulation/lfo_mcf/build.sh`、`python3 delay_modulation/lfo_mcf/analyze.py` を実行する。性能測定は親の専用静粛区間で `python3 common/run_blocks.py delay_modulation/lfo_mcf/plan.json delay_modulation/lfo_mcf/results/performance.json` を実行する。

Rust実装・解析コードはYusuke Oda名義のAGPL-3.0-only。元DM18の指紋はsource-origins.jsonに保存する。

## 音声検証結果

全72出力・36差分で、2D rotationに対する最大絶対差は1.1234e-08、最大相対RMSは-160.49 dBだった。MCF自身と補償和位相からのsinの18条件比較は最大1.26898e-13。630個の分割条件で出力と状態が一致した。

[[logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/audio-error.png|alt=全36条件の音声誤差]]

[全音声指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/audio.json)、[波形窓](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/waveforms.npz)、[境界・位相検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/validation.jsonl)。

## CPU比較

| 条件 | 2D平均ns/stereo frame | MCF平均ns/stereo frame | 差% | 対応差95%CI (ns/stereo frame) | t(9) | Holm p |
| --- | ---: | ---: | ---: | --- | ---: | ---: |
| chorus2 / fixed | 15.0123 | 14.6932 | -2.13 | [-0.4205, -0.2178] | -7.1229 | 5.5273e-05 |
| chorus2 / moving | 15.3535 | 14.8944 | -2.99 | [-0.5291, -0.3892] | -14.849 | 4.9276e-07 |
| chorus4 / fixed | 27.3253 | 26.5592 | -2.80 | [-0.8539, -0.6784] | -19.747 | 5.0791e-08 |
| chorus4 / moving | 27.9560 | 26.9464 | -3.61 | [-1.0927, -0.9264] | -27.472 | 3.2655e-09 |
| flanger / fixed | 7.1398 | 6.9544 | -2.60 | [-0.2260, -0.1448] | -10.337 | 8.1433e-06 |
| flanger / moving | 7.5268 | 7.2922 | -3.12 | [-0.2957, -0.1736] | -8.6967 | 2.2585e-05 |

[[logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/performance.png|alt=平均CPUと対応差]]

[全120試行](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/performance.json)、[全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/statistics.md.txt)。区間は個別比較の95%信頼区間であり、Holm補正した同時区間ではない。MCFのRate変更時には座標変換を含む。表の差は同じ音響設定の実装比較であり、異なる更新頻度同士の差を改善率とは扱わない。

今回の6条件ではMCFが2.13〜3.61%短縮し、全6比較でHolm補正後p<0.05だった。両方式のLFO状態は1slotあたり32B、4slotで128B。LFO更新の乗算が4回から2回へ減っても、エフェクト全体の時間には遅延読み出し・補間・帰還が含まれる。

## 長時間・保存精度との関係

[MCFのf32／f64長時間比較](Effects-Modulation-LFO-MCF-Precision-2026-11-06)では、同じ18条件を1時間進めた。f64の最大半径誤差は約1.25×10⁻¹¹だった一方、f32はRate操作中の96kHz・基準0.1Hzで最大約4.5%の半径誤差が残った。固定係数の実数演算で不変量を保つことと、保存・演算をf32へ丸める長時間の結果は区別する。CPU比較は本ページのf64同士を使う。

## 保存資料

[固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/plan.json)、[凍結ソース指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/frozen-manifest.json)、[測定前の再現一式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/source-reproduction.tar.gz)、[完成版の再現一式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/reproduction.tar.gz)、[独立展開監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/reproduction-audit.json)。
[実行・統計の独立監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/parent-audit.json)、[親登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/dm20-registration.json)、[監査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_mcf/results/audit_dm20.py)。
