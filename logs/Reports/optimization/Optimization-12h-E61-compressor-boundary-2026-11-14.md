# E61: 微小Kneeでlog2換算の丸め差が増幅される

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

Compressorの検出レベルを20log10(peak)からlog2(peak)×20log10(2)へ変えると、通常条件の誤差は小さい一方、微小な正のKneeで出力が大きく変化した。**精度実験**であり、[標準速度比較](Optimization-12h-E61-compressor-linux-log2-2026-11-14)とは分けて評価する。

![最初の20個の境界失敗例](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/effects-e61-compressor-boundary.svg)

FTZ/DAZを実DSPと同様に有効化した。Knee=1e−200はnormalな有限値なので0へflushされない。Attack/Release=0ms、ratio=4、Makeup=0、Mix=100%。正規化Thresholdを0〜1へ100001等分し、各値について下側閾値の1〜4ULP上の入力を比較した。計400004条件のうち23260条件で絶対誤差1e−4を超え、最大誤差は0.4917903469643791だった。

|項目|反例|
|---|---:|
|正規化Threshold|0.00006|
|Threshold dB|−59.9964|
|入力|0.00100041455121935557|
|下側閾値|0.00100041455121935535|
|変更前の出力|0.00100041455121935557|
|変更後の出力|0|

線形振幅の閾値判定と、対数で求めたレベル差の丸め方向が異なる。微小な負のレベル差がsoft Kneeの二乗・除算で増幅され、過大な圧縮量になる。通常16条件160万frameではf32差0でも、この境界で実際のf64出力差が大きくなったため不採用とした。Kneeの受付範囲を変えて最適化を成立させる方法は採らない。

図とCSVは、全探索で最初に見つかった20件を示す。全400004件の集計はlogへ記録し、都合のよい条件だけを採否に使っていない。

連続音声でも同じ反例を確認した。128サンプルのうち16〜111を上表の入力値、残りを0とすると、絶対誤差RMSはf64で8.663844156715694e−4（約−61.25 dBFS）、f32で8.663844600459512e−4となる。主判定である1e−4（−80 dBFS）を超えるため、不採用はpeak条件だけによるものではない。全ケースのRMS監査は[精度監査](Optimization-12h-Effects-RMS-audit-2026-11-14)へ記録した。

## 再現資料

- [全測定値・環境・ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/measurements.json)。
- [compressor-log2-boundary.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/compressor-log2-boundary.rs)。
- [plot-compressor-boundary.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/plot-compressor-boundary.py)。
- [effects-e61-compressor-boundary.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/effects-e61-compressor-boundary.csv)。
- [effects-e61-compressor-boundary.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/effects-e61-compressor-boundary.log)。
- [compressor-log2-boundary-wave.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/compressor-log2-boundary-wave.rs)。
- [check-compressor-log2-boundary-wave-limited.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/check-compressor-log2-boundary-wave-limited.py)。
- [effects-e61-compressor-boundary-wave-limited.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/effects-e61-compressor-boundary-wave-limited.csv)。
- [effects-e61-compressor-boundary-wave-limited.metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/effects-e61-compressor-boundary-wave-limited.metadata.json)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-boundary/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
