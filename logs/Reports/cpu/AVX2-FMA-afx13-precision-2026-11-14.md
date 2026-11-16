# AFX13: 2Voice・4lane Filterの精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：各Voiceの左右を処理する2lane SVFを、隣接2Voiceの4laneへ束ねる。各Voiceは子Filterと履歴を所有し、SynthはVoiceメソッドから得た出力を従来のVoice順で加算する。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `38006c7dacb0b1732ea7212c95f9bdc770d8651e`。本体+254/−22行、テスト+158行、State/依存追加0。

各Voice内の入力生成→Filter→時計更新の順序を維持し、独立したVoice間の順序だけを変更した。mul/sub/addの演算順を維持し、FMAを使わない。設定不正・静音・異なるFilterタイプでは既存処理へ戻る。

44.1/48/96kHz、6応答、固定1kHz・20kHz/Q10・29sampleごとの端点変更・連続掃引・タイプ混在/不正入力/reset、振幅0.25/1/100000。270実行のうちタイプ遷移パターンは同じ設定を6回繰り返す。

16,929,000 pair-frame（2Voice×左右で67,716,000値）を基準Filter2台と比較し、bit不一致0。絶対RMS/peak差0。

![レート別比較量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx13-precision/precision.svg)

DSPと標準ハーネス169テスト合格。追加のVoice試験ではNote On/Off、再発音、片側停止、portamento、タイプ切替、フィルタ残響、Windows用共有cutoff cacheの有無を比較した。

Miriはnightly-2026-10-18、`+avx2,+fma`、プロジェクト既定の`-Zmiri-no-extra-rounding-error`でFilter境界テスト1件が合格（21.38秒）。laneごとの非有限値処理、片側reset、タイプ混在を含む。最初の外部小projectではMIRIFLAGSを引き継がず、Miriが同じtan入力に異なる丸めを付加して数値比較が停止した。既定flagを適用した再実行では同じbit比較が合格した。

Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。音声検証はFTZ/DAZを有効化。静的asm probeはcodegen-units=1で、全入口（fallbackを含む）は664→951命令、YMMを使う命令は18→114。静的コード量と実行時間は区別する。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx13-precision/measurements.csv)、[条件・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx13-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx13-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx13-precision/filter-pair-audio.rs)。

再現時は基準commitを`baseline`へ、そのコピーを`effects-filter-pair`へ置いてpatchを適用する。両ディレクトリと同じ親へ比較用ソースを配置する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma filter-pair-audio.rs -o check
./check > measurements.csv
```

性能判定：不採用。全41ケースで4短縮・14差未検出・23悪化。auto-cutoff-amountの約12.72ns短縮に対し、複数の設定で6〜19ns悪化し、追加規模に見合う全体利益がなかった。

[調査の索引](AVX2-FMA-2026-11-14)
