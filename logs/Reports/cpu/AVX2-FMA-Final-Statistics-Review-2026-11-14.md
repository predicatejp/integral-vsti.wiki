# 最終30ブロック比較の独立レビュー

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

[調査の索引](AVX2-FMA-2026-11-14)

固定main `ba12d02` と最終実装 `4736ce6233de8d27d269f9c83d611aadffd61627` の48 kHz比較を、30対応ブロックの生データから独立に再計算した。測定したO26コミットの全DSP sourceは最終コミットの固定checkoutと一致する。両OSとも、保存されている平均・標準偏差・中央値・対応差・t値・df=29・両側p値・95%信頼区間・Holm補正・判定との不一致はなかった。

| OS | 短縮 | 差未検出 | 悪化 | 最終版の最大平均ns | 200ns以内 |
| --- | ---: | ---: | ---: | ---: | ---: |
| linux | 39 | 2 | 0 | 238.969 | 34/41 |
| windows | 37 | 2 | 2 | 238.559 | 34/41 |

両OSそれぞれ30ブロック×82実行＝2,460実行。seedから全実行順を再現し、各ブロックに41ケースの前後が1回ずつ存在すること、欠測・重複がないことを確認した。ブロック間の29休止は全て5秒以上、各実行のburn-inは10ms以上かつ完全scenarioを1回以上通る。2秒分の準備音声、4秒分の測定音声、48 kHz・256 frame、CPU0固定を照合し、計測区間のnsを192,000 frameで割った値も一致する。

実測binary・harness・全DSP sourceのhashを再計算した。音色・ノート・オートメーション・測定部分は共通で、API型を合わせるアダプター以外の測定内容を変えていない。最終版はgeneric CPUにAVX2/FMAを明示し、opt-level=3・codegen-units=16・panic=abort、Windowsはstatic CRTである。各ケースの音声fingerprint・peak・RMSは全ブロックで安定し、前後でも一致した。

## 残る退行

| OS | ケース | 平均差ns | Holm p | 1ブロック除外後も悪化 |
| --- | --- | ---: | ---: | ---: |
| windows | square-lead | +2.5361 | 0.00221039 | 30/30 |
| windows | hard-lead | +5.0573 | 2.52476e-13 | 30/30 |

これは固定mainに対する退行であり、改善ケースの平均へ混ぜて消さない。判定は41ケースを1族とする対応t検定/Holmで、任意1ブロックを除く診断と符号検定/Holmは参考として併記した。これらの参考診断によって主判定を変更していない。

5秒休止のみで独立性を証明したとは扱わない。差の分布とlag-1相関、符号検定、1ブロック除外結果もJSONに保存した。[初回30ブロックのレビュー](AVX2-FMA-Initial30-Review-2026-11-14)も残し、共通ハーネスの再構築で実行命令が一致した初回データを無効扱いしていない。

[Linuxの全監査結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-statistics-review/final-statistical-review-4736-linux.json)、[Windowsの全監査結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-statistics-review/final-statistical-review-4736-windows.json)、[独立計算ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-statistics-review/audit.py.txt)、[パス表記の対応](AVX2-FMA-Reproduction-Paths-2026-11-14)。
