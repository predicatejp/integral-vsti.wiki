# 最終C36の音声精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

基準main `d937f28ad00e755a1aefd7c0c01dd967464a630a` と最終C36 `e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80` を比較した。公開用コミット`94aa1ab3cb7e8263e5b4f9422c38e535a8016528`のsrcは実測C36と同一である。Linux x86_64 GNUとWindows x86_64 MSVCの**合計1,662条件が成功**した。判定は左右チャンネルごとの絶対誤差RMS≤1e−4（−80 dBFS以下）、無音を期待する条件は出力0の維持とした。peakは独立した参考値として記録する。

![最終音声精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-audio.svg)

| OS | 条件群 | 件数 | f64最大RMS | f32出力最大RMS | 最大peak | 無音条件 |
|---|---|---:|---:|---:|---:|---:|
| linux | standard | 123 | 6.42740095857e-17 | 0 | 8.881784197e-16 | 3 |
| linux | stress | 348 | 6.94188848464e-14 | 0 | 2.27373675443e-13 | 0 |
| linux | effects | 270 | 9.74258529201e-17 | 0 | 8.881784197e-16 | 0 |
| linux | coherent | 90 | 9.33504104372e-12 | 0 | 4.36557456851e-11 | 0 |
| windows | standard | 123 | 2.10050047232e-17 | 0 | 4.4408920985e-16 | 3 |
| windows | stress | 348 | 6.96244854836e-14 | 0 | 2.27373675443e-13 | 0 |
| windows | effects | 270 | 0 | 0 | 0 | 0 |
| windows | coherent | 90 | 9.3362986918e-12 | 0 | 4.36557456851e-11 | 0 |

## 検査条件

標準41ケース、追加stress116ケース、Effectsの順序・設定変更90ケース、位相を揃えた高振幅/音量操作30ケースを、44.1/48/96 kHzでそれぞれ検査した。各条件のmanifestに従い演奏・ブロック長・音声時間を変更前後で固定し、同じ初期乱数を与えた。標準は4秒音声、追加条件はmanifest記載の時間を使用した。大振幅の波形も正規化せず比較した。WindowsバイナリはWine 11で実行し、2種類の検査driverに別prefixを割り当てた。

再現には公開用コミット`94aa1ab3cb7e8263e5b4f9422c38e535a8016528`と固定mainをcheckoutし、保存したharnessとmanifestを用いる。

`harness/check-audio-rms.py`で左右別のf64差とf32出力へ丸めた後の差を計算した。全信号の有限性、期待サンプル数、基準が無音のときの出力0を確認した。各rate・条件群の境界で共有測定ロックを解放し、CPU16〜31で検査した。音声を解析後に削除し、既存の基準wave cacheは同じbinary SHA/条件のキーで再利用した。

元JSONに全ケースのRMS・peak・波形SHA-256・条件・ソースcommit・ソース/ハーネス/バイナリhashを保存し、`c36-final-audio-summary.json`へ入力JSONのSHA-256付きで集約した。初回Miri設定差と数式候補の下流境界反例は独立した検査資料へ記録した。

## 再現資料

- [全条件・左右別RMS・peak・実装hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/measurements.json)。
- [c36-final-linux-standard-44100.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-standard-44100.json)。
- [c36-final-linux-standard-48000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-standard-48000.json)。
- [c36-final-linux-standard-96000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-standard-96000.json)。
- [c36-final-linux-stress-44100.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-stress-44100.json)。
- [c36-final-linux-stress-48000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-stress-48000.json)。
- [c36-final-linux-stress-96000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-stress-96000.json)。
- [c36-final-linux-effects-44100.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-effects-44100.json)。
- [c36-final-linux-effects-48000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-effects-48000.json)。
- [c36-final-linux-effects-96000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-effects-96000.json)。
- [c36-final-linux-coherent-44100.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-coherent-44100.json)。
- [c36-final-linux-coherent-48000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-coherent-48000.json)。
- [c36-final-linux-coherent-96000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-linux-coherent-96000.json)。
- [c36-final-windows-standard-44100.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-standard-44100.json)。
- [c36-final-windows-standard-48000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-standard-48000.json)。
- [c36-final-windows-standard-96000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-standard-96000.json)。
- [c36-final-windows-stress-44100.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-stress-44100.json)。
- [c36-final-windows-stress-48000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-stress-48000.json)。
- [c36-final-windows-stress-96000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-stress-96000.json)。
- [c36-final-windows-effects-44100.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-effects-44100.json)。
- [c36-final-windows-effects-48000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-effects-48000.json)。
- [c36-final-windows-effects-96000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-effects-96000.json)。
- [c36-final-windows-coherent-44100.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-coherent-44100.json)。
- [c36-final-windows-coherent-48000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-coherent-48000.json)。
- [c36-final-windows-coherent-96000.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-windows-coherent-96000.json)。
- [check-c36-final-audio.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/check-c36-final-audio.py)。
- [check-c36-coherent-audio.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/check-c36-coherent-audio.py)。
- [check-audio-rms.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/check-audio-rms.py)。
- [report-c36-final-audio.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/report-c36-final-audio.py)。
- [c36-final-audio-runs.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-audio-runs.json)。
- [c36-final-coherent-runs.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/c36-final-coherent-runs.json)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V66-final-audio/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
