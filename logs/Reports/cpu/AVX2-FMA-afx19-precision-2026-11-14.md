# AFX19: tan有理7段近似の精度

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：カットオフの連続変更で実行する`tan`を短いHorner多項式と1回の除算に置き換え、演算時間と精度の交換条件を調べる。

**絶対RMS誤差−80 dBFSを超える条件がある。採用候補から分離した速度比較である。**

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `4d32845893ad9c73e3ed84565ad920c0060ad668`。追加Stateと依存関係は0。`x=π×cutoff/sample_rate`、`z=x²`として `x (−z³ + 378z² − 17325z + 135135) / (−28z³ + 3150z² − 62370z + 135135)` を使用する。Horner評価にFMAを用いる。

Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化。精度検証は標準41ケースの速度試験と区別する。

44.1/48/96 kHz、LP1/LP2/HP1/HP2/BP1/BP2、1秒のステレオ997/1579 Hz正弦入力。設定は1 kHz/Q=.707、20 kHz/Q=10、29 sampleごとの20 Hz/Q=.5と20 kHz/Q=10の切替、20〜20000 Hzの4 Hz掃引/Q=4。各設定を振幅.25/1/100000で比較した。f32欄は両実装のf64出力をそれぞれf32へ丸めてから差を計算した。

| 入力振幅 | 条件数 | 最大絶対RMS f64 | 最大絶対RMS f32 | RMS超過条件数 |
| --- | ---: | ---: | ---: | ---: |
| 0.25 | 72 | 5.92564766e-08 | 7.28526703e-08 | 0 |
| 1 | 72 | 2.37025906e-07 | 2.91410681e-07 | 0 |
| 100000 | 72 | 0.0237025905 | 0.0303808808 | 13 |

各振幅の最悪条件は44.1 kHz、HighPass2、29 sampleごとの端点切替。入力振幅100000は高出力時の絶対誤差拡大を確認する追加ストレス条件である。

![絶対RMS誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx19-precision/precision.svg)

係数の100000点走査（0〜π×20000/44100）では、`tan`に対する最大絶対差3.03729175e-08、最大相対差4.46739666e-09。

後段CompressorのKneeを1e−200 dBへ設定した1秒の検証では、入力振幅.25、44.1 kHz、LowPass1、cutoff=1000 Hz、Q=.707、Compressor Threshold=−29.1348062334023687 dB、Ratio=4、Attack/Release=0、Makeup=0、Mix=1とした。絶対RMS差はf64 0.000151952096、f32 0.000151952097（-76.37 dBFS）、最大絶対差は0.0349349148。係数差が小さい条件でも、後段の分岐境界で誤差が増幅される。既存のKnee動作はそのまま比較した。

既存Filter単体テスト10件は合格したが、上表の追加精度条件には超過が残る。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx19-precision/measurements.csv)、[構成・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx19-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx19-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx19-precision/filter-rational7-audio.rs)。

再現時は基準commitを`baseline`へ、そのコピーを`effects-filter-rational7`へ置いてpatchを適用する。両ディレクトリと同じ親へ比較用ソースを配置する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma filter-rational7-audio.rs -o check
./check > measurements.csv
```

[誤差と速度の比較](AVX2-FMA-error-tradeoffs-2026-11-14)・[調査の索引](AVX2-FMA-2026-11-14)

標準41ケース×44.1/48/96kHzの123条件を固定main音声とblock256で比較した追加検証では、全条件の絶対RMSが1e−4未満だった。最大の左右別f64/f32 RMSは`4.8093290952436836e-11`。通常の標準条件の精度合格と、上記の極小Knee・高振幅ストレスでの誤差超過を区別する。[標準123条件の元データ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx19-precision/standard-audio.json)。
