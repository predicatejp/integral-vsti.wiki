# C32: パラメーター配送・Voice・発振器の独立レビュー

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

統合候補 `b6398c2377c4296eb0aa045a7efee425f1efe51b` のmain差分を、実装担当と別の担当者が確認した。SSE2変更mask、数値変更項目だけの保存、prepared/SINGLEの前提、WindowsのVoice間カットオフ倍率共有、帯域テーブルの2要素評価、ADAA係数セル読出しについて修正を要する所見はなかった。

![独立レビューの追加照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C32-core-state-review/c32-core-review.svg)

## パラメーターの比較と保存

SSE2は16個のf64比較を−1/0として圧縮する。shuffleは各64bit laneの下位32bitを順番どおりに取り、符号付きpackは−1/0を保持するので、movemaskのbit位置は元のパラメーター位置に一致する。全128個は16個ずつ範囲内から読み、残り6個はscalarで比較する。対象x86_64が必須とするSSE2と非整列loadだけを使う。

NaNを変更、±0を同値とする点はRustの数値比較と一致する。追加試験は±0、NaN、±∞、最小正規値、subnormal、通常値を混在させた4,096組で548,864項目と548,864個の非空範囲を照合し、全て一致した。wordsのbit数もscalar変更数と一致した。

Synthの疎保存は数値が変わった位置だけを書き、±0だけの符号変更では既存のDSP値を維持する。VST保存はPluginのprocessor_parameters.snapshot、表示はcontroller_parametersから行う。オートメーションの適用値は別に書き戻されるため、DSPの数値cacheとVSTの保持値を混同しない。既存の符号付き0混在試験と、各換算関数の零端点も確認した。

## preparedと単一発振器の前提

Note On、停止、reset、音程／Tune／レート変更は準備済み状態を失効させる。Waveform・Unison・Detuneは該当発振器、Phaseは全発振器、Modの0⇔非0は受け側を失効させる。Osc2/3のUnisonは初期値1から変更する経路がなく、SINGLEの1要素ループが成立する。再発音はNote Onを経由し、active=falseからtrueへ戻す際も準備が行われる。

Mod=0の通常読出しは保持位相を用いる。Voiceはphase_modulated=falseのときphase_modulation=0を渡す。位相変調を有効化すると周波数cacheのkeyも変わり、その時点の波形・周波数のADAA bankを構築する。無音発振器も位相・乱数・ADAA履歴を進め、出力だけを省く。

## Windowsのカットオフ倍率共有

共有値はcentから既存powf式で得る倍率だけで、ノートHz、フィルタ履歴、Envelope、Fsは各Voiceが持つ。32 sample区間の各位置に専用cacheを置き、先頭の準備用sampleを除いたpipelineでも同じ位置を使う。系列が32 sample以内という呼出し条件をSynthのchunks_mut(32)で確認した。Voiceの加算順序も維持する。

追加試験では4 Voice、長さ0/1/2/7/31/32、44.1/48/96kHzとNaN/∞/0/負レート、Mod切替、Filter切替、Amount、portamento、Note On/Off、停止を組み合わせた。通常の非共有経路と14,016 frameがf64 bit一致した。不正レートでは準備・位相・Envelopeを更新せず、次の有効レートで通常の処理へ戻る。

## テーブル読出し

2ユニゾンのSSE2評価は、scalarと同じ折返し・Horner演算順・クロスフェード・符号を各laneに適用する。positionは既存の有限位相と生成済みlengthから[0,65536]、係数loadはsafeな16byte slice取得後に行う。混合率0のlaneはblend演算結果ではなく元値を選ぶ。既存の全帯域・端点・補間走査テストを確認した。

ADAAは6係数を含む48byteセルを先にsafe sliceで取得する変更で、読出し値・little-endian解釈・演算順は同じ。整数位置のu32経由変換は非負範囲の零拡張であり、新しいunchecked memory accessを追加しない。生成済み全テーブルに端点セルが存在することを確認するテストが追加されている。

このページは状態遷移・安全性のレビュー記録である。追加検証は独立した一時driverから実行し、コンパイラー・flags・ソース／driver／実行ファイルのSHAをJSONへ保存した。

## 再現資料

- [独立レビューと状態遷移の検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C32-core-state-review/measurements.json)。
- [c32-core-review.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C32-core-state-review/c32-core-review.patch)。
- [review-c32-core-driver.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C32-core-state-review/review-c32-core-driver.rs)。
- [review-c32-core.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C32-core-state-review/review-c32-core.py)。
- [prepare-c32-core-review-report.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C32-core-state-review/prepare-c32-core-review-report.py)。
- [c32-core-review-tests.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C32-core-state-review/c32-core-review-tests.log)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C32-core-state-review/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
