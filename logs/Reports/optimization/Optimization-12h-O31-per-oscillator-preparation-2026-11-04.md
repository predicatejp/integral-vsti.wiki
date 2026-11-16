# O31: 変更した発振器だけを再準備する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と方法

[O30](Optimization-12h-O30-voice-prepared-input-2026-11-04)では、発振器の設定が変わらないオートメーション中の照合を省けたが、Tune／Detuneを変えるケースで悪化が残った。1個のboolで3発振器をまとめて管理するため、1基だけの設定変更でも3基の準備を呼び直していた。

準備状態を1 byteの3 bitへ変更する。Osc1のWaveform／Unison／Detuneはbit 0、Osc2／3のWaveform／Tuneは該当bit、Modの有効／無効は変調を受けるOscのbitだけを失効させる。Note On、stop、レート、共通Phaseの変更は3 bit全てを失効させる。発振器自身の状態や波形生成式を複製せず、O30で分離したprepare_sampleを必要な基だけ呼ぶ。

Stateのサイズは変更前後ともVoiceState／Voice各3560 bytes。本体差分は2ファイルで+49／−33行。設定反映後は、同じ準備済み生成入口を使う。

## 省略を確認した処理

生成されたscalar Voiceには `bt` による該当bitの検査と、準備済みなら `prepare_sample` のcallを飛ばす分岐がある。静的命令数は基準2314→2081。これは実行命令数やCPU時間の代わりとなる測定ではない。

一時的にprepare_sampleの呼出回数だけを数える検証を行い、次の回数を確認した。実行時間の測定にはこのカウンターを入れていない。

| 変更 | O30共有版 | 3bit版 |
|---|---:|---:|
| Note On | 3 | 3 |
| 変更なし | 0 | 0 |
| Osc1 Detune／Unison | 3 | 1 |
| Osc2 Tune | 3 | 1 |
| 共通Phase | 3 | 3 |
| 片側Modの有効化 | 3 | 1 |
| 有効なModの深度だけ変更 | 0 | 0 |
| 両側Modの有効／無効切替 | 3 | 2 |
| Osc2 Volume | 0 | 0 |
| サンプルレート | 3 | 3 |

## 精度

109テストとClippyが成功した。69標準/control条件と9可変長・ノート境界条件では、f64／f32とも全サンプルの数値が一致した。3 Phase×40区間にTune、Detune、Unison、Waveform、Mod、Phase、レートの単独変更を加えた比較でも、新しいmask以外の既存全DSP Stateフィールドが一致した。全Stateは固定seedのDebug表現で比較し、未初期化paddingを読んでいない。

EnvelopeのactiveはNote Onで有効になり、release完了時に無効へ遷移する。完了後にAHDSRを変更してもactiveは復活しない。このため再発音で必要な再準備はNote Onの全bit失効が受け持つ。

[測定ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask.patch) / [準備回数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask-invocations.json) / [命令数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask-assembly.json) / [Stateサイズ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask-size.json) / [全State比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask-state.json) / [69音声条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask-standard/audio.json) / [9境界条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask-stress/audio.json)


## 性能

比較元は8123d26。Intel Core i9-14900K、CPU0固定、Rust 1.99.1、48 kHz・256 frames・4秒分生成。23ケース×10ブロックで変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。事前に固定したseedは703593。対応のある両側t検定と23ケースのHolm補正。±は標準偏差。全測定を保持し、外れた値も除外しない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 14.547 ± 0.078 | 13.474 ± 0.382 | -1.073 ± 0.369 | -7.38% | -9.203 (9) | 8.534e-05 |
| saw-bass | 35.477 ± 0.403 | 35.317 ± 0.119 | -0.160 ± 0.435 | -0.45% | -1.159 (9) | 1 |
| triangle-pluck | 56.472 ± 0.697 | 56.344 ± 1.027 | -0.128 ± 1.194 | -0.23% | -0.339 (9) | 1 |
| square-lead | 33.856 ± 0.050 | 33.899 ± 0.455 | 0.043 ± 0.457 | +0.13% | 0.296 (9) | 1 |
| saw-chords | 188.870 ± 1.495 | 188.111 ± 1.452 | -0.760 ± 1.502 | -0.40% | -1.599 (9) | 1 |
| slow-pad | 283.385 ± 1.761 | 281.095 ± 0.607 | -2.290 ± 1.559 | -0.81% | -4.646 (9) | 0.01208 |
| three-osc-keys | 186.068 ± 1.602 | 185.232 ± 1.383 | -0.836 ± 1.229 | -0.45% | -2.149 (9) | 0.5409 |
| phase-mod-bell | 106.610 ± 0.958 | 106.181 ± 0.351 | -0.428 ± 1.033 | -0.40% | -1.311 (9) | 1 |
| soft-bass | 44.837 ± 0.186 | 44.758 ± 0.092 | -0.079 ± 0.161 | -0.18% | -1.555 (9) | 1 |
| hard-lead | 39.144 ± 0.048 | 39.137 ± 0.347 | -0.007 ± 0.363 | -0.02% | -0.058 (9) | 1 |
| idle-pad | 0.963 ± 0.006 | 0.966 ± 0.008 | 0.003 ± 0.009 | +0.30% | 0.995 (9) | 1 |
| auto-cutoff | 243.584 ± 0.820 | 221.019 ± 2.324 | -22.565 ± 2.401 | -9.26% | -29.714 (9) | 5.139e-09 |
| auto-resonance | 264.194 ± 2.849 | 239.158 ± 1.001 | -25.036 ± 2.910 | -9.48% | -27.208 (9) | 1.067e-08 |
| auto-drive | 486.982 ± 2.730 | 458.920 ± 0.962 | -28.062 ± 2.117 | -5.76% | -41.912 (9) | 2.749e-10 |
| auto-mix | 484.688 ± 0.529 | 458.232 ± 3.716 | -26.455 ± 3.638 | -5.46% | -22.996 (9) | 4.492e-08 |
| auto-pan | 274.104 ± 3.779 | 248.181 ± 0.327 | -25.923 ± 3.777 | -9.46% | -21.707 (9) | 7.048e-08 |
| auto-volume | 260.352 ± 1.916 | 235.426 ± 0.845 | -24.925 ± 2.054 | -9.57% | -38.381 (9) | 5.495e-10 |
| auto-width | 267.275 ± 2.017 | 243.506 ± 2.102 | -23.769 ± 1.880 | -8.89% | -39.975 (9) | 4.009e-10 |
| auto-phase-mod | 156.654 ± 1.584 | 153.729 ± 0.489 | -2.926 ± 1.653 | -1.87% | -5.598 (9) | 0.003686 |
| extra-auto-detune | 538.064 ± 3.167 | 513.851 ± 5.251 | -24.213 ± 7.106 | -4.50% | -10.775 (9) | 2.683e-05 |
| extra-auto-amp-sustain | 398.882 ± 6.113 | 379.533 ± 5.370 | -19.348 ± 5.810 | -4.85% | -10.531 (9) | 3.018e-05 |
| extra-auto-osc-volume | 293.660 ± 1.437 | 268.485 ± 0.905 | -25.175 ± 1.193 | -8.57% | -66.704 (9) | 4.443e-12 |
| extra-auto-osc-tune | 303.198 ± 1.930 | 296.358 ± 2.130 | -6.839 ± 1.429 | -2.26% | -15.130 (9) | 1.57e-06 |

[[logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask.png|alt=発振器別の準備キャッシュ]]

14ケースで有意短縮し、有意な悪化はなかった。O30で悪化したDetuneは4.50%、Oscillator Tuneは2.26%短縮した。Cutoff／Resonance／Pan／Volume／Width／Oscillator Volumeは約9%、Drive／Mix／Sustainは約5%、Modは1.87%短縮した。Sineは7.38%、padは0.81%短縮した。残る9ケースでは差を検出しなかった。

この構成を採用候補とする。最終コミットは `0b7e1dd04758aa1738a41a7d0684e67e099e9ef9`。測定後に既存の境界テストへ単独setter変更とレート変更を17行追加し、準備・生成の責務を表すコメントを整理した。最終差分は本体+51／−36行、テスト+17行で、109テストとClippyが成功した。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask.json) / [最終候補の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/voice-prepare-mask-final.patch)


## 統合後の独立境界検証

PM系列化と統合した `0faf609` を対象に、キャッシュを利用する系列処理と、毎サンプルで全3基の準備を強制するscalar参照を比較した。100,000区間・3,019,881 samplesで、Note On／Off、stop、ゼロ長、1〜127 samplesの区間、5波形、3 Phase、1〜7 Unison、極小値を含むDetune、Modの有効／無効、Tune、音量、フィルタ、AHDSR、5種類のレートを切り替えた。active→inactiveを6,693回、逆を6,694回通過した。

最終波形はf64の `to_bits` まで一致し、f64／f32の最大絶対差は0だった。全Stateフィールドの比較では、22,274区間でinactiveの `OscillatorInput.phase_modulated` だけが異なった。scalarは発音していない間この入力boolを保持し、pipelineは現在の設定へ揃える。次のNote Onは全準備bitを失効させるため、この差は発音時の履歴や音声へ持ち越されない。この入力boolと新しい準備maskを除けば、位相・乱数・ADAA履歴・フィルタ・両Envelopeを含む全フィールドが一致した。

[独立検証結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O31-per-oscillator-preparation/integrated-mask-review.json)
