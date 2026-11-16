# E73: 2段CompressorのKnee境界と指数換算の誤差

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

E60のWindows向けgain計算を、2段のCompressorで比較した。1段目の微小な出力差が後段の極小Kneeで増幅され、音声誤差の目標を超える反例が見つかったため、**E60のexp置換は不採用**とする。これは音声精度の検証で、速度の実験は[E60](Optimization-12h-E60-compressor-windows-exp-2026-11-14)を参照する。

![2段Compressorの境界検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/effects-e73-compressor-chain.svg)

## 条件

基準C23 `6ffe564844c9d03e7b6540e64f5abd5d2ff84105` とE60 `860faaa1ca07311f26909ca630a7df99f74e2171` のCompressorを使用した。Windows x86_64 MSVC・静的CRTの実行コードをWine 11で動かし、FTZ/DAZを有効化した。

両段のRatio=4、Attack=Release=0 ms、Makeup=0 dB、Mix=100%。1段目のKnee=0、Threshold正規化値を0〜1の20,001点、入力を0.1／0.3／1／3とした。80,004条件のうち、候補間の出力が異なり、後段Thresholdの−60〜0 dBに収まる61,681条件を選んだ。後段Thresholdは基準出力のdB値から求めた正規化値と、その±4 ULPを使い、実際のパラメーターと同じ正規化値から実単位への計算を通す。各Kneeについて555,129条件を照合した。

| 後段Knee (dB) | 最大絶対差 | 1e−4超過条件 |
| ---: | ---: | ---: |
| 0 | 5.551115123e-16 | 0 / 555129 |
| 1e-200 | 0.03980498824 | 2047 / 555129 |
| 1e-12 | 4.440892099e-16 | 0 / 555129 |
| 1e-06 | 5.551115123e-16 | 0 / 555129 |
| 0.1 | 4.440892099e-16 | 0 / 555129 |
| 6 | 4.440892099e-16 | 0 / 555129 |

LinuxではE60が元の式を維持するため、1段目の80,004条件がbit一致した。WindowsではKnee≈1e−200に限って2,047条件が許容差を超え、最大差は0.039804988（約−28.00 dBFS）となった。

## 連続波形の再現

図右は、1段目Threshold正規化値0.00055、2段目0.290172604559971736、2段目Knee≈1e−200の例。128 sampleのうちsample 16〜111へ入力3を与え、前後を0とした。1段目の出力差は約8.67e−18だが、2段目は0.0074219464と0に分かれる。全128 sampleの誤差peakは0.0074219464、RMSは0.0064275941（−43.84 dBFS）であり、単発のf32丸め差だけではない。

旧検出式は線形振幅のlower_gain判定とlog10からのover計算を組み合わせている。境界の丸めによりoverがわずかに負でもsoft-kneeの二乗式へ入り、非常に小さい正Kneeで割ることで大きい減衰量になる場合がある。1段目のgain換算差がこの既存の不連続へ入力を移動させる。単体gainの誤差や一般的な741条件の比較が小さくても、今回の誤差目標を満たす根拠には十分でなかった。

既存のKnee境界の動作を変えてこの最適化を成立させる修正は行わず、E60を撤回する。走査CSVは最初の40反例、波形CSVは全128 sampleを保持し、全件数と最大値は測定JSONへ記録した。

## 再現資料

- [境界走査・連続波形の検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/measurements.json)。
- [effects-c23-before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/effects-c23-before.patch)。
- [effects-e73-compressor-exp.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/effects-e73-compressor-exp.patch)。
- [compressor-exp-chain-boundary.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/compressor-exp-chain-boundary.rs)。
- [check-compressor-exp-chain.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/check-compressor-exp-chain.py)。
- [compressor-exp-chain-wave.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/compressor-exp-chain-wave.rs)。
- [check-compressor-exp-chain-wave.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/check-compressor-exp-chain-wave.py)。
- [prepare-compressor-chain-report.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/prepare-compressor-chain-report.py)。
- [effects-e73-compressor-chain-windows.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/effects-e73-compressor-chain-windows.csv)。
- [effects-e73-compressor-chain-wave.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/effects-e73-compressor-chain-wave.csv)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E73-compressor-chain-boundary/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
