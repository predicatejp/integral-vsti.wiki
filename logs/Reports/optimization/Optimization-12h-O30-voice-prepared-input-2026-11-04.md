# O30: 定常入力の反映状態をVoiceで保持する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

Cutoff、Resonance、音量などがサンプルごとに変化しても、発振器の波形・周波数・ユニゾン・ノート世代は変わらない。この場合も、従来の1サンプル入口では3発振器のノートと周波数の照合を毎回行っていた。

Voiceに準備済みフラグを1個持ち、入力が変わった時だけ発振器へ設定を反映する。Note On、stop、サンプルレート、Waveform・Unison・Detune・Phase、Tuneから求めた周波数、Modの有効／無効切替でフラグを失効させる。連続した正のMod値や音量・フィルタの変更は失効させない。再発音は必ずNote Onを通す。定常区間の系列入口は先頭で準備を済ませるため、2サンプル目以降は従来どおりフラグの読出し・更新を行わない。

1個のboolは既存のpaddingへ収まり、VoiceState／Voiceは変更前後とも3560 bytesである。

## 初版: 生成入口の選択

準備済みなら既存の準備済み入口、失効中なら設定検証付き入口を選ぶ構成を測定した。コードはVoiceのみ+30／−5行。コンパイラーは二つの入口に波形生成の本体を複製し、scalar Voiceの静的命令数は2314から3077になった。静的命令数は実行時間そのものではなく、設定照合を省く経路の短縮とは区別する。

### 精度

追加setter境界を含む3種類のPhase×40区間について、固定seedで変更前後の全DSP Stateフィールドを比較した。新しいキャッシュフラグだけを除外し、既存の全フィールドは120区間で完全一致した。比較は初期化済みフィールドのDebug表現を使い、paddingを読み取らない。69標準/control条件と9可変長・ノート境界条件でも、最終音声はf64／f32とも数値として全サンプル一致した。109テストとClippyが成功した。

### 性能

比較元は8123d26。Intel Core i9-14900K、CPU0固定、Rust 1.99.1、48 kHz・256 frames・4秒分生成。23ケース×10ブロックで変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。対応のある両側t検定と23ケースのHolm補正。±は標準偏差。全測定を保持し、外れた値も除外しない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 14.688 ± 0.168 | 13.231 ± 0.889 | -1.457 ± 0.920 | -9.92% | -5.009 (9) | 0.009495 |
| saw-bass | 35.358 ± 0.197 | 35.376 ± 0.486 | 0.017 ± 0.379 | +0.05% | 0.143 (9) | 1 |
| triangle-pluck | 56.533 ± 1.032 | 55.904 ± 0.584 | -0.629 ± 1.052 | -1.11% | -1.890 (9) | 0.5483 |
| square-lead | 34.112 ± 0.384 | 33.771 ± 0.518 | -0.341 ± 0.387 | -1.00% | -2.783 (9) | 0.1918 |
| saw-chords | 188.336 ± 0.403 | 187.961 ± 1.915 | -0.374 ± 1.839 | -0.20% | -0.643 (9) | 1 |
| slow-pad | 282.685 ± 1.332 | 280.983 ± 0.698 | -1.702 ± 1.290 | -0.60% | -4.173 (9) | 0.02643 |
| three-osc-keys | 185.757 ± 0.627 | 184.982 ± 0.576 | -0.775 ± 0.859 | -0.42% | -2.856 (9) | 0.1889 |
| phase-mod-bell | 106.618 ± 0.781 | 106.040 ± 0.359 | -0.579 ± 0.812 | -0.54% | -2.252 (9) | 0.3557 |
| soft-bass | 45.079 ± 0.452 | 44.753 ± 0.228 | -0.326 ± 0.440 | -0.72% | -2.340 (9) | 0.3519 |
| hard-lead | 39.150 ± 0.098 | 39.095 ± 0.458 | -0.055 ± 0.413 | -0.14% | -0.421 (9) | 1 |
| idle-pad | 0.971 ± 0.017 | 0.969 ± 0.008 | -0.002 ± 0.021 | -0.24% | -0.359 (9) | 1 |
| auto-cutoff | 245.104 ± 3.286 | 219.380 ± 2.018 | -25.724 ± 4.457 | -10.50% | -18.251 (9) | 3.251e-07 |
| auto-resonance | 262.368 ± 0.773 | 237.191 ± 1.735 | -25.177 ± 1.838 | -9.60% | -43.323 (9) | 1.857e-10 |
| auto-drive | 486.116 ± 0.406 | 457.116 ± 2.148 | -29.001 ± 2.136 | -5.97% | -42.943 (9) | 1.91e-10 |
| auto-mix | 484.877 ± 1.130 | 455.788 ± 2.424 | -29.089 ± 2.740 | -6.00% | -33.574 (9) | 1.637e-09 |
| auto-pan | 273.446 ± 2.586 | 246.637 ± 1.458 | -26.809 ± 3.269 | -9.80% | -25.933 (9) | 1.545e-08 |
| auto-volume | 258.824 ± 0.876 | 233.605 ± 0.937 | -25.219 ± 1.373 | -9.74% | -58.089 (9) | 1.471e-11 |
| auto-width | 265.992 ± 1.434 | 239.917 ± 0.761 | -26.076 ± 1.475 | -9.80% | -55.903 (9) | 1.982e-11 |
| auto-phase-mod | 156.891 ± 2.690 | 150.079 ± 0.804 | -6.812 ± 2.453 | -4.34% | -8.781 (9) | 0.0001462 |
| extra-auto-detune | 536.921 ± 4.363 | 540.568 ± 6.369 | 3.647 ± 8.155 | +0.68% | 1.414 (9) | 0.9547 |
| extra-auto-amp-sustain | 397.606 ± 1.073 | 378.859 ± 5.745 | -18.747 ± 5.841 | -4.71% | -10.149 (9) | 4.746e-05 |
| extra-auto-osc-volume | 293.412 ± 0.583 | 266.519 ± 1.125 | -26.893 ± 0.932 | -9.17% | -91.291 (9) | 2.647e-13 |
| extra-auto-osc-tune | 302.518 ± 0.925 | 305.551 ± 1.642 | 3.033 ± 2.087 | +1.00% | 4.595 (9) | 0.01559 |

[[logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepared-cache.png|alt=Voiceの準備済みフラグ]]

12ケースで有意短縮した。Cutoff／Resonance／Pan／Volume／Width／Oscillator Volume自動化は約9〜10%、Drive／Mixは約6%、Mod／Sustainは約4〜5%短縮した。一方、Oscillator Tune自動化は1.00%有意に悪化した。Tuneは毎サンプル周波数が変わるため準備済み経路を使えず、この構成をそのまま採用しない。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepared-cache.json) / [測定ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepared-cache.patch) / [全State比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepared-cache-state.json) / [Stateサイズ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepared-cache-size.json) / [69条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepared-cache-standard/audio.json) / [9境界条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepared-cache-stress/audio.json)

## 改訂版: 準備と生成を分離する

設定反映を `prepare_sample` にまとめ、波形の生成は準備済み入口へ統一した。検証付き公開入口は検証→準備→生成、Voiceは設定が失効した時だけ準備→毎サンプルの生成を行う。以前の `generate_validated_sample` は削除し、入口の転送だけを行う追加wrapperは設けない。準備はinline(never)として設定照合・周波数更新の命令を通常の生成経路から分離した。scalar Voiceの静的命令数は基準2314→2085となった。初版の3077から波形読出しの重複が除かれた。

本体差分は2ファイルで+45／−32行。追加状態は同じbool1個で、追加のconst経路や配列は持たない。最終ソースで109テストとClippyが成功した。69標準/control条件と9可変長条件は両精度とも全サンプルの数値が一致し、追加setter境界を含む120区間でも既存全Stateフィールドが一致した。

[測定ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepare-shared.patch) / [命令数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepare-shared-assembly.json) / [全State比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepare-shared-state.json) / [69条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepare-shared-standard/audio.json) / [9境界条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepare-shared-stress/audio.json)


### 改訂版の性能

同じ8123d26との比較を、新しい無作為seed703581、23ケース×10ブロックで1回実施した。測定条件と検定は初版と同じである。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 14.565 ± 0.067 | 14.513 ± 0.060 | -0.052 ± 0.100 | -0.36% | -1.649 (9) | 0.5345 |
| saw-bass | 35.315 ± 0.047 | 35.164 ± 0.064 | -0.151 ± 0.081 | -0.43% | -5.877 (9) | 0.002358 |
| triangle-pluck | 56.037 ± 0.117 | 55.794 ± 0.143 | -0.243 ± 0.132 | -0.43% | -5.822 (9) | 0.002358 |
| square-lead | 33.912 ± 0.172 | 33.651 ± 0.044 | -0.260 ± 0.155 | -0.77% | -5.315 (9) | 0.003387 |
| saw-chords | 188.224 ± 0.488 | 187.583 ± 0.109 | -0.641 ± 0.491 | -0.34% | -4.127 (9) | 0.01542 |
| slow-pad | 282.203 ± 0.570 | 280.892 ± 0.158 | -1.310 ± 0.627 | -0.46% | -6.609 (9) | 0.001179 |
| three-osc-keys | 185.374 ± 0.228 | 185.479 ± 2.701 | 0.105 ± 2.684 | +0.06% | 0.124 (9) | 1 |
| phase-mod-bell | 106.392 ± 0.696 | 106.401 ± 0.389 | 0.008 ± 0.641 | +0.01% | 0.041 (9) | 1 |
| soft-bass | 44.783 ± 0.091 | 44.623 ± 0.074 | -0.160 ± 0.124 | -0.36% | -4.072 (9) | 0.01542 |
| hard-lead | 39.122 ± 0.045 | 39.008 ± 0.029 | -0.114 ± 0.059 | -0.29% | -6.110 (9) | 0.001949 |
| idle-pad | 0.964 ± 0.011 | 0.964 ± 0.003 | -0.000 ± 0.010 | -0.04% | -0.118 (9) | 1 |
| auto-cutoff | 244.151 ± 2.435 | 219.165 ± 0.569 | -24.986 ± 2.048 | -10.23% | -38.575 (9) | 4.99e-10 |
| auto-resonance | 262.752 ± 1.308 | 237.699 ± 1.445 | -25.053 ± 1.996 | -9.53% | -39.695 (9) | 4.066e-10 |
| auto-drive | 487.224 ± 5.006 | 458.768 ± 0.493 | -28.456 ± 5.153 | -5.84% | -17.463 (9) | 4.49e-07 |
| auto-mix | 484.530 ± 0.595 | 456.557 ± 0.512 | -27.972 ± 0.841 | -5.77% | -105.174 (9) | 7.413e-14 |
| auto-pan | 273.096 ± 1.702 | 247.874 ± 2.144 | -25.223 ± 2.722 | -9.24% | -29.306 (9) | 5.508e-09 |
| auto-volume | 259.061 ± 1.292 | 233.990 ± 0.420 | -25.070 ± 1.300 | -9.68% | -60.963 (9) | 9.103e-12 |
| auto-width | 267.447 ± 5.396 | 240.922 ± 0.873 | -26.525 ± 5.603 | -9.92% | -14.970 (9) | 1.535e-06 |
| auto-phase-mod | 155.647 ± 0.243 | 150.604 ± 1.049 | -5.043 ± 1.060 | -3.24% | -15.050 (9) | 1.535e-06 |
| extra-auto-detune | 536.353 ± 1.522 | 540.389 ± 1.269 | 4.035 ± 2.188 | +0.75% | 5.833 (9) | 0.002358 |
| extra-auto-amp-sustain | 396.773 ± 1.078 | 377.770 ± 2.605 | -19.002 ± 3.008 | -4.79% | -19.974 (9) | 1.469e-07 |
| extra-auto-osc-volume | 293.172 ± 0.266 | 266.327 ± 0.879 | -26.845 ± 0.925 | -9.16% | -91.803 (9) | 2.408e-13 |
| extra-auto-osc-tune | 302.438 ± 1.422 | 309.095 ± 1.438 | 6.657 ± 0.757 | +2.20% | 27.801 (9) | 8.321e-09 |

[[logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepare-shared.png|alt=準備処理を共有した改訂版]]

17ケースで有意短縮した。Cutoff／Resonance／Pan／Volume／Width／Oscillator Volumeは約9〜10%、Drive／Mixは約6%、Mod／Sustainは約3〜5%短縮した。固定音色7ケースも0.29〜0.77%短縮した。一方、Detune自動化は0.75%、Oscillator Tune自動化は2.20%有意に悪化した。

発振器の設定が変わらない自動化では準備を省く効果があるが、Detune／Tuneは毎サンプル準備が必要であり、この版でも悪化を解消できなかった。命令の共有だけでは全条件の改善にならないため、改訂版も採用しない。初版と改訂版の結果を分けて保持し、良いケースだけを採用判断へ抜き出さない。

[改訂版の全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O30-voice-prepared-input/voice-prepare-shared.json)
