# Limiter: 先読み長と平滑化の実験

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Limiter](Effects-Limiter-2026-11-05)

同じサンプル上限でも、先読みの有無と長さで低周波の歪み、過渡音のゲイン、遅延が変わった。48 kHz・stereo max-link・f64・ceiling −1 dBFS・release 100 msを基本とする。

## インパルスとバースト

孤立インパルス、80 Hzバースト、持続する1 kHz音を入力した。0 ms版は即時に制限し、1 ms版は48サンプル、5 ms版は240サンプル遅れて出力する。先読み版では入力ピークが出力へ到着する前にゲインを下げる。

[[logs/assets/effects-2026-11-05/dynamics/results/initial-audio/limiter-transients.png|alt=インパルスとバースト]]

数学的なサンプル上限と、演算上の丸め差を分けて確認した。この過渡音試験の最大サンプル超過は丸めの範囲にあり、後述のtrue-peak超過とは区別する。出力を後段でクリップして超過を隠す処理は使っていない。

## 定常80 Hzでの歪み

ピーク振幅2の正弦波を3秒入力し、最終1秒をcoherent FFTで測定した。THDはNyquist未満の整数倍高調波を基本波に対する比で表す。

| 方式 | lookahead | THD | 所有メモリ |
|---|---:|---:|---:|
| instant | 0 ms | -42.11 dB | 424 bytes |
| box | 1 ms | -47.91 dB | 3,480 bytes |
| triangle | 1 ms | -47.38 dB | 3,480 bytes |
| compensated | 1 ms | -47.61 dB | 3,480 bytes |
| box | 5 ms | -100.14 dB | 15,768 bytes |
| triangle | 5 ms | -99.91 dB | 15,768 bytes |
| compensated | 5 ms | -84.07 dB | 15,768 bytes |

所有メモリは試作オブジェクトとheapの実測容量で、共通構造に置いた未使用チャンネル・平均窓も含む。方式に本質的な最小容量とは区別する。最大値queueは先読み長に比例し、即時版は音声先読みを必要としない。

[[logs/assets/effects-2026-11-05/dynamics/results/initial-audio/limiter-tone-distortion.png|alt=周波数別の歪みとtrue peak]]

この80 Hz条件では5 msの最大値窓が振幅の山を保持する時間を延ばし、ゲインの周期内変動を大きく減らした。BoxとTriangleは同じ支持長でもFIRの重みが異なり、常にTriangleの方が歪みが小さいという結果ではない。補償IIRはlookaheadからattack係数を定めるため、FIR2方式と応答の形が異なる。

## True peakの観測

出力を16倍、過渡音については64倍でも再構成した。再構成FIRは `firwin(128×倍率+1, 1/倍率, Kaiser β=12)`。定常正弦波は周期パディングを使い、切出し端点を0につなぐことによる人工的なピークを除いた。有限FIR・有限倍率の最大値はtrue peakの推定値として扱う。

sample ceilingが守られていても、サンプル間の波形が上限を超える場合がある。この区別を明確にするため、[定常正弦波による検出器実験](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-TruePeak-2026-11-05)では、EBU Tech 3341のTest15〜19にある周波数・振幅・位相を用いた無窓sin波を合成し、冒頭64sampleを除いた値を既知の振幅と照合した。

## パラメーター急変

図上段のCompressorはthresholdとattack/release、下段のLimiterはrelease・ceiling・入力gainを段差変更し、内部履歴を維持して処理した。各変更点の設定は既定値を基に当該項目だけを上書きするため、前の変更項目は既定値へ戻る。処理Stateは継続する。全出力は有限だった。時変パラメーターをそのまま変えればゲインに段差が生じる場合があり、音響上の平滑化と数値的な安定性を別の観点で扱う。

[[logs/assets/effects-2026-11-05/dynamics/results/initial-audio/parameter-steps.png|alt=パラメーター急変]]

## 再現資料

[全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/metrics.json)、[評価コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/analyze_initial.py)、[Rust処理器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/snapshots/initial/dynamics.rs)、[CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/snapshots/initial/main.rs)。全サンプルは[過渡音](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/limiter-transients.npz)、[40 Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/limiter-tone-40.npz)、[80 Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/limiter-tone-80.npz)、[1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/limiter-tone-1000.npz)、[19 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/limiter-tone-19000.npz)、[急変](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/parameter-steps.npz)へ保存した。3レートのsample ceilingを含む[テスト結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/prototype-tests.log)と、[処理中の確保0回の検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/allocations.json)も保存した。

## 高音の非基本波残差

19 kHzの2倍以上の高調波は48 kHzのNyquistより上なので、Nyquist未満の倍音だけを足すTHDでは評価できない。別指標として、基本波bin以外の全FFT成分のRMSを基本波RMSで割った値を示す。折り返された非線形成分に加え、過渡の残りと数値誤差も含むため、純粋なエイリアス量とは呼び分ける。

[[logs/assets/effects-2026-11-05/dynamics/results/initial-audio/high-tone-residual.png|alt=19kHzの全帯域残差]]

[全数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/high-tone-residual.json)、[図の再生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/refresh_initial_figures.py)。THD図・残差図は−130dB以下を下向きマーカーで示し、下限より小さい数値もJSONへ保持した。
