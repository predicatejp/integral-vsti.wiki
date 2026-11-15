# Dynamics 候補のスクリーニング結果

固定・全設定の連続変更・Offを別々に計測する。通常誤差は振幅4までの入力、公開範囲の設定、44.1〜192kHzの結果。振幅1e80の数値ストレスは別のcase14に保持し、通常音声の最大絶対誤差へ混ぜない。正式な採否は統合Synthの共通試験で判断する。

| 測定 | 候補 | 固定 ns/frame | 連続変更 ns/frame | Off ns/frame | 最大RMS差 dB | 最大絶対差 |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| screen01 | compressor_baseline | 15.111 | 36.530 | 0.202 | bit一致 | 0.000e+00 |
| screen01 | compressor_cached | 15.091 | 36.872 | 0.202 | -301.86 | 1.954e-14 |
| screen01 | compressor_cached_exp2 | 10.157 | 33.010 | 0.202 | -301.20 | 1.954e-14 |
| screen01 | compressor_cached_exp2_log | 9.828 | 34.809 | 1.324 | -165.99 | 9.726e-08 |
| screen01 | compressor_exp | 11.605 | 33.237 | 0.203 | -312.94 | 3.553e-15 |
| screen01 | compressor_exp2 | 10.374 | 32.604 | 0.202 | -310.94 | 3.553e-15 |
| screen01 | compressor_log_poly | 14.841 | 38.970 | 1.456 | -165.99 | 9.726e-08 |
| screen01 | limiter_baseline | 8.349 | 29.347 | 7.892 | bit一致 | 0.000e+00 |
| screen01 | limiter_mean_recip | 8.236 | 29.283 | 7.890 | -336.03 | 3.331e-16 |
| screen01 | limiter_queue_mask | 7.626 | 28.698 | 7.262 | bit一致 | 0.000e+00 |
| screen01 | limiter_queue_wrap | 7.315 | 28.630 | 7.809 | bit一致 | 0.000e+00 |
| screen01 | limiter_queue_wrap_mean | 7.335 | 28.364 | 7.032 | -336.03 | 3.331e-16 |
| screen01 | limiter_queue_wrap_scaled | 7.280 | 28.675 | 6.853 | -319.63 | 3.331e-16 |
| screen01 | limiter_scaled | 8.164 | 29.448 | 7.892 | -319.63 | 3.331e-16 |
| screen01 | limiter_wrap | 7.773 | 28.885 | 7.388 | bit一致 | 0.000e+00 |
| screen02 | compressor_baseline | 15.224 | 36.563 | 0.201 | bit一致 | 0.000e+00 |
| screen02 | compressor_exp2 | 10.764 | 32.676 | 0.202 | -310.94 | 3.553e-15 |
| screen02 | compressor_exp2_all | 10.753 | 22.485 | 0.201 | -310.94 | 7.105e-15 |
| screen02 | compressor_exp2_gain_all | 10.778 | 23.517 | 0.201 | -310.94 | 7.105e-15 |
| screen02 | limiter_baseline | 8.230 | 29.463 | 7.872 | bit一致 | 0.000e+00 |
| screen02 | limiter_baseline_exp2all | 8.232 | 19.600 | 7.996 | -267.25 | 5.174e-14 |
| screen02 | limiter_baseline_exp2gain | 8.732 | 19.714 | 7.895 | -267.25 | 5.174e-14 |
| screen02 | limiter_queue_wrap_scaled | 7.291 | 28.569 | 7.011 | -319.63 | 3.331e-16 |
| screen02 | limiter_queue_wrap_scaled_exp2all | 7.234 | 17.999 | 6.911 | -267.25 | 5.174e-14 |
| screen02 | limiter_queue_wrap_scaled_exp2gain | 7.440 | 18.463 | 7.030 | -267.25 | 5.174e-14 |
| screen02 | limiter_queue_wrap_scaled_u8 | 7.441 | 28.667 | 6.935 | -319.63 | 3.331e-16 |
| screen02 | limiter_queue_wrap_scaled_u8_exp2all | 7.263 | 18.265 | 6.996 | -267.25 | 5.174e-14 |
| screen03 | compressor_baseline | 15.218 | 36.573 | 0.203 | bit一致 | 0.000e+00 |
| screen03 | compressor_exp2_gain_all | 10.708 | 23.504 | 0.202 | -310.94 | 7.105e-15 |
| screen03 | compressor_exp2_gain_cheb4 | 8.308 | 21.956 | 1.306 | -97.86 | 2.201e-04 |
| screen03 | compressor_exp2_gain_cheb5 | 9.061 | 22.516 | 1.091 | -114.42 | 3.244e-05 |
| screen03 | compressor_exp2_gain_cheb6 | 9.371 | 23.093 | 1.236 | -130.83 | 5.112e-06 |
| screen03 | limiter_baseline | 8.180 | 29.459 | 7.856 | bit一致 | 0.000e+00 |
| screen03 | limiter_baseline_gaincache | 8.400 | 29.406 | 8.312 | bit一致 | 0.000e+00 |
| screen03 | limiter_queue_wrap_scaled | 7.266 | 28.591 | 7.033 | -319.63 | 3.331e-16 |
| screen03 | limiter_queue_wrap_scaled_gaincache | 7.469 | 29.033 | 7.455 | -319.63 | 3.331e-16 |
| screen04 | compressor_baseline | 15.219 | 36.394 | 0.201 | bit一致 | 0.000e+00 |
| screen04 | compressor_exp2_all | 10.803 | 22.531 | 0.200 | -309.12 | 7.105e-15 |
| screen04 | compressor_exp2_gain_cheb4 | 8.530 | 21.846 | 1.565 | -97.86 | 2.201e-04 |
| screen04 | compressor_exp2_gain_cheb5 | 9.129 | 22.504 | 1.462 | -114.42 | 3.244e-05 |
| screen04 | compressor_exp2_gain_ln | 8.568 | 21.154 | 0.201 | -295.23 | 5.684e-14 |
| screen04 | compressor_exp2_gain_log2 | 8.794 | 21.128 | 0.201 | -291.36 | 4.263e-14 |
| screen04 | limiter_baseline | 8.350 | 29.293 | 7.873 | bit一致 | 0.000e+00 |
| screen04 | limiter_queue_wrap_scaled_exp2all | 7.361 | 18.088 | 6.933 | -267.25 | 5.174e-14 |
| screen04 | limiter_queue_wrap_scaled_exp2gain_headtail | 8.074 | 18.948 | 7.890 | -267.25 | 5.174e-14 |
| screen04 | limiter_queue_wrap_scaled_headtail | 8.093 | 29.246 | 7.922 | -319.63 | 3.331e-16 |
| screen04 | limiter_queue_wrap_scaled_u8_exp2all_headtail | 7.833 | 18.620 | 7.592 | -267.25 | 5.174e-14 |
| screen05 | compressor_baseline | 15.263 | 36.243 | 0.202 | bit一致 | 0.000e+00 |
| screen05 | compressor_exp2_all | 10.628 | 22.552 | 0.201 | -309.12 | 7.105e-15 |
| screen05 | compressor_exp2_gain_ln | 8.444 | 21.125 | 0.202 | -295.23 | 5.684e-14 |
| screen05 | compressor_f32_state | 12.060 | 31.864 | 0.203 | -80.42 | 1.270e-03 |
| screen05 | compressor_f32_transcendentals | 10.534 | 22.947 | 0.202 | -146.18 | 1.015e-06 |
| screen05 | limiter_baseline | 8.237 | 29.242 | 7.949 | bit一致 | 0.000e+00 |
| screen05 | limiter_f32_mean | 8.458 | 29.331 | 7.915 | -69.07 | 1.418e-03 |
| screen05 | limiter_queue_wrap_scaled_exp2all | 7.178 | 18.168 | 6.952 | -267.25 | 5.174e-14 |
| screen06 | compressor_initial_adopted | 8.291 | 20.153 | 0.203 | -295.23 | 5.684e-14 |
| screen06 | compressor_initial_f32_ln | 8.472 | 20.519 | 0.202 | -146.43 | 1.015e-06 |
| screen06 | compressor_initial_slope | 8.432 | 20.549 | 0.201 | -295.23 | 5.684e-14 |
| screen07 | compressor_initial_adopted | 8.578 | 20.023 | 0.201 | -295.23 | 5.684e-14 |
| screen07 | compressor_initial_zero | 8.954 | 20.622 | 0.201 | -295.23 | 5.684e-14 |

## 小振幅と無音の追加スクリーニング

| 測定 | 候補 | 閾値以下 ns/frame | 無音 ns/frame |
| --- | --- | ---: | ---: |
| screen07 | compressor_initial_adopted | 3.848 | 3.847 |
| screen07 | compressor_initial_zero | 3.083 | 3.083 |

## 現時点の選択理由

- Compressor: 標準ライブラリのln/exp2による等価式へ変更。新しい近似関数やcacheを必要とせず、対数多項式と同等以上の速度が得られた。
- Limiter: 検出窓は241サンプルのまま、queueのみ256要素にしmaskで折り返す。240/241点の音声・平均履歴は境界で折り返す。Ceilingを241倍した単位でsumと比較し、毎サンプルの平均除算を省く。設定時はexp2を使う。
- 初案のln/exp2へRatio傾き1値だけのcacheを加える案と、状態f64を保ってln/exp2のみf32にする案も比較した。screen06ではどちらも初案より固定・連続変更の中央値が高く、追加機構を採用する根拠は得られなかった。
- gain商cacheは最大値ではなくsumを照合する必要があり、測定では固定・Offが悪化した。head/tail化とu8 age化も利点がなかった。
- Compressorの状態f32化は10000msのAttackでRMS差−52.58dBとなり失格。Limiterの包絡/移動和f32化はRMS差−69.07dB・ceiling超過2.97e−4となり失格。精度を戻す補償機構は追加しない。
- 120秒相当の入力・設定変化を4レートで検証し、現候補の最大相対RMS差はCompressor 8.74e−16、Limiter 1.62e−13。最大絶対差はそれぞれ1.24e−13、2.53e−13。
- Limiterのgainをenabled分岐へ移動する案はLLVMが既に同じ命令列を生成しているため採用しない。enabled-assembly/result.jsonに匿名のpanic位置定数以外の一致を保存した。
- 追加時間のexp2換算案は全402tickの整数往復が一致し、100万正規化値に対する最大相対差1.26e−15。追加FXの時間だけを対象とする。

原データ・生成方法はREADME.md、errors-*.json/jsonl、performance-*.json、generate*.py、harness-template.rs、run-screen.pyへ保持する。screen01は共通排他導入前の参考測定、screen02以降は排他付き。
