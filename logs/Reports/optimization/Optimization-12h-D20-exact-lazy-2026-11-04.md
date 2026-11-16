# D20: 既存の直接式を使ったF2の遅延生成

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

既存の同一セル・完全飽和の出力式を保持し、一般差商へ戻るまでF2の生成を遅らせた。210条件の音声と約1021万ステレオフレームの単体比較で、出力は元の実装とbit単位まで一致した。速度は追加8条件すべてで4.92〜15.08%悪化し、採用しない。

## 課題と変更

比較元は固定版 `f275c9d`。入力3点を同じ3回の `>` 比較で並べ替え、F2の代わりに元位置0/1/2を一緒に移動する。既存の符号折返し、`a >= 16`、`local_second` の順と式を使い、F2を要する一般差商だけを遅延生成の対象とする。直接式が使えなくなった時点で、過去2入力からF2を復元する。一般差商と近接点求積の数式は維持する。2ファイル54行追加・34行削除（正味20行）。

左右別の `integral_valid: [bool; 2]` を1項目追加し、Distortionは64から72 bytesになった。左右の入力履歴が一致するときは、既存の共有計算でvalid状態も揃える。

## 精度

DSPテストは98件成功した。独立した単体比較は10,209,057ステレオフレーム（境界610,632フレームを含む）と300,000履歴スナップショット。入力履歴と復元したF2はbit単位で一致し、単体の最大差は0だった。

| 条件群 | 条件数 | 最大差 f64 | 最大差 f32 | 目標超過 f32 |
|---|---:|---:|---:|---:|
| standard | 69 | 0 | 0 | 0 |
| stress | 12 | 0 | 0 | 0 |
| coherent | 18 | 0 | 0 | 0 |
| high-output | 63 | 0 | 0 | 0 |
| boundary | 24 | 0 | 0 | 0 |
| holdout | 24 | 0 | 0 | 0 |

通常・追加8条件は各44.1/48/96kHzで6秒、高DryとMix/Gain境界は各レート12秒。時間合わせ・振幅補正は行わず、最終左右サンプルの絶対差を測った。乱数の初期seedだけを両側で同じに固定した。

[[logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-high-output/absolute-error-f32.png|alt=高振幅Dryを含むf32誤差]]

## 固定した速度比較

内部名 `holdout` の追加8条件は、過去の試験で観測済みの補助条件であり、未使用データによる確認ではない。

標準23条件と追加8条件を別familyとして、各10ブロック測定した。seedは130111/130112。48kHz・256frames、4秒分生成、準備2秒、burn-in最低10msかつ1周、cooldown5秒、ブロック内は全ケース×前後を無作為順に実行する。対応のある両側t検定と各family内のHolm補正を使った。図の95%信頼区間は個別ケースの区間である。これらは最終9familyの採否測定とは別の追加実験である。

### 標準23条件

10ブロック、seed `130111`。有意短縮4件、有意悪化1件、差未検出18件。

[[logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-performance.png|alt=標準23条件の時間差]]

| ケース | Before mean ± SD ns | After mean ± SD ns | 差 mean ± SD ns | 時間差 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.380 ± 0.111 | 13.056 ± 0.076 | -0.324 ± 0.125 | -2.42% | -8.171 | 0.000392573 |
| saw-bass | 35.340 ± 0.102 | 35.343 ± 0.063 | +0.003 ± 0.076 | +0.01% | 0.106 | 1 |
| triangle-pluck | 55.690 ± 0.100 | 55.688 ± 0.158 | -0.002 ± 0.191 | -0.00% | -0.027 | 1 |
| square-lead | 33.588 ± 0.034 | 33.570 ± 0.059 | -0.018 ± 0.064 | -0.05% | -0.904 | 1 |
| saw-chords | 187.532 ± 0.099 | 187.364 ± 0.177 | -0.168 ± 0.218 | -0.09% | -2.429 | 0.646699 |
| slow-pad | 282.008 ± 1.623 | 281.720 ± 0.533 | -0.288 ± 1.671 | -0.10% | -0.545 | 1 |
| three-osc-keys | 184.829 ± 0.694 | 184.540 ± 0.409 | -0.289 ± 0.830 | -0.16% | -1.102 | 1 |
| phase-mod-bell | 83.067 ± 0.158 | 82.778 ± 0.120 | -0.289 ± 0.182 | -0.35% | -5.030 | 0.013478 |
| soft-bass | 43.062 ± 0.034 | 45.774 ± 0.257 | +2.712 ± 0.251 | +6.30% | 34.147 | 1.7979e-09 |
| hard-lead | 35.726 ± 0.045 | 35.921 ± 0.462 | +0.195 ± 0.452 | +0.54% | 1.360 | 1 |
| idle-pad | 0.962 ± 0.006 | 0.966 ± 0.011 | +0.004 ± 0.010 | +0.41% | 1.246 | 1 |
| auto-cutoff | 220.143 ± 0.310 | 220.150 ± 0.219 | +0.007 ± 0.367 | +0.00% | 0.060 | 1 |
| auto-resonance | 239.315 ± 1.629 | 237.842 ± 0.402 | -1.473 ± 1.818 | -0.62% | -2.563 | 0.550028 |
| auto-drive | 461.395 ± 2.557 | 456.735 ± 0.868 | -4.659 ± 2.805 | -1.01% | -5.253 | 0.0105099 |
| auto-mix | 459.235 ± 0.656 | 454.668 ± 0.695 | -4.567 ± 1.176 | -0.99% | -12.284 | 1.38799e-05 |
| auto-pan | 249.406 ± 0.458 | 249.608 ± 0.928 | +0.202 ± 1.122 | +0.08% | 0.569 | 1 |
| auto-volume | 235.382 ± 0.350 | 235.464 ± 0.366 | +0.082 ± 0.506 | +0.03% | 0.513 | 1 |
| auto-width | 240.770 ± 0.465 | 240.765 ± 0.448 | -0.005 ± 0.835 | -0.00% | -0.018 | 1 |
| auto-phase-mod | 150.369 ± 0.333 | 150.503 ± 0.496 | +0.134 ± 0.703 | +0.09% | 0.604 | 1 |
| extra-auto-detune | 496.306 ± 8.635 | 492.231 ± 3.912 | -4.075 ± 8.254 | -0.82% | -1.561 | 1 |
| extra-auto-amp-sustain | 359.879 ± 3.072 | 360.311 ± 2.963 | +0.432 ± 4.750 | +0.12% | 0.288 | 1 |
| extra-auto-osc-volume | 264.029 ± 1.125 | 263.860 ± 1.302 | -0.170 ± 0.975 | -0.06% | -0.550 | 1 |
| extra-auto-osc-tune | 294.205 ± 4.071 | 292.812 ± 3.799 | -1.393 ± 5.953 | -0.47% | -0.740 | 1 |

[全ブロック・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-paired.json) / [実行記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-paired-execution.json) / [測定前ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-before.patch) / [測定後ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-after.patch)

### 追加8条件

10ブロック、seed `130112`。有意短縮0件、有意悪化8件、差未検出0件。

[[logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/holdout-performance.png|alt=追加8条件の時間差]]

| ケース | Before mean ± SD ns | After mean ± SD ns | 差 mean ± SD ns | 時間差 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| soft-noise0 | 94.216 ± 0.617 | 108.424 ± 0.379 | +14.207 ± 0.707 | +15.08% | 63.534 | 2.09403e-12 |
| soft-noise9 | 94.336 ± 0.796 | 108.006 ± 0.515 | +13.669 ± 0.692 | +14.49% | 62.472 | 2.09403e-12 |
| soft-stereo-normal | 195.929 ± 7.133 | 210.317 ± 0.419 | +14.389 ± 7.236 | +7.34% | 6.288 | 0.000142992 |
| soft-stereo-drive | 192.393 ± 3.759 | 203.850 ± 0.360 | +11.457 ± 3.808 | +5.96% | 9.515 | 1.08081e-05 |
| soft-drive-8voices | 384.147 ± 1.019 | 418.160 ± 1.676 | +34.013 ± 1.917 | +8.85% | 56.101 | 3.65715e-12 |
| soft-drive-32voices | 1507.921 ± 1.929 | 1619.792 ± 1.877 | +111.871 ± 2.901 | +7.42% | 121.929 | 6.82216e-15 |
| soft-width | 326.696 ± 0.632 | 342.755 ± 0.547 | +16.059 ± 0.876 | +4.92% | 57.960 | 3.41144e-12 |
| soft-pan | 336.894 ± 1.248 | 353.787 ± 1.292 | +16.893 ± 1.779 | +5.01% | 30.026 | 7.39467e-10 |

[全ブロック・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/holdout-paired.json) / [実行記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/holdout-paired-execution.json) / [測定前ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/holdout-before.patch) / [測定後ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/holdout-after.patch)

## 判断

D20は精度を完全に維持したが、Soft bassが6.30%、追加8条件が4.92〜15.08%遅くなった。一般経路の履歴管理とF2取得が増え、処理の省略が実シンセ全体の高速化につながらなかったため、採用しない。

## 再現資料

[候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/candidate.patch)、[事前計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/experiment-plan.json)、[標準23ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-23.rs)、[追加8ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/holdout-series.rs)、[精度集約](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/precision-summary.json)、[単体比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/component/accuracy.json)、[単体runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/compare_deferred.py)、[単体入力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/deferred-main.rs)、[DSPテスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/dsp-tests.log)を保存した。

音声の全値は[通常](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-standard/audio.json)、[急変](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-stress/audio.json)、[同位相](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-coherent/audio.json)、[高Dry](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-high-output/audio.json)、[Mix/Gain境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-boundary/audio.json)、[追加8条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-holdout/audio.json)に記録した。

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

[変更前の全src差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/raw-before.patch)と[変更後の全src差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/raw-after.patch)は、両方とも `27ecc45` に直接適用する。[候補だけの差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/candidate.patch)は途中の比較元からの差分として保存する。全srcのSHA256と基準への適用確認は[ソース指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/source-fingerprints.json)、静的テーブルのパス・SHA256は[静的データ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/static-data.json)にある。原始関数の定義は[変更前](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/soft-before.rs)と[変更後](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/soft-after.rs)で直接参照できる。生成済みテーブルは固定基準から復元でき、再生成時の超越関数丸めに依存しない。

[性能runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/bench_prebuilt.py)は[統計処理](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/bench-standard.py)を読み込む。以下はraw差分から復元したツリーへ決定的な初期seedだけを計測用に適用する。`--cpu` と `--build-cpu` は再実行環境で利用可能なCPU番号にする。

```sh
.venv/bin/python study/bench_prebuilt.py --before before --after after --harness study/standard-23.rs --output rerun/standard.json --deterministic --blocks 10 --seed 130111 --burn-in-ms 10 --cooldown-seconds 5 --rate 48000 --block 256 --audio-seconds 4 --cpu 0 --build-cpu 6
.venv/bin/python study/bench_prebuilt.py --before before --after after --harness study/holdout-series.rs --output rerun/holdout.json --deterministic --blocks 10 --seed 130112 --burn-in-ms 10 --cooldown-seconds 5 --rate 48000 --block 256 --audio-seconds 4 --cpu 0 --build-cpu 6
```

保存した `standard-before/after.patch` と `holdout-before/after.patch` は、初期seed固定を反映した実測ソースである。これらを基準へ直接適用する場合は対応する[実測標準ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-measured.rs)・[実測追加ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/holdout-measured.rs)を使い、`--deterministic` は付けない。元ハーネスと実測ハーネスのSHA256を測定JSONへ保存した。

音声は[音声比較runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio_compare.py)で比較する。6群すべてで `--stress` による初期seed固定を有効とし、明示したmainを実行する。次の表の `--harness`・`--main-source`・`--seconds` を組み合わせ、各群を44.1/48/96kHz・256framesで実行する。

| 群 | harness | main | 秒数 |
|---|---|---|---:|
| standard | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-23.rs) | [ordinary-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/ordinary-main.rs) | 6 |
| stress | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-23.rs) | [stress-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/stress-main.rs) | 6 |
| coherent | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-23.rs) | [coherent-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/coherent-main.rs) | 6 |
| high-output | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-23.rs) | [high-output-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/high-output-main.rs) | 12 |
| boundary | [standard-23.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-23.rs) | [moments-wet-boundary-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/moments-wet-boundary-main.rs) | 12 |
| holdout | [holdout-series.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/holdout-series.rs) | [ordinary-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/ordinary-main.rs) | 6 |

```sh
.venv/bin/python study/audio_compare.py --before before --after after --output rerun/audio-standard --harness study/standard-23.rs --main-source study/ordinary-main.rs --stress --seconds 6 --rates 44100 48000 96000 --block 256
.venv/bin/python study/compare_deferred.py --before before --after after --output rerun/component
.venv/bin/python study/plot_performance.py --data study --study D20
```

音声比較runnerは全音声差・f32変換後の差・最悪区間の図も生成する。[性能図の再生成プログラム](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/plot_performance.py)は保存済みの生データだけを読む。群ごとの実行時間とコマンドは[精度実行記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/precision-execution.json)、性能の集約は[性能集約](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/performance-summary.json)に保存した。

### 保存した補助図・実行ログ

| 群 | f64絶対差 | f32絶対差 | 最悪区間 | 実行ログ |
|---|---|---|---|---|
| standard | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-standard/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-standard/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-standard/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-standard.log) |
| stress | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-stress/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-stress/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-stress/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-stress.log) |
| coherent | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-coherent/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-coherent/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-coherent/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-coherent.log) |
| high-output | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-high-output/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-high-output/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-high-output/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-high-output.log) |
| boundary | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-boundary/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-boundary/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-boundary/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-boundary.log) |
| holdout | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-holdout/absolute-error.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-holdout/absolute-error-f32.png) | [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-holdout/worst-error.png) | [ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/audio-holdout.log) |

[標準の生ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/standard-paired-execution.log)、[追加8条件の生ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/holdout-paired-execution.log)、[単体比較の生ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/component/accuracy.log)、[単体実行ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/component-execution.log)、[ビルド指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/prepared-builds.json)、[ビルド記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/prepare-builds.log)、[保全ファイル一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/preservation-manifest.json)。

作業時点の証拠: [ビルド前のソース確認](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D20-exact-lazy/source-before-build.json)。
