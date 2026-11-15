# DAZを維持する無音省略の全体比較

第1案のCompressorへpeak==0のときsample*0を返す分岐だけを追加した。48 kHz/256frame、全6秒音声bit一致。10ブロック、100ms以上かつ最低1周burn-in、5秒休止、9対Holm補正。

|条件|差 %|Holm p|判定|
|---|---:|---:|---|
|peak-flush/off/sine-mono|-0.708|1|not_detected|
|peak-flush/on/sine-mono|-6.663|2.4053e-08|faster|
|peak-flush/off/saw-chords|-0.314|0.019494|faster|
|peak-flush/on/saw-chords|-0.776|0.25994|not_detected|
|peak-flush/on/slow-pad|-0.207|0.74999|not_detected|
|peak-flush/on/idle-pad|-3.267|6.6405e-08|faster|
|peak-flush/fx/auto-threshold|-0.737|0.74999|not_detected|
|peak-flush/fx/auto-makeup|-0.827|0.25994|not_detected|
|peak-flush/fx/auto-mix|+0.432|1|not_detected|

この第1案には別の極小Knee境界差が見つかったため、そのままの製品適用は行わない。最終候補では元のlog10/lower_gain/time係数を保持し、出力gainだけexp2へ置換した保守版へ同じ無音分岐を組み合わせ、別途比較する。
