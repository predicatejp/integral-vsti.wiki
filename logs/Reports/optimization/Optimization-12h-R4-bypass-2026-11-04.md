# R4: Clipper Noneの早期return

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

Clipper Noneのとき、Dryの生成と1サンプル遅延だけで出力を確定できる。Wetフェード係数やMixの計算を通さずにreturnする候補を比較した。切替カウンターは元と同じ速度で進める。

## 条件と結果

比較元は`27ecc45`。標準19ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行10ms以上かつシナリオ1巡のburn-in、ブロック間5秒。変更前後とケース順をseed=120404で無作為化した。Intel Core i9-14900K CPU 0、Rust 1.99.1。対応差の両側t検定と19ケースのHolm補正。

[[logs/assets/optimization-12h-2026-11-04/R4-bypass/performance.png|alt=バイパスの早期returnによる処理時間差]]

| Case | Before mean | After mean | Difference | SD(diff) | t | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 39.726 | 36.651 | -3.075 | 6.524 | -1.4906446267318536 | 1.0 | True |
| saw-bass | 61.764 | 61.485 | -0.278 | 0.118 | -7.468794319473836 | 0.0007250101798227762 | True |
| triangle-pluck | 121.587 | 112.276 | -9.311 | 26.171 | -1.1250253859933113 | 1.0 | True |
| square-lead | 61.313 | 60.925 | -0.388 | 0.722 | -1.6981612125320056 | 1.0 | True |
| saw-chords | 364.672 | 371.231 | 6.558 | 21.145 | 0.9808394960681691 | 1.0 | True |
| slow-pad | 465.667 | 468.148 | 2.482 | 9.884 | 0.793980537620682 | 1.0 | True |
| three-osc-keys | 308.623 | 306.681 | -1.942 | 6.830 | -0.8991828896874914 | 1.0 | True |
| phase-mod-bell | 174.755 | 173.987 | -0.768 | 0.540 | -4.500008118453265 | 0.026800776705980543 | True |
| soft-bass | 86.535 | 86.346 | -0.189 | 0.676 | -0.8824676407171929 | 1.0 | True |
| hard-lead | 72.104 | 71.893 | -0.211 | 0.322 | -2.075471070701036 | 1.0 | True |
| idle-pad | 147.040 | 139.504 | -7.536 | 20.742 | -1.1489116028853408 | 1.0 | True |
| auto-cutoff | 378.442 | 378.772 | 0.330 | 6.121 | 0.17027287457476636 | 1.0 | True |
| auto-resonance | 423.336 | 420.322 | -3.014 | 17.261 | -0.5521286726794778 | 1.0 | True |
| auto-drive | 604.574 | 607.079 | 2.504 | 3.589 | 2.206666968666638 | 0.930615302994541 | True |
| auto-mix | 602.541 | 610.730 | 8.189 | 13.598 | 1.9044029122382564 | 1.0 | True |
| auto-pan | 407.680 | 407.620 | -0.060 | 2.796 | -0.06748871171540971 | 1.0 | True |
| auto-volume | 391.276 | 391.267 | -0.009 | 11.445 | -0.0024469547098728245 | 1.0 | True |
| auto-width | 402.197 | 403.227 | 1.031 | 3.514 | 0.9273082063743848 | 1.0 | True |
| auto-phase-mod | 207.075 | 207.014 | -0.061 | 9.038 | -0.021303282890465316 | 1.0 | True |

## 判断

Saw-bass（0.45%）とphase-mod-bell（0.44%）で小さい有意な短縮を検出した。他のケースはばらつきが大きく、差を検出しなかった。標準19ケース×3レート×6秒の57比較で最大絶対差は0。単独の性能改善は小さいため、現時点では保留とする。

## 資料

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R4-bypass/paired.json)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R4-bypass/audio/audio.json)
- [候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R4-bypass/candidate.patch)
