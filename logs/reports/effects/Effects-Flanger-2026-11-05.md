# Flangerの方式比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

数msの遅延と原音を混ぜ、動くcomb特性を作る。Wetの極性・feedback・through-zeroのDry遅延・補間器を比較する。

- [方式・式・仮定](Effects-Flanger-Methods-2026-11-05)
- [共通補間の固定応答](Effects-Delay-Interpolation-Static-2026-11-05)
- [時間変化時の補間誤差](Effects-Delay-Interpolation-Varying-2026-11-05)
- [通常／through-zeroと補間のCPU比較](Effects-Delay-Performance-2026-11-05)
- [allpassの時変特性](Effects-Delay-Allpass-State-2026-11-05)
- [DM08：combの符号とthrough-zeroの聴取音源](Effects-Flanger-Comb-2026-11-05)
- [DM09：変調によるaliasと補間誤差](Effects-Delay-Modulation-Alias-2026-11-05)
- [DM13：Depth／Rate／Mix／Feedback変更の到達時刻](Effects-Modulation-Controls-2026-11-05)
- [再現資料と比較条件の監査](Effects-Delay-Reproduction-2026-11-05)
- [DM15：mono化の帯域特性とキャンセル](Effects-Modulation-Mono-2026-11-05)
- [DM16：同じ入力での聴取用比較音源](Effects-Delay-Listening-2026-11-05)
- [DM17：時変feedbackの減衰と増幅](Effects-Delay-Time-Varying-Feedback-2026-11-05)
- [方式の比較](Effects-Flanger-Comparison-2026-11-05)
- [参考資料](Effects-Flanger-References-2026-11-05)

[エフェクト調査全体](Effects-2026-11-05) · [Delay](Effects-Delay-2026-11-05) · [Chorus](Effects-Chorus-2026-11-05)

## 目的から比較資料を選ぶ

まずcombの山・谷と動き方を選ぶ。Wetの極性、Feedbackの極性、Dryを遅らせるthrough-zeroは別々の設計軸であり、同じ強さの別実装としては扱わない。

| 音響目的 | 候補・比較の種類 | 音・操作の違い | 処理・状態・遅延の交換条件 | 根拠Wikiページ |
| --- | --- | --- | --- | --- |
| combの谷と共鳴の位置を選ぶ | Wet符号±、Feedback符号±・量【音響方式】 | Wetの符号はDryとの干渉、Feedbackの符号はループの応答を変える。片方を反転しても他方の反転とは同じにならない | 基本の遅延線を共有して接続・符号を変える選択。固定応答で位置と深さを確認してから、可変時の音を比較する | [DM08：combの極性](Effects-Flanger-Comb-2026-11-05)、[Flangerの式](Effects-Flanger-Methods-2026-11-05) |
| DryとWetの相対時間が0を横切る音を作る | 通常Flanger / through-zero【音響方式】 | through-zeroはDryより早いWetと遅いWetを行き来する。負のWet・帰還なしでは交点で強く打ち消す | Dryにも固定遅延が必要。DM08の例は5 ms・240 samples追加で、未来の入力は参照しない。効果時間とホストへ申告する遅延を分ける | [DM08：through-zero](Effects-Flanger-Comb-2026-11-05) |
| 動くcombの帯域と帰還の減衰を選ぶ | FIR補間 / allpass、allpass Direct / Normalized【音響方式】 | 補間の振幅・位相がcombの深さに反映される。allpassの固定時の平坦性や局所状態の保存則だけでは、可変readを含む帰還全体の減衰は決まらない | 補間のread点数・再帰状態・係数更新費用を交換する。高Feedbackでは固定応答と、入力停止後の時変挙動を一緒に見る | [DM05：allpass状態](Effects-Delay-Allpass-State-2026-11-05)、[DM17：時変帰還](Effects-Delay-Time-Varying-Feedback-2026-11-05)、[DM06：処理費用](Effects-Delay-Realizations-2026-11-05) |
| 操作時の追従と不連続を選ぶ | Depth・Rate・Mix・Feedbackのstep / ramp【音響方式】 | Depthはその時点のLFO値に応じてread位置を動かす。位相を保つRate変更は位置を跳ばさず、Feedbackの変更はループを経由して聞こえる | 平滑化時間と操作への追従を交換する。出力差の開始時刻を固定latencyとせず、遅延位置や補間supportも含めて読む | [DM13：操作応答](Effects-Modulation-Controls-2026-11-05) |
| mono再生時にも元の左右関係を保つ | 左右共通LFOでのmono合成前 / 後の処理【同じ線形処理の配置比較】 | 今回の共通LFOでは、処理前後どちらでmonoへ合成しても丸め差内で一致した。Dry/Wet combの打消しと、左右加算で生じる打消しを分けられる | 左右へ同じ係数軌跡を適用することが比較の前提。左右別LFOを選ぶ場合はこの等価性の前提が変わる | [DM15：Flangerの共通LFO](Effects-Modulation-Mono-2026-11-05)、[聴取音源](Effects-Delay-Listening-2026-11-05) |
| 選んだcombの動きを軽く計算する | 直接3次係数 / Farrow【実装】、sin / LUT / f64回転 / f64 MCF【近似・精度】 | 同じ設定の補間式・LFO軌跡を保つ比較を使い、音響方式の変更による費用差と区別する | Farrowの可変read比較と、LFOを含むFlanger全体の比較を参照する。f64の短時間CPUとf32の長期精度を同じ推奨根拠にしない | [DM06：3次補間](Effects-Delay-Realizations-2026-11-05)、[DM18-R1：LFO](Effects-Modulation-LFO-2026-11-06)、[DM20：f64 MCF](Effects-Modulation-MCF-2026-11-06)、[回転式長期精度](Effects-Modulation-LFO-Precision-2026-11-06) |

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
- [LFO生成4方式の音響・速度・長期誤差](Effects-Modulation-LFO-2026-11-06)
- [LFOのf32/f64長時間精度](Effects-Modulation-LFO-Precision-2026-11-06)
- [MCFの速度とRate変更](Effects-Modulation-MCF-2026-11-06)
- [MCFのf32/f64長時間精度](Effects-Modulation-LFO-MCF-Precision-2026-11-06)
