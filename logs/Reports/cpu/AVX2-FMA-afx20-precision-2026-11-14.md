# AFX20: Windows Compressorのexp換算と誤差増幅

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：WindowsのCompressorで、dBからgainへ戻す`exp2`を`exp`に置換した場合の速度利益と丸め差を比較する。

**絶対RMS差0.00642759413（-43.84 dBFS）が目標−80 dBFSを超える。速度比較は採用候補から分離する。**

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `192b5e6786f0d32ad21f5d0f61effeda7ba0ee2a`。Windowsのgain式だけを`exp2(−reduction_db×log2(10)/20)`から`exp(−reduction_db×ln(10)/20)`へ変える。4行追加、Stateと依存関係の追加は0。

Rust 1.99.1 / LLVM 23.1.1、Windows x86_64 MSVC、静的UCRT、Wine 11.0、`opt-level=3`、`codegen-units=16`、`target-feature=+crt-static,+avx2,+fma`。FTZ/DAZを有効化。標準41ケースの速度試験とは別の精度検証である。

128 sample中16〜111番を振幅3、それ以外を0とする単発矩形波を2段Compressorへ入力する。両段ともRatio=4、Attack/Release=0、Makeup=0、Mix=1。1段目はThresholdのVST正規化値0.00055、Knee=0。2段目はThresholdの正規化値0.290172604559971736、Kneeを`(1e−200/24)×24`で生成する。ThresholdのdB変換はどちらも`normalized×60−60`。

1段目の出力差はpeak 8.67361738e-18、RMS 7.51157299e-18。2段目の極小正Kneeの境界を通ると、出力差はpeak 0.0074219464、RMS 0.00642759413になる。微小な換算誤差でも後段の分岐結果が変わる反例であり、既存Knee動作への修正は加えない。

![2段Compressorの出力と差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx20-precision/precision.svg)

[128 sampleのCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx20-precision/measurements.csv)、[構成・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx20-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx20-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx20-precision/compressor-exp-wave.rs)。

再現時は基準commitを`baseline`へ、そのコピーを`effects-compressor-exp`へ置いてpatchを適用する。同じ親へ比較用ソースを置き、Windows MSVCターゲット・静的UCRT・AVX2/FMAを指定してコンパイルし、実行した標準出力をCSVとして保存する。必要な環境構築は[開発資料](Development)を参照。

[誤差と速度の比較](AVX2-FMA-error-tradeoffs-2026-11-14)・[調査の索引](AVX2-FMA-2026-11-14)

標準41ケース×44.1/48/96kHzの123条件を固定main音声とblock256で比較した追加検証では、全条件の絶対RMSが1e−4未満だった。最大の左右別f64/f32 RMSは`2.6975460496081334e-17`。通常の標準条件の精度合格と、上記の極小Knee・高振幅ストレスでの誤差超過を区別する。[標準123条件の元データ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx20-precision/standard-audio.json)。
