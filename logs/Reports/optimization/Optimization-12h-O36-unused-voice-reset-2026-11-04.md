# O36: 未使用Voiceに残る停止通知の時刻を回復する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 独立レビューで見つかった問題

未使用Voiceを省く最適化と、Envelopeのノート通知を次のサンプルまで遅らせる処理が干渉していた。stop後はused_voicesが0となり、音声時間が進んでも未使用VoiceのRESETが消化されない。その後の同時刻Note On→Note Offが、実際には過去のstopと同時刻の操作として扱われ、ノートが消える。

最小再現は、Sine presetのreleaseだけ100 msへ変更し、stop→64サンプル生成→同時刻Note On/Off→64サンプル生成である。main 27ecc45はpeak=0.703042411350863、発音数1。修正前8c9754dはpeak=0、発音数0となった。Polyphonyを縮小して停止した枠を再拡大し、未使用のまま時間を進めた場合にも同じ問題がある。

通常のscalar対series比較は、両方がused_voicesの省略を共有する。今回は参照側で全Polyphony枠を毎サンプル処理し、発振器の準備maskも毎回破棄して検証したため、この差を検出できた。

## 修正

SynthesizerStateへboolを1つ加え、stopまたはPolyphony拡大後に、未使用範囲のVoiceを最初の有効サンプルで1回だけ通常生成する。これにより音量とカットオフの両Envelopeの遅延停止が、本来の時刻に消化される。通常の生成入口にはboolのifを置き、処理本体をcold helperへ分離する。

0長では処理せず、内部入口の不正レートでは保留を維持する。有効レートはVoiceと同じ「有限かつ正数」。同sampleのstop→On→Offは、元のとおり無音になる。停止から1サンプル以上進んだ後のOn→Offだけがreleaseを生成する。

src/synth.rsの本体は28行追加、回帰テストは55行追加。SynthesizerStateは114,408 bytesのままである。Voice配列と全f64設定のoffsetも維持し、末尾の1-byteフィールド2つだけが1 byte移動した。

## 時刻と状態の検証

[[logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-boundaries.png|alt=停止・拡大後の同時刻ノート]]

stop／Polyphony再拡大それぞれについて、同sample、0長、有効1サンプル、64サンプル、不正レートだけ、不正レートから復帰後の有効1サンプルを確認した。修正後の12条件はmainの出力ピークと発音数にすべて一致した。恒久回帰テストでもこの組合せを検証する。

独立した無作為境界試験は30,000区間・983,476 frames。Polyphony増加2,593回／減少2,584回、stop 5,968回、レート変更1,305回、有効Note 21,060回／不正Note 2,967回を含む。5波形・3位相モード・ユニゾン・Modの0跨ぎ・消音・フィルタ・Clipperを変更する。操作順と初期乱数状態を固定した。修正前は参照との発音数不一致が2,648区間、修正後は0区間で、f64／f32最大誤差とf64のbit差も0となった。

同試験では、構築後の設定・ノート・レート変更・停止・音声生成をGlobalAllocで監視し、alloc／alloc_zeroed／realloc／deallocはすべて0回だった。通常の69音声条件・12急変条件・9可変系列条件も、修正前8c9754dとの比較でf64／f32の数値が全サンプル一致した。112テストとClippyが成功した。

## 残りの契約の確認

used_voices≤Polyphony≤32と次の割当IDの範囲を、無作為試験の全区間で検証した。準備maskは、Note On・stop・レート・Phaseで全体、Waveform・Unison・Detune・Tuneで対象発振器、Modの0跨ぎで受信側を失効させる。Envelopeのactiveは通常更新ではfalseからtrueへ戻らず、再発音はNote Onの準備失効を通る。

VSTの同位置ではパラメーターを適用してからノートを処理し、0長フラッシュでも値を受理する。高速整数変換へ渡す値は、ホスト値の検証とVoiceの有限周波数生成を経由する。SSE2の左右処理は互いに独立した2要素配列を使い、対応するx86_64の命令範囲で実行する。DSPの動的確保は初期化時のSynthesizer構築に置かれ、サンプル処理の表は静的データを参照する。

## 処理時間

正しさを回復する必須修正として評価した。比較元8c9754d、Intel Core i9-14900K、CPU0固定、Rust 1.99.1、48 kHz・256 frames・4秒分生成。23ケース×10ブロック、各実行10 ms以上burn-in、ブロック間5秒、事前seed703657。各ブロック内で変更前後を無作為順に実行し、対応のある両側t検定と23ケースのHolm補正を使用した。±は標準偏差。すべての測定を保持した。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.109 ± 0.127 | 13.376 ± 0.111 | 0.267 ± 0.184 | +2.04% | 4.581 (9) | 0.03048 |
| saw-bass | 35.329 ± 0.312 | 35.483 ± 0.530 | 0.154 ± 0.413 | +0.44% | 1.181 (9) | 1 |
| triangle-pluck | 56.099 ± 0.579 | 56.613 ± 1.532 | 0.514 ± 1.681 | +0.92% | 0.966 (9) | 1 |
| square-lead | 33.852 ± 0.318 | 33.740 ± 0.210 | -0.112 ± 0.343 | -0.33% | -1.030 (9) | 1 |
| saw-chords | 188.271 ± 0.623 | 188.414 ± 1.344 | 0.142 ± 1.468 | +0.08% | 0.307 (9) | 1 |
| slow-pad | 281.808 ± 0.709 | 281.831 ± 1.339 | 0.023 ± 0.899 | +0.01% | 0.081 (9) | 1 |
| three-osc-keys | 185.140 ± 0.406 | 185.430 ± 1.126 | 0.290 ± 1.121 | +0.16% | 0.818 (9) | 1 |
| phase-mod-bell | 83.066 ± 0.671 | 83.881 ± 3.264 | 0.815 ± 3.409 | +0.98% | 0.756 (9) | 1 |
| soft-bass | 43.012 ± 0.113 | 43.462 ± 0.553 | 0.450 ± 0.553 | +1.05% | 2.572 (9) | 0.6319 |
| hard-lead | 36.119 ± 0.488 | 35.924 ± 0.211 | -0.195 ± 0.407 | -0.54% | -1.514 (9) | 1 |
| idle-pad | 0.965 ± 0.007 | 0.966 ± 0.004 | 0.001 ± 0.009 | +0.10% | 0.343 (9) | 1 |
| auto-cutoff | 220.853 ± 1.115 | 222.976 ± 5.996 | 2.123 ± 6.303 | +0.96% | 1.065 (9) | 1 |
| auto-resonance | 238.987 ± 1.349 | 239.733 ± 1.554 | 0.746 ± 1.757 | +0.31% | 1.342 (9) | 1 |
| auto-drive | 460.769 ± 0.985 | 460.757 ± 0.654 | -0.013 ± 0.911 | -0.00% | -0.044 (9) | 1 |
| auto-mix | 458.723 ± 0.555 | 459.117 ± 0.816 | 0.394 ± 0.859 | +0.09% | 1.451 (9) | 1 |
| auto-pan | 249.103 ± 0.572 | 250.986 ± 2.202 | 1.884 ± 2.341 | +0.76% | 2.544 (9) | 0.6319 |
| auto-volume | 235.164 ± 0.691 | 235.758 ± 0.963 | 0.594 ± 0.532 | +0.25% | 3.529 (9) | 0.1414 |
| auto-width | 241.167 ± 0.911 | 242.668 ± 1.978 | 1.501 ± 2.234 | +0.62% | 2.125 (9) | 1 |
| auto-phase-mod | 150.348 ± 0.574 | 151.182 ± 1.776 | 0.834 ± 1.819 | +0.56% | 1.450 (9) | 1 |
| extra-auto-detune | 493.094 ± 4.500 | 495.289 ± 5.518 | 2.195 ± 8.469 | +0.45% | 0.820 (9) | 1 |
| extra-auto-amp-sustain | 362.660 ± 2.697 | 361.252 ± 4.110 | -1.408 ± 4.919 | -0.39% | -0.905 (9) | 1 |
| extra-auto-osc-volume | 263.625 ± 0.633 | 263.651 ± 0.681 | 0.026 ± 0.735 | +0.01% | 0.113 (9) | 1 |
| extra-auto-osc-tune | 292.498 ± 0.838 | 293.004 ± 1.042 | 0.505 ± 0.979 | +0.17% | 1.633 (9) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset.png|alt=停止通知を時刻どおり処理する修正のCPU負荷]]

22ケースでは差を検出せず、Sineで2.04%の有意な増加があった。停止後のノートを失う問題を修正するため採用する。

実装commit: `02baa98405b3aeb230e2e96ac225b642f6c1d4c7`。

[全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset.json) / [差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset.patch) / [mainと12境界比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-boundaries.json) / [最小再現](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/final8c-idle-noteoff.rs) / [境界再現コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-boundaries.rs) / [State配置](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-layout.json) / [修正前の独立試験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/final8c-synth-bounds.json) / [修正後の独立試験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-synth-bounds.json) / [69音声条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-standard/audio.json) / [12急変条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-stress/audio.json) / [9系列条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-batch/audio.json)

独立試験は[検証スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-review-helper.py)と[読込ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/unused-reset-review-harness.rs)で再実行できる。スクリプトへ、ハーネスを置いた作業ディレクトリ、対象checkout、結果ディレクトリ、結果名を順に渡す。検証用コピーは一時ディレクトリへ作成して終了時に消去する。


## MiriによるunsafeとSSE2の確認

nightly-2026-10-18（Miri 0.1.0、8006091eb7）でCPU4へ固定し、`-Zmiri-strict-provenance`、1テストスレッドで検証した。FilterのSSE2左右処理9件、Oscillatorの境界11件、未使用停止通知とVoiceの不正レートを各1件、計22件が成功した。長いDFT応答検証は既存のcfg(miri)指定でignoreされた。

Voiceの不正レート試験は、最初に独立してwarm-upした2個体の出力比較で1 ULP（約1.39×10⁻¹⁷）の差を報告した。Miriは精度が規定されない数学関数へ追加の丸め誤差を与える。[公式の設定説明](https://github.com/rust-lang/miri#miri--z-flags-and-environment-variables)に従い、追加の丸め誤差だけを無効化すると元テストが成功することを確認した。

比較の目的は不正入力が状態を変更しないことなので、1個体をwarm-upした後でCloneし、同一の初期状態から比較するテストへ修正した。出力の完全一致条件を維持したまま、通常の追加丸め誤差を有効にしたMiriで成功した。修正はsrc/voice.rsのテスト+6／−7行、commit `d98d5fc1024e458477587a5f1836c07f5a3ad77d`。対象のネイティブテスト・Clippy・fmtも成功した。

| 対象テスト | 最終結果 |
|---|---|
| `filter::tests::bypass_is_exact_and_drops_old_tail` | 成功 |
| `filter::tests::cached_coefficients_match_direct_calculation_during_modulation` | 成功 |
| `filter::tests::extremes_and_modulation_remain_finite` | 成功 |
| `filter::tests::frequencies_are_clamped_inside_filter_without_changing_input` | 成功 |
| `filter::tests::invalid_values_do_not_poison_state` | 成功 |
| `filter::tests::silence_keeps_tails_and_clears_unused_stages` | 成功 |
| `filter::tests::state_survives_parameter_changes_and_unused_stage_is_cleared` | 成功 |
| `filter::tests::stereo_channels_share_coefficients_but_not_history` | 成功 |
| `filter::tests::svf_outputs_share_state_and_accept_samplewise_modulation` | 成功 |
| `oscillator::adaa::tests::folded_lookup_covers_valid_phase_endpoints` | 成功 |
| `oscillator::tests::cached_increments_follow_samplewise_input_changes_without_resetting_phase` | 成功 |
| `oscillator::tests::frequency_changes_preserve_phase_and_modulation_is_not_accumulated` | 成功 |
| `oscillator::tests::inactive_samples_preserve_phase_and_silent_active_samples_advance` | 成功 |
| `oscillator::tests::invalid_inputs_preserve_state_and_never_emit_nonfinite_samples` | 成功 |
| `oscillator::tests::phase_modes_apply_only_at_note_on_and_cover_all_unison_phases` | 成功 |
| `oscillator::tests::phase_wraps_at_and_above_the_sample_rate` | 成功 |
| `oscillator::tests::table_endpoints_and_quadrant_edges_are_continuous` | 成功 |
| `oscillator::tests::unison_selects_each_band_after_detune_and_refreshes_on_input_changes` | 成功 |
| `oscillator::tests::waveform_changes_and_gate_preserve_phase` | 成功 |
| `oscillator::wavetable::tests::generated_table_positions_fit_fast_integer_conversion` | 成功 |
| `synth::tests::unused_stop_is_consumed_only_after_a_valid_sample` | 成功 |
| `voice::tests::invalid_series_rate_preserves_voice_state` | 成功 |

[Miri結果一覧・環境](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/miri-dsp-results.json) / [Filterログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/miri-filter.log) / [Oscillator等の初回ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/miri-oscillator.log) / [元Voiceテストの失敗](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/miri-voice-original-alone.log) / [追加丸め誤差だけを無効化した対照](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/miri-voice-no-extra-rounding.log) / [Clone後の通常Miri](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/miri-voice-cloned.log) / [テスト修正](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O36-unused-voice-reset/miri-test-fix.patch)
