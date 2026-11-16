# 最終実装の追加レート比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

[調査の索引](AVX2-FMA-2026-11-14)

最終実装`4736ce6233de8d27d269f9c83d611aadffd61627`と固定main `ba12d02` を、44.1 kHz・96 kHzで補助比較した。48 kHzの30ブロックによる主判定は[最終独立レビュー](AVX2-FMA-Final-Statistics-Review-2026-11-14)へ分ける。

| OS | Hz | main最大平均ns | 最終最大平均ns | 短縮 / 差未検出 / 悪化 | 200ns以内 |
| --- | ---: | ---: | ---: | --- | ---: |
| linux | 44,100 | 274.849 | 227.226 | 40 / 1 / 0 | 36/41 |
| windows | 44,100 | 269.366 | 229.034 | 38 / 3 / 0 | 35/41 |
| linux | 96,000 | 285.411 | 230.058 | 37 / 4 / 0 | 36/41 |
| windows | 96,000 | 287.581 | 236.185 | 38 / 3 / 0 | 34/41 |

各比較は41ケース×前後×10ブロック＝820実行。ブロック内の順序は新規seedで無作為化し、ブロック間5秒休止、各実行のburn-inは10ms以上かつ演奏1周以上、準備音声2秒、測定音声4秒分とした。256 frame、CPU0固定、対応t検定（df=9）と41ケース内Holm補正を使用する。WindowsはMSVC binaryをWine 11上で実行した。

全シャッフル順・休止・burn-in・計測時間換算・t/p/CI/Holm・実binary/harness hashを独立に照合した。全ケースの測定区間の音声fingerprintは前後一致した。各比較内の補正であり、48 kHzの結果と混ぜた再判定はしていない。実行driverには当時の終了見込みの上限時刻を保存しており、再実行時はdeadlineを新しい実験枠に合わせる。

4つの補助比較で有意な悪化は検出しなかったが、差未検出は同等性の証明ではない。

- [linux 44,100 Hzの全統計・図・測定値](AVX2-FMA-final-4736-linux-44100-2026-11-14)
- [windows 44,100 Hzの全統計・図・測定値](AVX2-FMA-final-4736-windows-44100-2026-11-14)
- [linux 96,000 Hzの全統計・図・測定値](AVX2-FMA-final-4736-linux-96000-2026-11-14)
- [windows 96,000 Hzの全統計・図・測定値](AVX2-FMA-final-4736-windows-96000-2026-11-14)

[独立監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/additional-rates/final-additional-rates-audit.json)、[全比較の事前計画と実行記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/additional-rates/final-additional-rates-plan.json)、[実行driver](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/additional-rates/run-final-additional-rates.py.txt)、[最終比較の時刻再評価driver](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/additional-rates/run-final-windows-96000.py.txt)、[独立計算ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/additional-rates/audit-additional-rates.py.txt)、[パス表記の対応](AVX2-FMA-Reproduction-Paths-2026-11-14)。
