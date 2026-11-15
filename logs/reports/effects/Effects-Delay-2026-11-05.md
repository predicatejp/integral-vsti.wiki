# Delayの方式比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

遅延線の補間、feedbackのつなぎ方、Time変更時の挙動を別々に比較する。音質・CPU・メモリ・操作への応答を併記し、どの性質を優先するかで方式を選べる資料とする。

- [方式・式・仮定](Effects-Delay-Methods-2026-11-05)
- [共通の小数遅延方式](Effects-Delay-Interpolation-Methods-2026-11-05)
- [DM01：CPU・メモリ・latency](Effects-Delay-Performance-2026-11-05)
- [DM02：固定小数遅延の周波数応答](Effects-Delay-Interpolation-Static-2026-11-05)
- [DM03：時間変化時の補間誤差](Effects-Delay-Interpolation-Varying-2026-11-05)
- [DM04：Time操作の3方式と聴取音源](Effects-Delay-Time-Changes-2026-11-05)
- [DM05：allpassの状態・整数read・分割範囲](Effects-Delay-Allpass-State-2026-11-05)
- [DM06：補間の実装形とCPU](Effects-Delay-Realizations-2026-11-05)
- [DM09：変調のaliasと補間誤差を分ける](Effects-Delay-Modulation-Alias-2026-11-05)
- [DM10：feedbackの帯域減衰とPing-pong](Effects-Delay-Feedback-2026-11-05)
- [DM11：音声精度と出力バッファ再利用](Effects-Delay-Precision-2026-11-05)
- [DM14：Crossfade重みと共通帰還](Effects-Delay-Crossfade-Feedback-2026-11-05)
- [DM12：残響末尾とFTZ/DAZ](Effects-Delay-Denormal-2026-11-05)
- [再現資料と比較条件の監査](Effects-Delay-Reproduction-2026-11-05)
- [DM16：同じ入力での聴取用比較音源](Effects-Delay-Listening-2026-11-05)
- [DM17：時変feedbackの減衰と増幅](Effects-Delay-Time-Varying-Feedback-2026-11-05)
- [方式の比較](Effects-Delay-Comparison-2026-11-05)
- [参考資料](Effects-Delay-References-2026-11-05)

[エフェクト調査全体](Effects-2026-11-05) · [Chorus](Effects-Chorus-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05)

## 目的から比較資料を選ぶ

| 音響目的 | 候補・比較の種類 | 音・操作の違い | CPU・メモリ・遅延の交換条件 | Wiki根拠 |
| --- | --- | --- | --- | --- |
| 少ない処理で固定echoを作る | nearest / linear【音響方式】 | nearestは時刻を整数化し、linearは小数時刻を表す代わりに高域を減衰させる。帰還でその差が周回ごとに累積する | 1点 / 2点readの小さい構成。Wetの効果時間とDryへの追加遅延を分ける | [補間方式](Effects-Delay-Interpolation-Methods-2026-11-05)、[DM01](Effects-Delay-Performance-2026-11-05)、[DM10](Effects-Delay-Feedback-2026-11-05) |
| 高域を含む小数遅延を近似する | 3・5次Lagrange / sinc16・32【音響方式】 | 近似帯域・位相・リップルが異なる。時間変調が作るaliasと補間誤差は別の指標 | read点数・係数演算を増やし、sincは係数表も持つ。試験の最小17 samplesはsinc32まで揃える条件であり、全補間器の必須値ではない | [DM02](Effects-Delay-Interpolation-Static-2026-11-05)、[DM03](Effects-Delay-Interpolation-Varying-2026-11-05)、[DM09](Effects-Delay-Modulation-Alias-2026-11-05) |
| 固定時の振幅を平坦に保つ | 1次allpass Direct / Normalized、小数部の分割範囲【音響方式】 | 同じ分割範囲のDirect / Normalizedは固定係数で等価だが、動かすと状態の応答が違う。整数read境界と帰還系全体の挙動も別に評価する | 再帰状態が必要。Normalizedの係数更新は計算を追加し、固定時に再利用できる場合と連続変調時で負担が変わる | [DM05](Effects-Delay-Allpass-State-2026-11-05)、[DM06](Effects-Delay-Realizations-2026-11-05)、[DM17](Effects-Delay-Time-Varying-Feedback-2026-11-05) |
| Time変更時の音と追従を選ぶ | 即時step / read-head ramp / 2-head crossfade【音響方式】 | stepは不連続、rampは音程変化、crossfadeは2経路の干渉を伴う。再指定時の保留・再開始でも操作応答が変わる | crossfade中は二重read。rampは読出し速度を変える。滑らかさ、音程、目標へ届く時間を別々に比較する | [方式](Effects-Delay-Methods-2026-11-05)、[DM04](Effects-Delay-Time-Changes-2026-11-05) |
| 左右を独立または往復させる | stereo feedback / cross-feedback【音響方式】 | cross-feedbackは各周回で左右を交換する。mono化してから交互に出す方式とは入力情報の扱いが異なる | 同じ補間器・遅延線で接続を変える比較。echoごとの帯域減衰と左右応答を合わせて評価する | [方式](Effects-Delay-Methods-2026-11-05)、[DM10](Effects-Delay-Feedback-2026-11-05) |
| 高feedbackでTime操作を行う | 共通帰還のlinear / equal-power fade、可変補間【音響方式】 | 同相headのequal-power合成はgainが増え、反復fadeで成長する条件がある。固定allpassの平坦性だけでも可変帰還の減衰は保証できない | fadeと帰還の接続を先に決める。linearの非負・和1のreadと、負係数を持つ補間では有界性の根拠も異なる | [DM14](Effects-Delay-Crossfade-Feedback-2026-11-05)、[DM17](Effects-Delay-Time-Varying-Feedback-2026-11-05) |
| 同じ3次補間を軽く計算する | 直接係数 / Farrow【実装】 | 同じ4点多項式を評価し、検証波形は丸め差内で一致する | 固定時の係数再利用と毎sample更新で優劣が逆転した。固定Delayの短縮をChorus・Flangerへ一般化しない | [DM06の3秒burn-in確認](Effects-Delay-Realizations-2026-11-05) |
| リング容量と音声精度を選ぶ | f64 / 音声・履歴f32＋位置・LFO f64【精度】 | 混合精度版の音声差は小さかったが、保存量削減とCPU改善は別の結果 | 試作の音声リングは半減する一方、DSP時間は増加した。出力バッファ再利用・呼出し長・非正規数を測定条件に含めて比べる | [DM11](Effects-Delay-Precision-2026-11-05)、[DM12](Effects-Delay-Denormal-2026-11-05) |

読み方: 音響差は[共通Reverb聴取音源](Effects-Reverb-Listening-2026-11-05)と[共通Delay聴取音源](Effects-Delay-Listening-2026-11-05)で確認し、CPUは同じページ内の同条件比較を読む。初回探索に確認実験がある場合は、[Reverbの3秒burn-in確認](Effects-Reverb-Confirmation-2026-11-05)または各Delayページ冒頭の確認結果を使う。異なるbinary・経路数・入力・出力保存方法の絶対時間を差し引かず、有意差未検出を同等性の確認と読み替えない。

Chorus / Flangerの変調源を選ぶ場合は、補間器とは別に[LFOの方式](Effects-Modulation-LFO-2026-11-06)、[f64 MCFの同条件比較](Effects-Modulation-MCF-2026-11-06)、[MCFの1時間精度](Effects-Modulation-LFO-MCF-Precision-2026-11-06)を参照する。LFOの短時間CPUと、保存精度・Rate変更時の状態写像・長時間ドリフトはそれぞれ判断する。

## 追加比較（2026-11-06）

- [VST3のホストテンポ同期：音符長・テンポ変更・停止／シーク／ループ](Effects-Delay-Tempo-Sync-2026-11-06)

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
