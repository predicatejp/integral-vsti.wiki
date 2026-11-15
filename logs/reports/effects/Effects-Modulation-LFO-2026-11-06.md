# DM18：LFOの計算方法とChorus／Flangerの費用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

同じ意図した位相軌跡を、直接sin、1/4周期LUT、2D rotation、元の全周期LUTで生成した。LFOの近似をエフェクト出力へ通した差と、Rate操作の費用を分ける。

[式・条件と出典](Effects-Modulation-LFO-Methods-2026-11-06) · [全実験](Effects-Modulation-LFO-Experiments-2026-11-06)

CPU比較は[実験ページ](Effects-Modulation-LFO-Experiments-2026-11-06)の全18比較と音響差を併読する。表の縮小、sinの代替、Rate操作の頻度は異なる判断軸として残す。


## 長時間精度と追加方式

- [2D rotationのf32/f64長時間精度](Effects-Modulation-LFO-Precision-2026-11-06)
- [Modified coupled formの音響・処理時間](Effects-Modulation-MCF-2026-11-06)
- [Modified coupled formのf32/f64長時間精度](Effects-Modulation-LFO-MCF-Precision-2026-11-06)
