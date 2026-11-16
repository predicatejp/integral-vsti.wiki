# 最終性能検証：E-coreでの8条件

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

固定基準 `27ecc45e105abaab7497e26146ca5a6d0c68dce4` と最終実装 `4aa7f97eb39324644ef9dd13d0eba16ff00f8f51` を比較する。探索途中の候補間の差を加算せず、同一の条件を前後に適用した。

8条件・20ブロック。ケースごとの平均処理時間は基準の35.03〜64.71%。平均時間が半分以下の条件は1件。

対応t検定＋Holm補正では短縮8件、悪化0件。差が検出されなかった結果を同等性の証明とは扱わない。

## 計測と判定

各ブロック内のケース・前後の実行順を無作為化し、ケースごとに最低10 msかつシナリオ1周のburn-inを置いた。ブロック間は5秒。測定は4秒分の音声生成。重いローカル処理を停止し、CPUを固定した。外れ値は削除していない。

対応差の両側t検定、当該ページ全ケースへのHolm補正、α=0.05。表の95%信頼区間はケース単位。補助判定として対応差の符号入替検定を最大99,999通り行い（全組合せ数2^Bが99,999以下なら全列挙）、同じケース族でHolm補正した。Shapiro–Wilkとlag-1相関を生データへ保存した。5秒の休止だけで独立性を証明する扱いはしない。

単位はns／ステレオframe、±は標準偏差。Audio identical欄は性能ハーネスのfingerprint一致であり、許容誤差の判定は全サンプルの波形比較を参照する。

[[logs/assets/optimization-12h-2026-11-04/Final-performance-final2/ecore/performance.png|alt=処理時間比と対応差の95パーセント信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 84.044 ± 0.824 | 29.444 ± 0.133 | -54.600 ± 0.895 | -55.019 … -54.181 | -272.7 (19) | 1.332e-35 | 3.997e-35 | True |
| saw-chords | 20 | 715.898 ± 1.814 | 371.034 ± 0.133 | -344.865 ± 1.805 | -345.709 … -344.020 | -854.7 (19) | 5.02e-45 | 4.016e-44 | True |
| phase-mod-bell | 20 | 337.315 ± 1.017 | 173.351 ± 0.232 | -163.964 ± 1.063 | -164.461 … -163.466 | -689.8 (19) | 2.944e-43 | 2.061e-42 | True |
| soft-bass | 20 | 152.429 ± 1.003 | 85.979 ± 1.722 | -66.450 ± 1.681 | -67.237 … -65.663 | -176.8 (19) | 5.031e-32 | 1.006e-31 | True |
| hard-lead | 20 | 134.244 ± 0.929 | 67.285 ± 0.083 | -66.959 ± 0.958 | -67.407 … -66.511 | -312.7 (19) | 9.945e-37 | 3.978e-36 | False |
| auto-cutoff | 20 | 741.293 ± 2.298 | 419.752 ± 5.158 | -321.542 ± 4.474 | -323.636 … -319.448 | -321.4 (19) | 5.899e-37 | 3.095e-36 | True |
| auto-phase-mod | 20 | 392.379 ± 2.947 | 253.904 ± 1.517 | -138.475 ± 3.578 | -140.150 … -136.800 | -173.1 (19) | 7.531e-32 | 1.006e-31 | True |
| extra-auto-osc-tune | 20 | 1010.780 ± 4.711 | 566.440 ± 3.576 | -444.341 ± 6.140 | -447.214 … -441.467 | -323.7 (19) | 5.158e-37 | 3.095e-36 | True |


## 生データと再現

- [全ブロック・統計量・条件・バイナリ識別子](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-performance-final2/ecore/performance.json)
- [符号入替検定と診断量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-performance-final2/ecore/sensitivity.json)
- [半減目標の補助評価](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-performance-final2/ecore/half-target.json)：対応差after−0.5×beforeの片側t検定と族内Holm補正で、1条件が50%未満を支持した。主判定は通常の前後比較とし、目標との差の検定は補助評価として扱う。
- [共通の再現資料](Optimization-12h-Reproduction-2026-11-04)
- [最終波形比較](Optimization-12h-Final-delivery-audio-2026-11-04)
