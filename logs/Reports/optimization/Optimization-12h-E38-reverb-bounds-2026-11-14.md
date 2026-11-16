# E38-reverb-bounds：Reverbの遅延線境界検査を準備状態の検証へまとめる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Reverbの8本の遅延線は同一サンプルで同じ位置へ読書きするが、読み出し8回と書込み8回の境界検査が残る。

## 変更と評価

準備済み領域を入口で検証し、非公開状態の長さ・cursor不変条件に基づいて読書きの2箇所をget_uncheckedにする。命令数333→282、分岐32→17。new/prepare失敗/reset/サイズ変更後の安全性テストとMiriを追加検証した。

採用しない。7ケース中4ケースで悪化し、ReverbPadは+3.336 ns、Chainは+3.039 ns。対象のautoReverbも平均+1.027 nsで短縮しなかった。全fingerprint一致、200万frameの状態更新比較もbit一致、Miri端点検証に合格したが、速度利益がないためsafe実装を維持する。

## 測定条件

- 基準：`53b54d4f826abbe3dba6e46248ea28853102211c`（source SHA-256 `225175bef0c4a3e2c9c92ded6d770fa72736b4c93a9b212996d03f328a5ab02d`）。
- 候補：`d0b52fd75dcc2f3df568322807c4692b6dd231c4`（source SHA-256 `0cb47a6cc00b62c379bdcf975dde5388c9950ae88f8b576fc96262ab2685fcbe`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111338`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの遅延線境界検査を準備状態の検証へまとめるの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E38-reverb-bounds/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 17.256±0.366 | 16.873±0.394 | -0.383±0.129 | [-0.475, -0.291] | -9.403 (9) | 2.978e-05 | 短縮 |
| saw-chords | 165.206±0.327 | 166.051±0.276 | +0.845±0.521 | [+0.473, +1.218] | 5.133 (9) | 0.00185 | 悪化 |
| reverb-pad | 253.708±0.256 | 257.044±0.444 | +3.336±0.499 | [+2.979, +3.693] | 21.143 (9) | 3.335e-08 | 悪化 |
| chain-pad | 272.046±0.368 | 275.086±0.219 | +3.039±0.398 | [+2.755, +3.324] | 24.159 (9) | 1.194e-08 | 悪化 |
| release-tail | 67.928±0.221 | 67.751±0.364 | -0.177±0.527 | [-0.554, +0.200] | -1.060 (9) | 0.408 | 差未検出 |
| auto-reverb-mix | 312.057±2.041 | 313.084±0.828 | +1.027±2.371 | [-0.669, +2.723] | 1.370 (9) | 0.408 | 差未検出 |
| auto-chorus-depth | 314.113±1.103 | 316.256±0.983 | +2.143±1.064 | [+1.382, +2.905] | 6.368 (9) | 0.0005202 | 悪化 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E38-reverb-bounds/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E38-reverb-bounds/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E38-reverb-bounds/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
