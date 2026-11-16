# R24-lazy-bands: 使用する波形テーブルだけを設定する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

周波数変更時に、通常波形と位相変調用ADAAの両方を設定していた。現在使用する方だけを更新し、変調の有無も設定キャッシュのキーへ含める。Noiseでは両方の設定を省く。

## 条件

固定基準27ecc45との標準19＋連続操作4ケース比較。

23ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120433で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用を保留する。Detune連続変更は12.35%、Osc2 Tuneは2.67%、Mod連続変更は1.83%有意に短縮した。一方でSquare・Hard・Drive・Mixは0.52〜0.62%有意に悪化した。12急変条件はf64・f32とも全サンプル一致し、33発振器テストに成功した。

[[logs/assets/optimization-12h-2026-11-04/R24-lazy-bands/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 36.931 ± 0.082 | 36.696 ± 0.139 | -0.235 ± 0.161 | -0.350 … -0.120 | -4.61 (9) | 0.001272 | 0.01527 | True |
| saw-bass | 10 | 62.296 ± 1.962 | 61.476 ± 0.049 | -0.820 ± 1.988 | -2.242 … 0.602 | -1.305 (9) | 0.2244 | 1 | True |
| triangle-pluck | 10 | 114.312 ± 0.260 | 114.724 ± 0.315 | 0.412 ± 0.481 | 0.068 … 0.756 | 2.707 (9) | 0.0241 | 0.2169 | True |
| square-lead | 10 | 61.107 ± 0.109 | 61.475 ± 0.052 | 0.368 ± 0.109 | 0.290 … 0.446 | 10.66 (9) | 2.101e-06 | 4.622e-05 | True |
| saw-chords | 10 | 363.979 ± 1.192 | 362.056 ± 1.645 | -1.922 ± 2.191 | -3.489 … -0.355 | -2.775 (9) | 0.02158 | 0.2158 | True |
| slow-pad | 10 | 465.425 ± 1.704 | 461.011 ± 1.844 | -4.413 ± 2.523 | -6.219 … -2.608 | -5.531 (9) | 0.0003653 | 0.005479 | True |
| three-osc-keys | 10 | 304.737 ± 0.702 | 317.028 ± 34.476 | 12.292 ± 34.152 | -12.139 … 36.722 | 1.138 (9) | 0.2845 | 1 | True |
| phase-mod-bell | 10 | 174.962 ± 0.648 | 172.997 ± 0.831 | -1.965 ± 1.273 | -2.875 … -1.054 | -4.882 (9) | 0.0008691 | 0.01217 | True |
| soft-bass | 10 | 86.471 ± 0.375 | 86.457 ± 0.268 | -0.014 ± 0.532 | -0.394 … 0.367 | -0.08056 (9) | 0.9376 | 1 | True |
| hard-lead | 10 | 72.045 ± 0.188 | 72.489 ± 0.080 | 0.444 ± 0.204 | 0.298 … 0.590 | 6.878 (9) | 7.24e-05 | 0.001303 | True |
| idle-pad | 10 | 138.921 ± 1.040 | 139.966 ± 1.600 | 1.045 ± 1.860 | -0.286 … 2.375 | 1.777 (9) | 0.1094 | 0.6564 | True |
| auto-cutoff | 10 | 379.735 ± 5.090 | 374.841 ± 0.523 | -4.894 ± 5.072 | -8.522 … -1.266 | -3.052 (9) | 0.01376 | 0.1513 | True |
| auto-resonance | 10 | 419.624 ± 3.302 | 418.457 ± 4.245 | -1.167 ± 5.297 | -4.956 … 2.622 | -0.6965 (9) | 0.5037 | 1 | True |
| auto-drive | 10 | 604.176 ± 0.915 | 607.363 ± 0.784 | 3.187 ± 1.335 | 2.232 … 4.142 | 7.55 (9) | 3.504e-05 | 0.0006657 | True |
| auto-mix | 10 | 604.615 ± 0.602 | 607.767 ± 0.989 | 3.153 ± 0.981 | 2.451 … 3.855 | 10.16 (9) | 3.138e-06 | 6.589e-05 | True |
| auto-pan | 10 | 409.562 ± 0.838 | 407.627 ± 2.797 | -1.935 ± 3.266 | -4.271 … 0.401 | -1.873 (9) | 0.09378 | 0.6564 | True |
| auto-volume | 10 | 389.986 ± 0.785 | 387.429 ± 0.658 | -2.558 ± 0.891 | -3.195 … -1.921 | -9.08 (9) | 7.94e-06 | 0.0001588 | True |
| auto-width | 10 | 403.854 ± 0.980 | 401.797 ± 2.140 | -2.056 ± 2.813 | -4.069 … -0.044 | -2.311 (9) | 0.04615 | 0.3692 | True |
| auto-phase-mod | 10 | 207.368 ± 2.301 | 203.583 ± 0.570 | -3.785 ± 2.556 | -5.614 … -1.957 | -4.683 (9) | 0.001148 | 0.01492 | True |
| extra-auto-detune | 10 | 710.712 ± 2.842 | 622.951 ± 4.074 | -87.760 ± 4.797 | -91.192 … -84.329 | -57.85 (9) | 6.937e-13 | 1.596e-11 | True |
| extra-auto-amp-sustain | 10 | 507.209 ± 2.116 | 512.456 ± 15.375 | 5.247 ± 14.466 | -5.101 … 15.596 | 1.147 (9) | 0.2809 | 1 | True |
| extra-auto-osc-volume | 10 | 443.560 ± 2.227 | 438.793 ± 1.081 | -4.767 ± 2.347 | -6.446 … -3.088 | -6.422 (9) | 0.0001221 | 0.002075 | True |
| extra-auto-osc-tune | 10 | 459.480 ± 1.915 | 447.222 ± 5.880 | -12.258 ± 6.186 | -16.684 … -7.833 | -6.266 (9) | 0.0001468 | 0.002349 | True |

## 波形比較

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R24-lazy-bands/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R24-lazy-bands/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R24-lazy-bands/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R24-lazy-bands/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R24-lazy-bands/after.patch)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R24-lazy-bands/stress/audio.json)
