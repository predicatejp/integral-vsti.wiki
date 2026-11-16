# RV15: パラメトリックFDN行列のdense／butterfly比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Reverb](Effects-Reverb-2026-11-05) / RV15

## 比較する課題

同じ2×2反射kernelのKronecker積を、全行列の内積と段階的なin-place butterflyで作用させると、費用・保存量・丸め誤差はどう変わるかを比較した。行列の軌跡以外はRV05と同じ遅延、RT60=2秒、6kHz damping、AP2段、DCT入力、符号による出力射影を使う。

`K_j=[[cos θ_j,sin θ_j],[sin θ_j,−cos θ_j]]`、`A=K_(M−1)⊗...⊗K_0`、N=2^M。固定角π/4は数学的に正規化Hadamardとなる。変調角は `π/4+0.1 sin(2π(0.13+0.07j)t)`、絶対sample時刻の64sample境界で更新し、その間保持する。両版のsin/cosと、Denseの行列再構築も処理時間へ含む。

数式と手法の一次資料は [Andrea Coppola, Fast Parametric Matrices for Lossless Feedback Delay Networks, DAFx 2026](https://www.dafx.de/paper-archive/2026/papers/DAFx26_paper_04.pdf)。論文はCC BY 4.0。反射行列の数式を参照して独立に記述したRust/PythonコードはAGPL-3.0-onlyである。

## 同じ行列を適用する費用

48kHz・stereo・256frame、準備2秒、4秒音声、wall-clock burn-in3秒、10無作為化ブロック・5秒cooldown。4事前比較を1族としてHolm補正。配列への出力と係数更新を含む全FDN処理を測定し、行列だけのmicrobenchmarkではない。

[[logs/assets/effects-2026-11-05/reverb/rv15/performance-memory.png|alt=Dense and butterfly paired CPU differences and owned memory]]

| 条件 | Dense / Butterfly ns/frame | 差 (%) | 差95%CI (ns) | Holm p | 所有メモリDense / Butterfly (B) |
| --- | ---: | ---: | --- | ---: | ---: |
| 8_dense_fixed | 20.220825 / 17.059327 | -15.6349 | [-3.2886296120244145, -3.034367262975585] | 8.919737515905596e-13 | 173232 / 172720 |
| 8_dense_mod | 20.970576 / 17.510621 | -16.4991 | [-3.551692023538632, -3.368218393128035] | 4.22921004909496e-14 | 173232 / 172720 |
| 16_dense_fixed | 58.579666 / 36.339982 | -37.9649 | [-22.682477096086448, -21.796890612246887] | 6.436340482355059e-15 | 344112 / 342064 |
| 16_dense_mod | 62.587774 / 37.557946 | -39.9916 | [-25.584003157974095, -24.4756530920259] | 1.254462967869517e-14 | 344112 / 342064 |

DenseはN²係数、Butterflyはlog2(N)組のcos/sinだけを用いる。試作の固定長kernel領域は両版共通で4組、DenseだけN²個のf64をheapへ保持する。追加バッファ遅延は両方0。正規化Hadamard専用の加減算と最終スケールより、この一般角度kernelは乗算を増やすため、旧RV05の絶対時間と直接差分を取らない。

## 音響・精度

[[logs/assets/effects-2026-11-05/reverb/rv15/acoustic-comparison.png|alt=Fixed and modulated matrix energy decay and finite impulse spectra]]

48kHz・左impulse・12秒。変調版のスペクトルはreset時のLFO位相に対する有限impulse応答の観測であり、時不変系の伝達関数とは扱わない。固定と変調は異なる音を作る比較、DenseとButterflyは同じ行列の計算方法だけを変える比較として分ける。

| N | 軌跡 | Dense/Butterfly最大絶対差 | 相対RMS差 (dB) |
| --- | --- | ---: | ---: |
| 8 | fixed | 3.46944695e-18 | -318.092 |
| 8 | mod | 6.9388939e-18 | -316.651 |
| 16 | fixed | 3.46944695e-18 | -315.347 |
| 16 | mod | 6.9388939e-18 | -315.128 |

200角度組×2サイズの直交性残差最大は8.8817842e-16、36音声条件のDense/Butterfly最大差は1.11022302e-16。DenseとButterflyを含む24設定について、各方式内で7種類のブロック分割を比較し、全出力・全内部履歴のbit一致を確認した。

固定長遅延・零外部入力・damping bypassで初期履歴の減衰を分離確認した。24条件の各4096sampleで書戻しenergyは読出しenergy以下となり、最大step増分は-3.0707882e-05。これは時刻ごとの直交混合と対角減衰に対する確認であり、可変fractional-readや6kHz LPF内部状態へ単純二乗和の保存を一般化しない。

## 再現資料

[条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/conditions.json) · [音響指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/metrics.json) · [曲線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/curves.npz) · [全validation](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/validation.json) · [全性能生値・統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/performance.json) · [事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/plan.json) · [再現archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/reproduction.tar.gz)

[最終文書の再現手順と測定時ソースの保持](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/README-final.md.txt)、[測定時の指紋照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/documentation-update.json)、[最終archiveの独立再現](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/full-archive-audit.json)、[監査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/audit_final.py)。
