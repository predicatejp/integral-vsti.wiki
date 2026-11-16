# E68-reverb-filled-kernel：充填済みReverbのwarmup判定を特殊化する比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

全線の履歴が充填された後も8個のwarmup判定が毎sample残る。

## 変更と評価

融合ループを維持し、最長線warmup=0のときconst FILLED版を呼ぶ。State追加なし。充填kernel333→273命令、warmup kernel333命令、入口wrapper14命令、stack40B維持。

採用保留。8ケース2短縮1悪化、ReverbPad−1.200ns、ChainPad−1.738nsに対しSine+0.657ns。autoReverb−0.949nsは差未検出。全fingerprint一致、5unitと4rate/200万frameの設定更新・reset・有効/無効reprepareでbit一致。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`dbd06212648eb586641120e8c18cee586c822519`（source SHA-256 `e1a13347150eee8ec92c7556d51009782cb53a18c25998df54371ac45402799d`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111368`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![充填済みReverbのwarmup判定を特殊化する比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E68-reverb-filled-kernel/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.672±0.189 | 14.329±0.240 | +0.657±0.314 | [+0.432, +0.881] | 6.620 (9) | 0.0006788 | 悪化 |
| saw-chords | 154.892±0.327 | 154.687±0.393 | -0.205±0.573 | [-0.614, +0.205] | -1.130 (9) | 0.8158 | 差未検出 |
| reverb-pad | 243.964±0.590 | 242.763±0.489 | -1.200±0.562 | [-1.603, -0.798] | -6.750 (9) | 0.0006689 | 短縮 |
| chain-pad | 262.612±1.338 | 260.874±0.394 | -1.738±1.325 | [-2.686, -0.790] | -4.149 (9) | 0.01494 | 短縮 |
| release-tail | 65.730±0.508 | 65.556±0.588 | -0.174±0.410 | [-0.468, +0.120] | -1.340 (9) | 0.8158 | 差未検出 |
| auto-reverb-mix | 296.661±0.715 | 295.711±1.632 | -0.949±1.706 | [-2.170, +0.271] | -1.759 (9) | 0.5622 | 差未検出 |
| auto-chorus-depth | 292.156±2.165 | 291.354±1.356 | -0.802±2.824 | [-2.822, +1.219] | -0.898 (9) | 0.8158 | 差未検出 |
| auto-compressor-threshold | 239.242±2.462 | 238.192±0.672 | -1.051±2.426 | [-2.786, +0.685] | -1.370 (9) | 0.8158 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E68-reverb-filled-kernel/measurements.json)（48 KiB）。
共通Size/Fsの正の倍率・round/clampはLENGTHSの順序を保ち、reset/prepare/Size変更でwarmupを各長さへ戻す。最長線が0なら他7線も0であることを、常時warmup版との比較テストで確認。元のE30分離ループ案と異なり、read/LPF/Wetの融合順序を保った。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E68-reverb-filled-kernel/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E68-reverb-filled-kernel/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
