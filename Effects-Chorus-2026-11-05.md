# Chorusの方式比較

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

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
- [LFO生成4方式の音響・速度・長期誤差](Effects-Modulation-LFO-2026-11-06)
- [LFOのf32/f64長時間精度](Effects-Modulation-LFO-Precision-2026-11-06)
