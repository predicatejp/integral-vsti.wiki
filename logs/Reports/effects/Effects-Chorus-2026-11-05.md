# Chorusの方式比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05)

短い遅延を複数読み、遅延時間を緩やかに変化させて音を重ねる。tap数・左右配置・LFO・補間器を分けて検討する。

- [方式・式・仮定](Effects-Chorus-Methods-2026-11-05)
- [共通補間の固定応答](Effects-Delay-Interpolation-Static-2026-11-05)
- [Chorus軌跡での補間誤差](Effects-Delay-Interpolation-Varying-2026-11-05)
- [tap数・LFO・補間のCPU比較](Effects-Delay-Performance-2026-11-05)
- [allpassの時変特性](Effects-Delay-Allpass-State-2026-11-05)
- [DM07：tap数・stereo・音量則と聴取音源](Effects-Chorus-Stereo-2026-11-05)
- [DM09：変調によるaliasと補間誤差](Effects-Delay-Modulation-Alias-2026-11-05)
- [DM11：音声精度と出力バッファ再利用](Effects-Delay-Precision-2026-11-05)
- [DM13：Depth／Rate／Mix／Feedback変更の到達時刻](Effects-Modulation-Controls-2026-11-05)
- [再現資料と比較条件の監査](Effects-Delay-Reproduction-2026-11-05)
- [DM15：mono化の帯域特性とキャンセル](Effects-Modulation-Mono-2026-11-05)
- [DM16：同じ入力での聴取用比較音源](Effects-Delay-Listening-2026-11-05)
- [方式の比較](Effects-Chorus-Comparison-2026-11-05)
- [参考資料](Effects-Chorus-References-2026-11-05)

[エフェクト調査全体](Effects-2026-11-05) · [Delay](Effects-Delay-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05)

## 目的から比較資料を選ぶ

広がりを選ぶには、tap数と左右配置を決め、音量則を揃えて聴く。周期感やピッチの揺れを選ぶ段階では、LFOの形と遅延の動きを見る。同じ「Rate」「Mix」の数値だけでは、方式間の聞こえ方は揃わない。

| 音響目的 | 候補・比較の種類 | 音・操作の違い | 処理・状態・遅延の交換条件 | 根拠Wikiページ |
| --- | --- | --- | --- | --- |
| 厚みとステレオの広がりを選ぶ | 1 / 2 / 4 taps、左右配置、tap平均 / power補正【音響方式】 | tapを増やしても左右相関が一方向に下がるとは限らない。平均と1/√NではDry/Wet比も変わり、同期tapに1/√Nを使うと音量が増える | tap追加はreadとLFO状態を増やす。相関・mono合成・Wet音量を同じ入力で比較し、音量差を広がりの差から分ける | [DM07：tap・配置・音量則](Effects-Chorus-Stereo-2026-11-05)、[DM15：monoの帯域別変化](Effects-Modulation-Mono-2026-11-05) |
| 規則的な揺れと不規則な揺れを選ぶ | 正弦LFO / smooth random【音響方式】 | 正弦のRateは往復周期、randomのRateは目標位置を更新する頻度。同じRate・Depthでも遅延の速度と瞬時ピッチが異なる | randomは目標値と補間位置を保持する。音響比較では遅延位置だけでなく、その時間変化も揃えて読む | [DM07：LFO軌跡とピッチ](Effects-Chorus-Stereo-2026-11-05)、[Chorus方式](Effects-Chorus-Methods-2026-11-05) |
| 高域の明るさと補間費用を選ぶ | Linear / Lagrange / sinc / allpass【音響方式】 | Linearの高域減衰、Lagrange・sincの近似誤差、allpassの位相が音に現れる。時間変調自体が作る側帯波・aliasと補間誤差を分ける | read点数、係数表、再帰状態が異なる。固定小数位置の特性、動くread位置、効果全体のCPUの順に比較する | [DM02：固定補間](Effects-Delay-Interpolation-Static-2026-11-05)、[DM03：可変補間](Effects-Delay-Interpolation-Varying-2026-11-05)、[DM09：変調alias](Effects-Delay-Modulation-Alias-2026-11-05)、[DM01：CPU](Effects-Delay-Performance-2026-11-05) |
| Depth・Rate・Mix変更の操作感を選ぶ | 即時変更 / ramp、Rate変更時の位相維持【音響方式】 | Depthはread位置、Mixは現在の合成、Rateは次の位相増分へ作用する。Feedbackを加えた構成では変化が遅延線を通って届く | rampは進行状態を持ち、追従を緩やかにする。20 ms rampの比較は一律の推奨値ではなく、各操作の応答を選ぶ資料になる | [DM13：変更が出力へ届く時刻](Effects-Modulation-Controls-2026-11-05) |
| 選んだ揺れを小さい費用で生成する | 同じ3次補間の直接係数 / Farrow【実装】、sin / LUT / f64回転 / f64 MCF【近似・精度】 | 補間の評価順とLFOの生成法を、tap配置・遅延軌跡の変更から分離する。回転式の保存精度は長期の振幅・位相へ効く | 係数を再利用する固定Delayと、位置が動くChorusでは直接係数/Farrowの順位が逆転した。LUT容量と再帰状態、短時間CPUと1時間ドリフトを併せて比較する | [DM06：同じ補間式](Effects-Delay-Realizations-2026-11-05)、[DM18-R1：LFO](Effects-Modulation-LFO-2026-11-06)、[DM20：f64 MCF](Effects-Modulation-MCF-2026-11-06)、[MCF長期精度](Effects-Modulation-LFO-MCF-Precision-2026-11-06) |

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
- [LFO生成4方式の音響・速度・長期誤差](Effects-Modulation-LFO-2026-11-06)
- [LFOのf32/f64長時間精度](Effects-Modulation-LFO-Precision-2026-11-06)
- [MCFの速度とRate変更](Effects-Modulation-MCF-2026-11-06)
- [MCFのf32/f64長時間精度](Effects-Modulation-LFO-MCF-Precision-2026-11-06)
