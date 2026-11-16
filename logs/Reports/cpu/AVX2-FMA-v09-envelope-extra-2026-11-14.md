# v09-envelope-extra

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：命令セットと処理変更による生成時間の変化を測定する。

比較：`v09-envelope-extra-before` → `v09-envelope-extra-after`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：不採用。追加10ケース全てで30.45〜47.32 nsの有意悪化。音声fingerprintは一致した。

有意短縮 0、差未検出 0、有意悪化 10。
変更後の最大ケース平均：406.493 ns／ステレオサンプル。200 ns以下は0/10ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-envelope-extra/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| extra-auto-amp-attack | 359.170 ± 0.697 | 406.493 ± 3.896 | 47.323 ± 3.798 | 39.4 | 9 | 1.305e-10 | slower |
| extra-auto-amp-hold | 358.828 ± 1.388 | 405.269 ± 11.262 | 46.441 ± 11.282 | 13.02 | 9 | 1.74e-06 | slower |
| extra-auto-amp-decay | 358.138 ± 2.120 | 398.308 ± 1.070 | 40.170 ± 1.783 | 71.25 | 9 | 9.609e-13 | slower |
| extra-auto-amp-sustain | 358.161 ± 25.048 | 389.017 ± 0.581 | 30.857 ± 25.153 | 3.879 | 9 | 0.00504 | slower |
| extra-auto-amp-release | 336.529 ± 1.840 | 366.981 ± 0.835 | 30.452 ± 2.103 | 45.79 | 9 | 3.956e-11 | slower |
| extra-auto-cutoff-attack | 344.187 ± 0.842 | 385.160 ± 9.801 | 40.974 ± 9.841 | 13.17 | 9 | 1.74e-06 | slower |
| extra-auto-cutoff-hold | 354.405 ± 24.404 | 387.404 ± 2.291 | 32.999 ± 25.203 | 4.14 | 9 | 0.00504 | slower |
| extra-auto-cutoff-decay | 348.272 ± 0.708 | 388.595 ± 1.951 | 40.323 ± 1.855 | 68.74 | 9 | 1.179e-12 | slower |
| extra-auto-cutoff-sustain | 350.549 ± 1.650 | 391.420 ± 0.719 | 40.871 ± 1.756 | 73.6 | 9 | 7.98e-13 | slower |
| extra-auto-cutoff-release | 362.630 ± 24.309 | 404.477 ± 1.677 | 41.847 ± 25.039 | 5.285 | 9 | 0.001511 | slower |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-envelope-extra/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-envelope-extra/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
