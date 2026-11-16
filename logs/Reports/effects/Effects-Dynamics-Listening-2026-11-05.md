# Compressor / Limiter: 同じ平均減衰量で聴く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](https://github.com/predicatejp/integral-vsti/wiki/Effects-2026-11-05) / [Compressor](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-2026-11-05) / [Limiter](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-2026-11-05)

同じ合成プラック・持続コード・低音を、Dryと7つの処理へ通した。音のある区間の平均gain reductionを6dBへ校正し、検出・回復曲線による違いを聴けるようにした。全WAVは48kHz・stereo・32bit float、16.75秒。

## 聴取ファイル

| ファイル | 処理 | 校正した値 | 出力側補正 |
|---|---|---:|---:|
| [dry](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/00-dry.wav) | 原音 | — | 0dB |
| [peaklog](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/01-peaklog.wav) | Peak / dB gain reduction AR | Threshold -21.862972dB | +6.000000dB |
| [peaklinear](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/02-peaklinear.wav) | Peak / linear detector AR | Threshold -21.411088dB | +6.000000dB |
| [rmsiir](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/03-rmsiir.wav) | RMS IIR / max-after | Threshold -23.024061dB | +6.000000dB |
| [rmswindow](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/04-rmswindow.wav) | RMS 20ms窓 / max-after | Threshold -23.111451dB | +6.000000dB |
| [decoupled](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/05-decoupled.wav) | Peak / dB decoupled | Threshold -19.491656dB | +6.000000dB |
| [box](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/06-box.wav) | Limiter / amplitude Box | Input Gain 14.211829dB | -8.211829dB |
| [invbox](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/07-invbox.wav) | Limiter / inverse-amplitude Box | Input Gain 14.894064dB | -8.894064dB |

全8本の最後に共通で-4.297047dBのtrimを掛け、最大sample peakを0.8へ置いた。各ファイルを個別のRMSやpeakで正規化していない。

## 区間と揃えた条件

| 区間 | 開始 | 終了 |
|---|---:|---:|
| pluck | 0.25s | 5.25s |
| chord | 5.75s | 10.75s |
| bass | 11.25s | 16.25s |

Compressorはratio4、knee6dB、attack10ms、release100ms、makeup0を共通とし、Thresholdだけを調整した。RMSは左右を別々に検出した後で最大値を選ぶ。Peak方式は検出前に左右最大値を選ぶ。Limiterはceiling−1dB、先読み5ms、release100msを共通とし、Input Gainだけを調整した。

5msごとの入力RMSが−45dBFS以上の区間をactiveとし、その区間の`−20log10(gain)`の算術平均を6dBへ合わせた。22回の二分探索を行い、今回の平均GRの最大校正誤差は4.03e-06dBだった。

Wetには共通+6dBを補い、Limiterでは先に加えたInput Gainを出力側で相殺した。聴取時だけ整数遅延を補正してDryと時間を揃えた。共通入力は1本のNPZへ分離し、各方式のNPZには元の遅延付き出力と左右共通gain1列を保持する。補正後の波形は設定倍率と整数遅延から復元できる。

## 聴き比べる観点

[[logs/assets/effects-2026-11-05/dynamics/results/listening/gain-reduction.png|alt=時間ごとの減衰]]

プラックの立ち上がり、次の音までの回復、持続コードの揺れ、低音の周期に伴う変化を比較できる。同じattack/releaseのノブ値でも、平滑化する量や段数が違うと同じ応答にはならない。Limiterは無限ratioの上限制御なので、Compressorと同じ曲線を得る設定ではない。

[[logs/assets/effects-2026-11-05/dynamics/results/listening/levels.png|alt=RMSとpeak]]

平均GRを揃えても、音が強い時刻にどれだけ減衰するかでRMSは変わる。この校正は聴感上の音量一致を保証せず、聴取結果の優劣を先に決めるものではない。

## 再現資料

[全設定・校正過程・区間別RMS/peak・WAV hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/listening.json)、[事前方針](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/listening/PLAN.md.txt)、[音源生成・校正・WAV作成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/listening/render_listening.py)、[手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/listening/README.md.txt)、[本文と配布ZIPの生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/listening/publish_summary.py)、[圧縮したf64資料から全WAVを復元照合するコード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/listening/check_reconstruction.py)、[全8本のbit一致結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/reconstruction-check.json)。

Rust coreは[Compressor](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/stereo-link/dynamics.rs)と[Limiter](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/inverse-limiter/dynamics.rs)。既存CLIを使用し、入力生成と校正は処理外で実施した。

共通入力: [input](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/input.npz)。各処理後波形: [peaklog](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/peaklog.npz)、[peaklinear](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/peaklinear.npz)、[rmsiir](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/rmsiir.npz)、[rmswindow](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/rmswindow.npz)、[decoupled](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/decoupled.npz)、[box](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/box.npz)、[invbox](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/listening/invbox.npz)。
