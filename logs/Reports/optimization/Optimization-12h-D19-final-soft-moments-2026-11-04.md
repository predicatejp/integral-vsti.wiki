# D19: 統合後のSoft小振幅多項式と必要時F2

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

最終統合後へ元の小振幅P5・必要時F2案を適用すると、autoDrive/autoMixは10.49〜11.37%、Noise 0dBは6.84%短縮した。一方、Soft bassと高Gainなどに有意な悪化があり、採用しない。210音声条件のf64最大差は0.0001612163だった。f32は高振幅のDry混合で30条件が目標0.001を超え、最大差は0.0078125となった。

## 課題と変更

比較元は固定版 `5548de0`。Softの過去2入力と現在入力がすべて±0.4以内なら、既試験と同じ奇数5次近似をADAA2の対称多項式で直接評価する。MixやGainによる追加制限は設けない。一般経路へ戻った時だけ過去2入力のF2を復元する。`D1=0.9999785955104751/3`、`D3=−0.3322483648460848/10`、`D5=0.1193944644031754/21` を維持する。製品部分の増加は正味32行、テストを含む差分は97行追加・5行削除。

左右別の `integral_valid: [bool; 2]` を1項目追加し、Distortionは64から72 bytesになった。左右の入力履歴が一致するときは、既存の共有計算でvalid状態も揃える。

## 精度

DSPテストは99件成功した。独立した単体比較は10,209,057ステレオフレーム（境界610,632フレームを含む）と300,000履歴スナップショット。入力履歴と復元したF2はbit単位で一致し、単体の最大差は1.25804827759e-06だった。

| 条件群 | 条件数 | 最大差 f64 | 最大差 f32 | 目標超過 f32 |
|---|---:|---:|---:|---:|
| standard | 69 | 1.8180454727e-06 | 1.81794166565e-06 | 0 |
| stress | 12 | 4.00113527368e-05 | 4.00543212891e-05 | 0 |
| coherent | 18 | 0.000161216262729 | 0.000162124633789 | 0 |
| high-output | 63 | 8.06141513614e-05 | 0.0078125 | 20 |
| boundary | 24 | 0.000158479533454 | 0.00390625 | 10 |
| holdout | 24 | 7.98114068468e-06 | 7.9870223999e-06 | 0 |

通常・追加8条件は各44.1/48/96kHzで6秒、高DryとMix/Gain境界は各レート12秒。時間合わせ・振幅補正は行わず、最終左右サンプルの絶対差を測った。乱数の初期seedだけを両側で同じに固定した。

[[logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-high-output/absolute-error-f32.png|alt=高振幅Dryを含むf32誤差]]

## 固定した速度比較

内部名 `holdout` の追加8条件は、過去の試験で観測済みの補助条件であり、未使用データによる確認ではない。

標準23条件と追加8条件を別familyとして、各10ブロック測定した。seedは130109/130110。48kHz・256frames、4秒分生成、準備2秒、burn-in最低10msかつ1周、cooldown5秒、ブロック内は全ケース×前後を無作為順に実行する。対応のある両側t検定と各family内のHolm補正を使った。図の95%信頼区間は個別ケースの区間である。これらは最終9familyの採否測定とは別の追加実験である。

### 標準23条件

10ブロック、seed `130109`。有意短縮2件、有意悪化1件、差未検出20件。

[[logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-performance.png|alt=標準23条件の時間差]]

| ケース | Before mean ± SD ns | After mean ± SD ns | 差 mean ± SD ns | 時間差 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.390 ± 0.126 | 13.495 ± 0.106 | +0.105 ± 0.170 | +0.78% | 1.948 | 1 |
| saw-bass | 35.352 ± 0.055 | 35.297 ± 0.033 | -0.055 ± 0.060 | -0.16% | -2.887 | 0.323323 |
| triangle-pluck | 55.785 ± 0.116 | 56.145 ± 0.865 | +0.361 ± 0.895 | +0.65% | 1.275 | 1 |
| square-lead | 33.637 ± 0.124 | 33.601 ± 0.066 | -0.036 ± 0.167 | -0.11% | -0.675 | 1 |
| saw-chords | 187.676 ± 0.298 | 187.471 ± 0.093 | -0.204 ± 0.272 | -0.11% | -2.373 | 0.708872 |
| slow-pad | 281.469 ± 0.384 | 281.895 ± 1.268 | +0.426 ± 1.333 | +0.15% | 1.011 | 1 |
| three-osc-keys | 185.417 ± 2.536 | 184.488 ± 0.255 | -0.929 ± 2.608 | -0.50% | -1.127 | 1 |
| phase-mod-bell | 83.213 ± 0.499 | 82.581 ± 0.247 | -0.632 ± 0.615 | -0.76% | -3.250 | 0.190074 |
| soft-bass | 43.115 ± 0.081 | 44.287 ± 0.041 | +1.172 ± 0.095 | +2.72% | 39.124 | 4.86049e-10 |
| hard-lead | 35.749 ± 0.065 | 35.748 ± 0.034 | -0.001 ± 0.078 | -0.00% | -0.032 | 1 |
| idle-pad | 0.961 ± 0.002 | 0.965 ± 0.011 | +0.004 ± 0.011 | +0.46% | 1.274 | 1 |
| auto-cutoff | 220.459 ± 1.439 | 221.737 ± 5.231 | +1.278 ± 5.573 | +0.58% | 0.725 | 1 |
| auto-resonance | 239.320 ± 1.430 | 238.959 ± 1.467 | -0.361 ± 2.098 | -0.15% | -0.544 | 1 |
| auto-drive | 461.275 ± 1.320 | 408.844 ± 0.174 | -52.432 ± 1.356 | -11.37% | -122.264 | 1.9135e-14 |
| auto-mix | 459.074 ± 1.102 | 410.923 ± 1.601 | -48.151 ± 2.099 | -10.49% | -72.545 | 1.9988e-12 |
| auto-pan | 250.005 ± 1.183 | 249.651 ± 0.754 | -0.354 ± 1.651 | -0.14% | -0.678 | 1 |
| auto-volume | 235.453 ± 0.578 | 235.966 ± 1.922 | +0.513 ± 2.161 | +0.22% | 0.751 | 1 |
| auto-width | 241.760 ± 1.942 | 241.000 ± 0.433 | -0.760 ± 2.093 | -0.31% | -1.148 | 1 |
| auto-phase-mod | 150.313 ± 0.174 | 151.133 ± 0.699 | +0.819 ± 0.772 | +0.55% | 3.359 | 0.168181 |
| extra-auto-detune | 495.498 ± 3.368 | 494.306 ± 4.866 | -1.192 ± 6.581 | -0.24% | -0.573 | 1 |
| extra-auto-amp-sustain | 360.701 ± 2.967 | 360.770 ± 2.855 | +0.069 ± 4.097 | +0.02% | 0.053 | 1 |
| extra-auto-osc-volume | 263.758 ± 1.926 | 263.831 ± 0.521 | +0.073 ± 2.181 | +0.03% | 0.105 | 1 |
| extra-auto-osc-tune | 292.946 ± 0.841 | 294.230 ± 4.466 | +1.283 ± 4.540 | +0.44% | 0.894 | 1 |

[全ブロック・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-paired.json) / [実行記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-paired-execution.json) / [測定前ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-before.patch) / [測定後ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-after.patch)

### 追加8条件

10ブロック、seed `130110`。有意短縮2件、有意悪化4件、差未検出2件。

[[logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/holdout-performance.png|alt=追加8条件の時間差]]

| ケース | Before mean ± SD ns | After mean ± SD ns | 差 mean ± SD ns | 時間差 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| soft-noise0 | 94.580 ± 0.695 | 88.110 ± 0.586 | -6.470 ± 1.074 | -6.84% | -19.054 | 5.56509e-08 |
| soft-noise9 | 94.357 ± 0.838 | 104.833 ± 0.660 | +10.476 ± 0.747 | +11.10% | 44.332 | 5.28881e-11 |
| soft-stereo-normal | 193.426 ± 0.320 | 192.204 ± 3.697 | -1.222 ± 3.725 | -0.63% | -1.037 | 0.653393 |
| soft-stereo-drive | 190.951 ± 0.253 | 202.205 ± 1.614 | +11.254 ± 1.483 | +5.89% | 24.001 | 9.49237e-09 |
| soft-drive-8voices | 385.566 ± 6.261 | 408.473 ± 1.119 | +22.907 ± 6.479 | +5.94% | 11.181 | 4.20692e-06 |
| soft-drive-32voices | 1507.475 ± 2.058 | 1603.785 ± 5.352 | +96.309 ± 6.426 | +6.39% | 47.397 | 3.31942e-11 |
| soft-width | 326.551 ± 0.491 | 326.452 ± 1.685 | -0.099 ± 1.711 | -0.03% | -0.183 | 0.858878 |
| soft-pan | 336.510 ± 0.437 | 333.254 ± 0.427 | -3.256 ± 0.423 | -0.97% | -24.365 | 9.49237e-09 |

[全ブロック・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/holdout-paired.json) / [実行記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/holdout-paired-execution.json) / [測定前ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/holdout-before.patch) / [測定後ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/holdout-after.patch)

## 判断

D19はautoDrive 11.37%・autoMix 10.49%・Noise 0dB 6.84%の短縮を確認した。一方、Soft bass 2.72%、Noise 9dB 11.10%、高Gainの3条件5.89〜6.39%の悪化があり、f32の絶対誤差も30条件で目標を超えた。部分的な改善として記録し、採用しない。

## 再現資料

[候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/candidate.patch)、[事前計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/experiment-plan.json)、[標準23ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-23.rs)、[追加8ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/holdout-series.rs)、[精度集約](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/precision-summary.json)、[単体比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/component/accuracy.json)、[単体runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/compare_deferred.py)、[単体入力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/deferred-main.rs)、[DSPテスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/dsp-tests.log)を保存した。

音声の全値は[通常](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-standard/audio.json)、[急変](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-stress/audio.json)、[同位相](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-coherent/audio.json)、[高Dry](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-high-output/audio.json)、[Mix/Gain境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-boundary/audio.json)、[追加8条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-holdout/audio.json)に記録した。

### 固定ソースからの再実行

以下の資料はこの実験単独で再実行できる配置とする。Python環境にはNumPy・SciPy・Matplotlib、コンパイラーには測定JSONに記録したRustを用いる。公開リポジトリを `baseline/`、本ページの資料を `study/` に置き、同じ親ディレクトリで次を実行する。

```sh
git clone https://github.com/predicatejp/integral-vsti.git baseline
git -C baseline checkout 27ecc45e105abaab7497e26146ca5a6d0c68dce4
git clone --local baseline before
git clone --local baseline after
git -C before apply ../study/raw-before.patch
git -C after apply ../study/raw-after.patch
python -m venv .venv
.venv/bin/pip install numpy scipy matplotlib
```

[変更前の全src差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/raw-before.patch)と[変更後の全src差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/raw-after.patch)は、両方とも `27ecc45` に直接適用する。[候補だけの差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/candidate.patch)は途中の比較元からの差分として保存する。全srcのSHA256と基準への適用確認は[ソース指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/source-fingerprints.json)、静的テーブルのパス・SHA256は[静的データ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/static-data.json)にある。原始関数の定義は[変更前](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/soft-before.rs)と[変更後](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/soft-after.rs)で直接参照できる。生成済みテーブルは固定基準から復元でき、再生成時の超越関数丸めに依存しない。

[性能runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/bench_prebuilt.py)は[統計処理](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/bench-standard.py)を読み込む。以下はraw差分から復元したツリーへ決定的な初期seedだけを計測用に適用する。`--cpu` と `--build-cpu` は再実行環境で利用可能なCPU番号にする。

```sh
.venv/bin/python study/bench_prebuilt.py --before before --after after --harness study/standard-23.rs --output rerun/standard.json --deterministic --blocks 10 --seed 130109 --burn-in-ms 10 --cooldown-seconds 5 --rate 48000 --block 256 --audio-seconds 4 --cpu 0 --build-cpu 6
.venv/bin/python study/bench_prebuilt.py --before before --after after --harness study/holdout-series.rs --output rerun/holdout.json --deterministic --blocks 10 --seed 130110 --burn-in-ms 10 --cooldown-seconds 5 --rate 48000 --block 256 --audio-seconds 4 --cpu 0 --build-cpu 6
```

保存した `standard-before/after.patch` と `holdout-before/after.patch` は、初期seed固定を反映した実測ソースである。これらを基準へ直接適用する場合は対応する[実測標準ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-measured.rs)・[実測追加ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/holdout-measured.rs)を使い、`--deterministic` は付けない。元ハーネスと実測ハーネスのSHA256を測定JSONへ保存した。

音声は[音声比較runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio_compare.py)で比較する。6群すべてで `--stress` による初期seed固定を有効とし、明示したmainを実行する。次の表の `--harness`・`--main-source`・`--seconds` を組み合わせ、各群を44.1/48/96kHz・256framesで実行する。

| 群 | harness | main | 秒数 |
|---|---|---|---:|
| standard | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-23.rs) | [ordinary-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/ordinary-main.rs) | 6 |
| stress | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-23.rs) | [stress-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/stress-main.rs) | 6 |
| coherent | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-23.rs) | [coherent-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/coherent-main.rs) | 6 |
| high-output | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-23.rs) | [high-output-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/high-output-main.rs) | 12 |
| boundary | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-23.rs) | [moments-wet-boundary-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/moments-wet-boundary-main.rs) | 12 |
| holdout | [holdout-series.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/holdout-series.rs) | [ordinary-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/ordinary-main.rs) | 6 |

```sh
.venv/bin/python study/audio_compare.py --before before --after after --output rerun/audio-standard --harness study/standard-23.rs --main-source study/ordinary-main.rs --stress --seconds 6 --rates 44100 48000 96000 --block 256
.venv/bin/python study/compare_deferred.py --before before --after after --output rerun/component
.venv/bin/python study/plot_performance.py --data study --study D19
```

音声比較runnerは全音声差・f32変換後の差・最悪区間の図も生成する。[性能図の再生成プログラム](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/plot_performance.py)は保存済みの生データだけを読む。群ごとの実行時間とコマンドは[精度実行記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/precision-execution.json)、性能の集約は[性能集約](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/performance-summary.json)に保存した。

### 保存した補助図・実行ログ

| 群 | f64絶対差 | f32絶対差 | 最悪区間 | 実行ログ |
|---|---|---|---|---|
| standard | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-standard/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-standard/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-standard/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-standard.log) |
| stress | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-stress/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-stress/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-stress/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-stress.log) |
| coherent | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-coherent/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-coherent/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-coherent/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-coherent.log) |
| high-output | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-high-output/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-high-output/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-high-output/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-high-output.log) |
| boundary | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-boundary/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-boundary/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-boundary/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-boundary.log) |
| holdout | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-holdout/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-holdout/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-holdout/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/audio-holdout.log) |

[標準の生ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/standard-paired-execution.log)、[追加8条件の生ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/holdout-paired-execution.log)、[単体比較の生ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/component/accuracy.log)、[単体実行ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/component-execution.log)、[ビルド指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/prepared-builds.json)、[ビルド記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/prepare-builds.log)、[保全ファイル一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/preservation-manifest.json)。

作業時点の証拠: [初期準備差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D19-final-soft-moments/candidate-4b-preparation.patch)。
