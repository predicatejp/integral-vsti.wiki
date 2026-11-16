# 初期Distortion候補の補足測定6件

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

初期探索で行った6比較を、最終候補の測定と分離して保存する。比較元はいずれも`27ecc45`。Hardの途中の積分式、左右一致の処理共有、Softの差商再利用を対象とした。単体で速くなる処理にも、音源全体の改善が小さい場合や数値上の問題があった。

[[logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/performance.png|alt=6比較]]

## 条件と位置付け

Intel Core i9-14900KのCPU0、Rust 1.99.1、48kHz、10無作為化対応ブロック、各実行10ms以上かつ1巡のburn-in、ブロック間5秒。各比較群で対応のある両側t検定とHolm補正を用いた。音源の測定は4秒分、単体は8秒分のステレオ音声を生成する。前後・ケースの順序と全測定をJSONへ保存した。最終統合版の効果を表す数値ではない。

| 比較 | 解決したい課題・変更 | 結果 | 判断 |
|---|---|---|---|
| Hard初期式・高入力 | クリップ区間を細かく分ける積分を、生存関数の多項式積分へ変更。境界はclampで選択 | 高音程のHardが2.01%短縮。残り3条件は差未検出 | 後の検証で微小区間のFTZと分母積のoverflowが判明したため、この式は採用しない |
| Hard初期式・単体 | 同じ初期式で積分自体の費用を分離 | 3条件で12.30〜28.20%短縮 | 数値問題の修正を必要とする。単体の短縮率を音源全体の効果と扱わない |
| 左右共有初期版・標準19 | 入力3点が左右で同じとき、右側のADAA計算を左側の出力と履歴で代用。private channel helperへ分割 | Soft 11.31%、Hard 1.64%、Drive 7.58%、Mix 7.65%短縮。残る15条件は差未検出 | 後続の単体ステレオ条件で余分なcallの費用を確認し、helperを増やさない構成へ変更した |
| Hard max/min版・単体 | 初期式のclampをmax/minへ変更 | 3条件で11.53〜29.11%短縮 | 微小区間・極大値の問題を共有する途中版。後の正規化座標版とは分離する |
| Soft差商再利用・単体 | 直前区間の差商を保持し、幅0.001以上で再利用。近接時は既存経路 | 低い周波数のmono/stereoは29.62〜29.93%、高周波数・高Gainは1.74%短縮 | 音源全体ではDriveに有意悪化があり単独採用を見送った。入力の分布で効果が変わる |
| 左右共有初期版・4条件 | 前記のprivate helper版を関連する4音色へ絞って確認 | Soft 11.12%、Drive 7.62%、Mix 7.66%短縮、Hardは差未検出 | 同じ候補の探索記録。最終の左右共有版の評価には後続のステレオ試験を使う |

Hard初期式とmax/min版の後続検証・修正は[積分式の整理](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-D5-hard-integral-2026-11-04)、左右共有の最終構成は[左右再利用](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-D3-distortion-mono-2026-11-04)、Softの全音源比較は[差商の再利用](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-D2-distortion-cache-2026-11-04)に対応する。

## ソースと再現

[対応表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/source-mapping.json)に測定時のソースSHA256、再現パッチ、fixtureのSHA256を記録した。3個のfixtureはすべて測定時のSHA256と一致する。Hard初期式・Hard max/min版・Soft差商版の4比較は、復元した全srcのSHA256も測定時と一致した。

左右共有初期版の2比較には、同じ処理方式を保存した`c3baa3d`のパッチを付ける。この版は後にテスト・整形等を加えたスナップショットであり、測定時と全srcのSHA256は異なる。対応表では測定時と再現版のSHA256を分け、完全一致の復元とは扱わない。これらの時間値は初期の観測記録として保存する。

- [Hard初期式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/hard-initial.patch)、[Hard max/min版](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/hard-mid-maxmin.patch)、[Soft差商](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/soft-recurrence-wide.patch)、[左右共有c3baa3d](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/mono-c3baa3d.patch)
- [標準音源fixture](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/standard.rs)、[高入力fixture](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/high-drive.rs)、[単体fixture](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/component.rs)
- [描画コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/plot.py)、[ソース照合コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/verify_sources.py)、[照合結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/source-verification.json)

パッチを比較元の別checkoutへ適用し、共通のportable benchmark runnerへ対応するfixture、ケース、seedを渡す。実行条件は各JSONの`conditions`に記録している。

## 全測定値

単位はns/stereo frame。平均±標準偏差、対応差、時間変化、自由度9のt値、Holm補正p値を示す。

### Hard初期式・高入力4条件

Seed 120405。[全ブロック・統計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/hard-rational-stress-paired.json)

| ケース | 前 | 後 | 対応差 | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| hard-high-drive | 73.450 ± 0.523 | 75.740 ± 11.519 | +2.290 | +3.12% | 0.643 | 1 |
| hard-high-pitch | 136.821 ± 1.965 | 134.066 ± 0.373 | -2.754 | -2.01% | -4.271 | 0.00831 |
| hard-chords | 1025.636 ± 8.517 | 1017.066 ± 5.210 | -8.569 | -0.84% | -2.436 | 0.113 |
| soft-chords | 1342.745 ± 7.539 | 1339.993 ± 9.500 | -2.752 | -0.20% | -0.688 | 1 |

### Hard初期式・単体3条件

Seed 120411。[全ブロック・統計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/hard-rational-component-paired.json)

| ケース | 前 | 後 | 対応差 | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| hard-mono | 7.602 ± 0.098 | 6.473 ± 0.069 | -1.130 | -14.86% | -26.460 | 1.52e-09 |
| hard-stereo | 7.444 ± 0.080 | 6.528 ± 0.139 | -0.916 | -12.30% | -17.967 | 2.33e-08 |
| hard-fast-drive | 9.359 ± 0.067 | 6.720 ± 0.105 | -2.640 | -28.20% | -56.652 | 2.51e-12 |

### 左右共有初期版・標準19条件

Seed 120410。[全ブロック・統計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/mono-full-paired.json)

| ケース | 前 | 後 | 対応差 | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 37.184 ± 0.543 | 37.854 ± 2.735 | +0.670 | +1.80% | 0.898 | 1 |
| saw-bass | 61.790 ± 0.230 | 62.026 ± 0.462 | +0.235 | +0.38% | 1.350 | 1 |
| triangle-pluck | 114.894 ± 1.279 | 116.608 ± 5.856 | +1.715 | +1.49% | 1.162 | 1 |
| square-lead | 61.144 ± 0.430 | 61.302 ± 0.364 | +0.158 | +0.26% | 0.856 | 1 |
| saw-chords | 366.239 ± 4.730 | 367.389 ± 1.839 | +1.150 | +0.31% | 0.666 | 1 |
| slow-pad | 476.769 ± 32.596 | 467.933 ± 1.916 | -8.836 | -1.85% | -0.845 | 1 |
| three-osc-keys | 305.965 ± 2.352 | 305.904 ± 2.527 | -0.060 | -0.02% | -0.051 | 1 |
| phase-mod-bell | 175.251 ± 0.660 | 175.311 ± 0.942 | +0.060 | +0.03% | 0.175 | 1 |
| soft-bass | 86.878 ± 1.974 | 77.048 ± 0.275 | -9.830 | -11.31% | -15.120 | 1.79e-06 |
| hard-lead | 72.272 ± 0.538 | 71.089 ± 0.181 | -1.183 | -1.64% | -6.949 | 0.00107 |
| idle-pad | 138.841 ± 2.585 | 140.917 ± 1.147 | +2.076 | +1.50% | 2.019 | 0.965 |
| auto-cutoff | 378.024 ± 1.100 | 379.663 ± 1.743 | +1.639 | +0.43% | 2.110 | 0.896 |
| auto-resonance | 422.338 ± 4.112 | 421.221 ± 2.065 | -1.117 | -0.26% | -0.916 | 1 |
| auto-drive | 603.930 ± 4.414 | 558.149 ± 2.122 | -45.782 | -7.58% | -36.631 | 7.93e-10 |
| auto-mix | 603.415 ± 2.079 | 557.227 ± 2.518 | -46.188 | -7.65% | -36.615 | 7.93e-10 |
| auto-pan | 412.578 ± 4.909 | 411.338 ± 2.433 | -1.240 | -0.30% | -0.719 | 1 |
| auto-volume | 393.523 ± 4.078 | 394.471 ± 4.107 | +0.948 | +0.24% | 0.590 | 1 |
| auto-width | 405.902 ± 5.626 | 403.937 ± 1.273 | -1.964 | -0.48% | -1.137 | 1 |
| auto-phase-mod | 206.944 ± 1.185 | 205.685 ± 0.978 | -1.259 | -0.61% | -2.837 | 0.293 |

### Hard max/min版・単体3条件

Seed 120418。[全ブロック・統計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/hard-final-component-paired.json)

| ケース | 前 | 後 | 対応差 | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| hard-mono | 7.530 ± 0.093 | 6.662 ± 0.163 | -0.868 | -11.52% | -15.805 | 9.02e-08 |
| hard-stereo | 7.514 ± 0.160 | 6.622 ± 0.089 | -0.892 | -11.88% | -16.663 | 9.02e-08 |
| hard-fast-drive | 9.419 ± 0.132 | 6.677 ± 0.069 | -2.742 | -29.11% | -68.908 | 4.33e-13 |

### Soft差商再利用・単体3条件

Seed 120412。[全ブロック・統計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/soft-recurrence-wide-component-paired.json)

| ケース | 前 | 後 | 対応差 | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| soft-mono | 14.246 ± 0.145 | 10.026 ± 0.096 | -4.220 | -29.62% | -89.528 | 4.11e-14 |
| soft-stereo | 14.436 ± 0.127 | 10.115 ± 0.207 | -4.321 | -29.93% | -56.474 | 1.72e-12 |
| soft-fast-drive | 9.079 ± 0.079 | 8.921 ± 0.066 | -0.158 | -1.74% | -3.734 | 0.00467 |

### 左右共有初期版・関連4条件

Seed 120406。[全ブロック・統計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/assets/early-measurements/mono-paired.json)

| ケース | 前 | 後 | 対応差 | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| soft-bass | 86.651 ± 0.553 | 77.018 ± 0.411 | -9.634 | -11.12% | -64.290 | 8.07e-13 |
| hard-lead | 72.331 ± 0.552 | 71.819 ± 2.013 | -0.512 | -0.71% | -0.844 | 0.421 |
| auto-drive | 603.384 ± 2.113 | 557.428 ± 2.610 | -45.956 | -7.62% | -45.677 | 1.16e-11 |
| auto-mix | 604.445 ± 3.923 | 558.117 ± 4.017 | -46.328 | -7.66% | -162.246 | 2.61e-16 |

## 補足資料一式

担当実験の全482ファイルを、相対パス・サイズ・SHA256のmanifestとともに[補足archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D18-early-measurements/distortion-reproduction-supplement.tar.gz)へ保存した。本文の図・統計に加え、命令列、ソース差分、測定ログと補助検証の記録を含む。実行手順は同梱READMEを参照する。

Archive SHA256: `265de99c0899b5fdd903cd89afea65d653c4c8b7debebb6e7222013fac9bb33d`。
