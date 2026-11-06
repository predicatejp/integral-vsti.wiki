# DM18：LFOの計算方法とChorus／Flangerの費用

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

同じ意図した位相軌跡を、直接sin、1/4周期LUT、2D rotation、元の全周期LUTで生成した。LFOの近似をエフェクト出力へ通した差と、Rate操作の費用を分ける。

[式・条件と出典](Effects-Modulation-LFO-Methods-2026-11-06) · [全実験](Effects-Modulation-LFO-Experiments-2026-11-06)

CPU比較は[実験ページ](Effects-Modulation-LFO-Experiments-2026-11-06)の全18比較と音響差を併読する。表の縮小、sinの代替、Rate操作の頻度は異なる判断軸として残す。

