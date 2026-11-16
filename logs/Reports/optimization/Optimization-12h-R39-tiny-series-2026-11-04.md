# R39-tiny-series: 1サンプル区間の系列用作業領域を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

系列入口へ渡された長さが1以下なら、Clipper遷移時と同じ既存の1サンプル経路を使う。空系列も同じループで処理でき、分岐は増やさない。基点cbdd7d2。

## 判断

採用する。1サンプルブロックでSine−28.29%、chords−6.29%、Mod−8.24%、Soft−19.50%と全4ケースが有意に短縮した。通常256サンプルでは全4ケースで差未検出だった。比較fingerprintは完全一致し、E8統合後にも0/1/奇数系列長・ノート・設定境界の系列対スカラー回帰に成功した。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 1サンプルブロック

4ケース、10ブロック、音声バッファ1サンプル、seed=120450。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R39-tiny-series/block1-paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 34.014 ± 0.203 | 24.392 ± 0.294 | -9.623 ± 0.139 | -9.722 … -9.523 | -218.9 (9) | 4.4e-18 | 1.76e-17 | True |
| saw-chords | 10 | 297.132 ± 1.928 | 278.435 ± 1.373 | -18.696 ± 0.710 | -19.204 … -18.189 | -83.32 (9) | 2.617e-14 | 2.617e-14 | True |
| phase-mod-bell | 10 | 149.736 ± 0.659 | 137.403 ± 0.554 | -12.332 ± 0.286 | -12.537 … -12.127 | -136.3 (9) | 3.134e-16 | 6.268e-16 | True |
| soft-bass | 10 | 91.826 ± 0.561 | 73.920 ± 0.475 | -17.905 ± 0.293 | -18.115 … -17.696 | -193.1 (9) | 1.361e-17 | 4.084e-17 | True |

## 256サンプルブロック

4ケース、10ブロック、音声バッファ256サンプル、seed=120451。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R39-tiny-series/block256-paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 13.968 ± 0.269 | 13.898 ± 0.112 | -0.070 ± 0.246 | -0.246 … 0.106 | -0.9032 (9) | 0.39 | 1 | True |
| saw-chords | 10 | 181.411 ± 0.501 | 181.640 ± 0.566 | 0.229 ± 0.509 | -0.136 … 0.593 | 1.42 (9) | 0.1894 | 0.7576 | True |
| phase-mod-bell | 10 | 103.799 ± 0.300 | 104.007 ± 0.770 | 0.207 ± 0.769 | -0.343 … 0.757 | 0.8533 (9) | 0.4156 | 1 | True |
| soft-bass | 10 | 40.632 ± 0.302 | 40.632 ± 0.249 | 0.000 ± 0.156 | -0.111 … 0.111 | 0.003025 (9) | 0.9977 | 1 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R39-tiny-series/after.patch)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R39-tiny-series/before.patch)
- [block1-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R39-tiny-series/block1-paired.json)
- [block256-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R39-tiny-series/block256-paired.json)
- [source-metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R39-tiny-series/source-metadata.json)
