# Delayの方式比較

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

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
