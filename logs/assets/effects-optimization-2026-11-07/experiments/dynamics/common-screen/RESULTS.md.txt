# 単体候補の共通文脈比較

43候補をコピー固定した共通ハーネスで比較した。48 kHz / 8192 stereo-frame入力の反復、150 ms以上かつ最低1周のburn-in、400 ms以上計測、10無作為ブロック、休止5秒。1ブロック141実行。対応157比較を単一Holm familyとし、各group/caseのbaselineを同ブロック内の候補へ共用した。CIは対応差の個別95%信頼区間。負の差は短縮。

初期screen01〜07の時間とは混合しない。これは旧binaryの再現ではなく、新しく固定したsourceと明示的なburn条件による比較である。case4は全設定を動かす計算負荷診断で、通常の演奏autoの代表とは区別する。

## 最終候補に関係する比較

|対照・候補・条件|前 ns/frame|後 ns/frame|差 %|差95% CI ns|Holm p|判定|
|---|---:|---:|---:|---:|---:|---|
|draft/compressor_conservative_peak_flush/case0|15.2627|10.8956|-28.613|[-4.4786, -4.2556]|1.7061e-12|faster|
|draft/compressor_conservative_peak_flush/case4|36.3772|32.7716|-9.912|[-3.6617, -3.5494]|2.2364e-14|faster|
|draft/compressor_conservative_peak_flush/case5|0.2012|0.2018|+0.263|[-0.0002, +0.0012]|1|not_detected|
|draft/compressor_conservative_peak_flush/case1|3.7952|3.7572|-1.001|[-0.0751, -0.0009]|1|not_detected|
|draft/compressor_conservative_peak_flush/case7|3.8008|2.8186|-25.842|[-1.0199, -0.9446]|6.241e-11|faster|
|draft/compressor_exp2/case0|15.2627|10.6131|-30.464|[-4.7408, -4.5584]|1.6754e-13|faster|
|draft/compressor_exp2/case4|36.3772|32.5664|-10.476|[-3.9119, -3.7095]|2.4095e-12|faster|
|draft/compressor_exp2/case5|0.2012|0.2012|-0.003|[-0.0010, +0.0010]|1|not_detected|
|draft/compressor_exp2/case1|3.7952|3.7708|-0.644|[-0.0638, +0.0150]|1|not_detected|
|draft/compressor_exp2/case7|3.8008|3.7744|-0.696|[-0.0577, +0.0048]|1|not_detected|
|draft/limiter_u32/case0|8.3564|7.3965|-11.487|[-1.1304, -0.7894]|3.377e-05|faster|
|first/limiter_u32/case0|7.3422|7.3965|+0.739|[-0.0262, +0.1347]|1|not_detected|
|draft/limiter_u32/case4|29.3264|18.3459|-37.442|[-11.0341, -10.9268]|7.6063e-19|faster|
|first/limiter_u32/case4|18.3581|18.3459|-0.066|[-0.4437, +0.4194]|1|not_detected|
|draft/limiter_u32/case5|7.8912|7.0076|-11.196|[-0.9320, -0.8351]|1.5007e-09|faster|
|first/limiter_u32/case5|7.1563|7.0076|-2.077|[-0.2140, -0.0832]|0.036098|faster|
|conservative/compressor_conservative_peak_flush/case0|10.6131|10.8956|+2.662|[+0.2497, +0.3153]|9.8541e-07|slower|
|conservative/compressor_conservative_peak_flush/case1|3.7708|3.7572|-0.360|[-0.0186, -0.0085]|0.011332|faster|
|conservative/compressor_conservative_peak_flush/case4|32.5664|32.7716|+0.630|[+0.0678, +0.3426]|0.40795|not_detected|
|conservative/compressor_conservative_peak_flush/case5|0.2012|0.2018|+0.266|[-0.0000, +0.0011]|1|not_detected|
|conservative/compressor_conservative_peak_flush/case7|3.7744|2.8186|-25.323|[-0.9667, -0.9448]|1.534e-15|faster|

## 精度判定

|候補|通常RMS比|長時定数RMS比|最大Ceiling超過|極小Knee境界|総合|
|---|---:|---:|---:|---|---|
|compressor_baseline|0|0|0|一致|PASS|
|compressor_cached|1.811e-15|0|0|一致|PASS|
|compressor_cached_exp2|1.94e-15|2.507e-16|0|一致|PASS|
|compressor_cached_exp2_log|5.016e-09|2.507e-16|0|一致|PASS|
|compressor_conservative_peak_flush|3.5e-16|2.507e-16|0|一致|PASS|
|compressor_exp|2.253e-16|1.467e-16|0|一致|PASS|
|compressor_exp2|3.5e-16|2.507e-16|0|一致|PASS|
|compressor_exp2_all|3.5e-16|2.507e-16|0|不一致|FAIL|
|compressor_exp2_gain_all|3.5e-16|2.507e-16|0|不一致|FAIL|
|compressor_exp2_gain_cheb4|1.279e-05|2.507e-16|0|不一致|FAIL|
|compressor_exp2_gain_cheb5|1.901e-06|2.507e-16|0|不一致|FAIL|
|compressor_exp2_gain_cheb6|2.874e-07|2.507e-16|0|不一致|FAIL|
|compressor_exp2_gain_ln|1.732e-15|2.507e-16|0|不一致|FAIL|
|compressor_exp2_gain_log2|2.704e-15|2.507e-16|0|不一致|FAIL|
|compressor_f32_state|9.524e-05|0.002351|0|不一致|FAIL|
|compressor_f32_transcendentals|4.91e-08|3.179e-08|0|不一致|FAIL|
|compressor_initial_adopted|1.732e-15|2.507e-16|0|不一致|FAIL|
|compressor_initial_f32_ln|4.772e-08|3.179e-08|0|不一致|FAIL|
|compressor_initial_slope|1.732e-15|2.507e-16|0|不一致|FAIL|
|compressor_initial_zero|1.732e-15|2.507e-16|0|不一致|FAIL|
|compressor_log_poly|5.016e-09|0|0|一致|PASS|
|compressor_peak_flush|1.732e-15|2.507e-16|0|不一致|FAIL|
|limiter_baseline|0|0|1.362e-13|—|PASS|
|limiter_baseline_exp2all|4.341e-14|0|1.362e-13|—|PASS|
|limiter_baseline_exp2gain|4.341e-14|0|1.362e-13|—|PASS|
|limiter_baseline_gaincache|0|0|1.362e-13|—|PASS|
|limiter_f32_mean|0.0003518|1.993e-05|0.0002966|—|FAIL|
|limiter_mean_recip|1.58e-17|2.491e-18|1.362e-13|—|PASS|
|limiter_queue_mask|0|0|1.362e-13|—|PASS|
|limiter_queue_wrap|0|0|1.362e-13|—|PASS|
|limiter_queue_wrap_mean|1.58e-17|2.491e-18|1.362e-13|—|PASS|
|limiter_queue_wrap_scaled|1.043e-16|1.838e-17|1.362e-13|—|PASS|
|limiter_queue_wrap_scaled_exp2all|4.342e-14|1.838e-17|1.362e-13|—|PASS|
|limiter_queue_wrap_scaled_exp2gain|4.342e-14|1.838e-17|1.362e-13|—|PASS|
|limiter_queue_wrap_scaled_exp2gain_headtail|4.342e-14|1.838e-17|1.362e-13|—|PASS|
|limiter_queue_wrap_scaled_gaincache|1.043e-16|1.838e-17|1.362e-13|—|PASS|
|limiter_queue_wrap_scaled_headtail|1.043e-16|1.838e-17|1.362e-13|—|PASS|
|limiter_queue_wrap_scaled_u8|1.043e-16|1.838e-17|1.362e-13|—|PASS|
|limiter_queue_wrap_scaled_u8_exp2all|4.342e-14|1.838e-17|1.362e-13|—|PASS|
|limiter_queue_wrap_scaled_u8_exp2all_headtail|4.342e-14|1.838e-17|1.362e-13|—|PASS|
|limiter_scaled|1.043e-16|1.838e-17|1.362e-13|—|PASS|
|limiter_u32|4.342e-14|1.838e-17|1.362e-13|—|PASS|
|limiter_wrap|0|0|1.362e-13|—|PASS|

元draftは極小Knee境界で丸め由来の巨大減衰を作る。今回の比較では元波形との差を制限するため、この挙動を変える候補は速度によらず除外する。参照出力が0で候補が非0の場合は、相対RMSをnullとstatusで表し、最大絶対差を保持した。

全観測raw.jsonl、全統計comparisons.json/statistics.json、精度audio-errors.json、source/binary/planの指紋manifest.json、計時後照合post-run-verification.jsonを保存した。
