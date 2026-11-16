# L2: 系列生成を含む30分の連続演奏

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と条件

長時間の位相・ADAA・Envelope履歴が系列生成で変わらないかを、固定基準27ecc45と0faf609で比較する。48 kHz、30分、86,400,000ステレオフレーム。基準は1サンプル生成、候補は最大32サンプルの系列生成を使い、設定・ノート・停止の境界で必ず区切る。

30秒ごとに全波形、全FilterとClipper、1/4/8/16/32 Polyphony、1/3/7 Unison、Keep/Zero/Random、最大10秒のAHDSR、Mod 0〜200%などを切り替える。127サンプルごとにCutoff・Resonance・Amount・Pan・Mod・Gain・Mixのいずれかを変更し、ノートは0〜127から固定seedで選ぶ。601秒ごとにstopを挟む。3Osc/Masterの+12 dB、Q=10、Clipper Gain=48 dBを含む。NoiseとRandom位相の初期seedだけを共通化し、FTZ/DAZは通常処理と同じとする。

時間・位相・振幅を合わせ直さず左右の全サンプルを比較する。f32欄は内部f64出力のf32換算比較である。

## 結果

最大絶対差はf64で7.10543×10⁻¹⁵（−282.97 dBFS）、f32換算で1.42109×10⁻¹⁴（−276.95 dBFS）。誤差RMSは3.82314×10⁻¹⁷、参照音声RMSは3.28746。両精度とも目標0.001未満で、全出力が有限だった。大きな差の蓄積を検出しなかった。

[[logs/assets/optimization-12h-2026-11-04/L2-long-series/error.png|alt=30分の生成時間に沿った最大絶対誤差]]

数値差0の区間は図の下端−360 dBFSへ表示している。

## 再現

固定基準をbefore/afterへ展開し、afterへcandidate.patchを適用する。同じディレクトリへ2つの検証ソースを保存する。

```sh
python3 build_long_compare.py --before before --after after --output comparison --main-source long-differential-series.rs
comparison/compare 48000 1800 output
```

- [build_long_compare.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L2-long-series/build_long_compare.py)
- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L2-long-series/candidate.patch)
- [error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L2-long-series/error.csv)
- [long-differential-series.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L2-long-series/long-differential-series.rs)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L2-long-series/metadata.json)
- [result.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L2-long-series/result.json)
- [worst.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L2-long-series/worst.txt)
