[最適化調査](Effects-Optimization-2026-11-07) / Compressor

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

# Compressor: 指数・対数計算と状態精度の比較

現在の試作における[インパルス・矩形パルスの各内部変数と出力応答](Compressor-Impulse-2026-11-10)を追加した。

<!-- GENERATED:final-results:BEGIN -->
## 最終候補と元draftの正式比較

元draft `e1d334a82d1c7b6b63742efc56252a121f0580dc` と最終候補 `195411ef12caccae0d6f8dad9edf652c52ad1e40` を新しい固定seedの16対応ブロックで比較した。初回候補間の探索結果とは分け、全425比較にHolm補正を適用した。

各値は平均±標本SD。時間はns/stereo frame、差は最終−元。CIは対応差のpointwise 95%信頼区間。

| 48 kHzの条件 | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| コンポーネント固定On | 16.279 ± 0.093 | 11.968 ± 0.043 | -4.310 ± 0.088 | [-4.357, -4.263] | -194.989 (15) | 2.54e-24 |
| 音源全体・Saw chords On | 204.031 ± 0.379 | 199.295 ± 0.260 | -4.736 ± 0.460 | [-4.981, -4.491] | -41.182 (15) | 3.08e-14 |

[全425条件の統計表](Effects-Optimization-Statistics-2026-11-07)では各条件のブロック数と検定統計量を表示する。

正式比較の測定区間での最大絶対誤差は `4.44089e-16`。測定区間の相対誤差RMSの最悪値は -312.92 dB。個別の境界・尾部試験は下記の探索記録に分けて示す。

![Compressor formal comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/figures/compressor-cases.png)

[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/measurements.csv) · [波形誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/audio-audit.json)

調査開始時draftからの変更量は追加40行・削除3行（試験を含む）。
<!-- GENERATED:final-results:END -->

[Compressor試作 PR #77](https://github.com/predicatejp/integral-vsti/pull/77) は、左右のsample peak最大値から圧縮量を求め、減衰dBをAttack/Releaseで平滑化する。圧縮域では毎サンプルの対数と、減衰dBから振幅へ戻す指数が必要になる。今回はこの音響動作を維持し、計算式と状態の持ち方を比較した。方式の背景は[Compressor調査](Effects-Compressor-2026-11-05)、操作値と接続位置は[試作仕様](Effect-Prototypes-Compressor-2026-11-06)を参照。

## 採用した最終構成

round4の `195411ef12caccae0d6f8dad9edf652c52ad1e40` を採用する。16対応ブロック・全425比較へのHolm補正では、Compressorの52条件中38条件で短縮を検出し、14条件では差を検出せず、有意な増加は0条件だった。48 kHzのコンポーネント固定Onは元draftより26.48%短縮した。全体Synthの条件ごとの結果は正式比較表に示し、単体の短縮率と区別する。

元draftからの変更は`compressor.rs`と`synth.rs`の追加40行・削除3行（回帰試験を含む）。最終commitで116 Rust tests、fmt、clippy、100インスタンスのC++ ABI試験とGUI操作・復元・再表示、VST3 Validatorの47試験に合格し、Windows MSVCバンドルZIPを生成した。パラメーター換算は元draftと同じで、出力gainのexp2換算・履歴更新後の無音分岐・共通状態を先に置く配置を採用した。

[最終sourceの変更量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-source-size.json)・[commitに対応する検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/results.json)・[全425比較の統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.json)。

## 比較の範囲

同一の入力・設定列に対する出力を比較し、誤差RMS/参照RMSを10⁻⁴（−80 dB）以下とする。最大絶対差も記録し、Offと無音は別にbit一致を要求する。DSP入力・出力と平滑化状態をf64に保つ案を基本とし、状態f32化は独立した候補として扱った。

「独立候補の初期診断」節の単体時間は **初期診断値** で、単位は **ns/stereo frame**。screen01は3ブロック、screen02〜07は5ブロックであり、現行の最低10ブロックを満たさない。screen04〜07の保存metadataは150 ms burn-in・400 ms測定・2秒休止で、休止時間も現行の最低3秒に達しない。screen01〜03は同一binaryと独立metadataを保持していないため、当時の全条件を同じ実行物で再現できるとは扱わない。数値は探索履歴に限定し、最終の採否・有意差・確定改善率は要件を満たす後続比較で判断する。「連続変更」は全設定を動かす計算負荷の切り分けを表す。

[記録区分の詳細](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/INITIAL-DIAGNOSTIC-NOTICE.md.txt)、[初期診断一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/REPORT.md.txt)、[初期集計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/summary.json)。

## 極小Kneeの精度境界で候補を限定

元draftと第1案の比較で、48 kHz、Threshold=−28.0008 dB、Ratio=20、Attack/Release=0 ms、Knee=10⁻¹⁰⁰、Makeup=0 dB、Mix=100%、左右入力0.0398070505216571のとき、元draftの出力0に対し第1案は入力と同じ値を出した。元の式にも対数の丸めと1/Kneeによる増幅があるが、今回の目的は既存波形との差を制限することなので、ln・lower_gain置換を含む第1案は採用対象から外す。通常の演奏条件だけでは見つからなかった境界である。

残す候補は **出力gainのpowfだけをexp2へ換算する** 小案と、履歴更新後の無音出力計算を省く1分岐である。log10、knee下端のpowf、時定数のexpは元の式を維持する。保守版＋無音省略の独立境界検証では、FTZ/DAZの両状態を含む42,862条件対で減衰状態が一致し、参照無音の不一致と非有限値は0、最大絶対出力差は1.39×10⁻¹⁷だった。

[境界検証の集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/compressor-table-boundary/conservative/summary.json)、[全条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/compressor-table-boundary/conservative/boundary.csv)、[source指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/compressor-table-boundary/conservative/manifest.json)。

## 最終候補の単体比較

出力gainの等価なexp2換算と、release履歴更新後の無音分岐を残した。無音分岐は入力へ0を乗じ、FTZ/DAZ下の非正規化数と符号付きゼロの扱いを保つ。Stateは112 bytesのまま。元draftのコンポーネントに対して+36/−1行（うち回帰試験30行）である。

新たに固定した43候補の共通ハーネスを、10無作為ブロック・150 ms以上かつ最低1周のburn-in・400 ms以上測定・5秒休止で比較した。全157対へHolm補正を適用する。単位はns/stereo frameで、負の変化率は短縮。全設定変更は計算負荷の診断条件とし、通常演奏の代表オートメーションとは区別する。

|条件|元draft平均|最終候補平均|対応平均差|Holm判定|
|---|---:|---:|---:|---|
|固定入力|15.2627|10.8956|-28.613%|短縮|
|閾値以下の低入力|3.7952|3.7572|-1.001%|差未検出|
|全設定の連続変更|36.3772|32.7716|-9.912%|短縮|
|Off|0.2012|0.2018|+0.263%|差未検出|
|無音|3.8008|2.8186|-25.842%|短縮|

無音分岐を加えないexp2単独案と比べると、固定入力は0.283 ns（2.66%）増え、無音は25.32%短縮した。両差ともHolm補正後に有意である。元draftに対する発音時と無音の短縮を両立する方を選んだ。

通常/長時定数検証の最大相対RMS差は3.50×10⁻¹⁶（通常で−309.12 dB）、最大絶対差3.55×10⁻¹⁵。Off/無音はbit一致。恒久回帰では、無音経路と極小の通常値を通す経路で同じreleaseを進め、その後の閾値以下の入力で出力が一致することを確認する。これにより再発音のattackで履歴差を隠さない。116 Rust tests、fmt、clippyに合格した。

![Compressor全単体候補](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/compressor-candidates.png)

図の†は精度条件を満たさない候補を示す。主3条件の123対をCompressor/Limiterの2図に表示し、低入力・無音と別基準による34対を次図に表示する。全157対の対応は[図の一覧JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/figure-coverage.json)に保存した。

![追加34比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/additional-comparisons.png)

[全結果・精度判定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/RESULTS.md.txt)、[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/comparisons.json)、[測定生値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/raw.jsonl)、[条件と再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/README.md.txt)。

## 最終候補の採用条件と統合時の配置

最終確認は、パラメーター換算を元draftへ戻したround4の `195411ef12caccae0d6f8dad9edf652c52ad1e40` に対して行った。DSP本体の保守的な指数換算、無音時の計算省略、共通状態の配置を維持する。

通常音声の−80 dB条件に加え、極小Knee、Off、無音、長いrelease後の再発音を保つことを採用条件とした。出力gainだけのexp2換算と履歴更新後の無音分岐を採り、対数・knee下端・時定数係数には元の計算式を使う。追加FX時間の正規化値から実時間へのexp2換算も比較したが、保存ABIを含む統合検証の判断により、最終構成のパラメーター換算は元draftの式を維持する。[保存換算の判断](Effects-Optimization-Shared-2026-11-07#保存abiの照合に基づくパラメーター換算の選択)を参照。

統合側では`SynthesizerState`を`repr(C)`とし、共通状態の後にCompressorを置く。これによりFXの大きさが共通項目の配置順を変えない形にする。音声処理の計算式や所有関係を追加せず、状態の宣言順を固定する小さい変更である。単体の指数計算削減と全体の配置変更を分けて評価し、他候補に対する短縮率を最終版の改善率へ転用しない。

[round4の最終確認commit](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/heads.json)、[配置案採用時の選択記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/round3-selection.json)、[配置候補の独立レビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/layout/review.md.txt)。

## 独立候補の初期診断

| 候補 | 初期診断の観測 | 当初の検証方針 |
| --- | --- | --- |
| 出力の10進指数を`exp`または`exp2`へ変更 | 初期screen01では基準15.111に対し`exp`11.605、`exp2`10.374。共通排他導入前の参考値なので、後続screen02で`exp2`を再比較した | `exp2`を次段階へ進める |
| 出力だけを`exp2`へ変更 | screen02: 固定15.224→10.764、連続変更36.563→32.676 | 同じ関数を使える設定変更時の換算も調べる |
| Makeup・knee下端・時間係数も`exp2`へ変更 | screen02: 基準15.224/36.563に対し10.753/22.485（固定/連続変更） | 単純な等価式として統合候補へ進める |
| 対数の底を変更 | screen04: 10進対数を使う基準15.219/36.394に対し、dB換算の`exp2`と自然対数を使う案8.568/21.154、2進対数案8.794/21.128 | 標準自然対数を後続検証へ進めた。極小Knee境界で後に除外 |
| Ratio・Knee・Mixなどの係数cache | 初期screen01では固定15.111→15.091、連続変更36.530→36.872 | 状態・更新分岐を増やす根拠が得られなかった |
| 独自の対数近似 | 4〜6次Chebyshev近似や対数の級数を比較。screen04の4次近似8.530/21.846に対し標準自然対数8.568/21.154。4次近似の通常音声RMS差は−97.86 dB | 標準関数に対して追加コードを正当化する利益がなく、近似関数を追加しない |
| 内部状態f32化 | screen05の通常DCケースではRMS差−80.42 dB。別のAttack=10,000 ms試験では−52.58 dBとなった | 時定数の長い平滑化状態をf32へ縮小しない |
| f64状態を保ち、ln/exp2だけf32化 | screen06: 最初の統合候補8.291/20.153に対し8.472/20.519。RMS差−146.43 dB | 当初の通常検証では精度条件内。型変換と範囲分岐を含めて後続比較し、極小Knee境界で除外 |
| Ratio由来の傾き1値だけcache | screen06: 最初の統合候補8.291/20.153に対し8.432/20.549 | 小さいcacheでも利益が得られず追加しない |
| 減衰状態が厳密に0の間は`exp2(0)`を省略 | screen07: 閾値以下/無音3.85→3.08。一方、通常固定8.58→8.95、連続変更20.02→20.62 | 当初は統合を保留し、後続の全体Synthと新共通単体で再比較 |

表の小さな中央値差を統計的な優劣の確定とは扱わない。追加の状態・近似・分岐を導入する候補には、少なくとも対応する利益が必要になる。screen06/07は最初の統合候補に対する比較であり、元PR全体の改善率ではない。

## 関数テーブルの追加比較

lnとexp2を、それぞれ257点・約2 KiBの線形補間へ置き換える案を、第1案に対して独立に比較した。lnの近似でknee領域外の二次式を評価しないための下端処理も含む。33条件・10対応ブロック・100 ms以上かつ最低1周のburn-in・5秒休止を用いた。

| テーブル化 | 単体固定の基準 ns/frame | 候補 ns/frame | 対応平均差 | Holm判定 |
| --- | ---: | ---: | ---: | --- |
| lnだけ | 9.304 | 8.051 | −13.46% | 短縮 |
| exp2だけ | 9.279 | 11.488 | ＋23.80% | 悪化 |
| 両方 | 9.301 | 10.048 | ＋8.03% | 悪化 |

lnだけは短縮したが、3案とも極小Kneeで元draftとの出力一致を満たさず、採用対象から外した。補間と整数指数の組立てにも費用があり、表への置換だけで高速になるとは限らなかった。これらは第1案を対照にした研究比較であり、最終版の改善率ではない。

![Compressor function tables](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/compressor-table-safe/table-cpu.png)

[比較条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/compressor-table-safe/README.md.txt)、[全33対の結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/compressor-table-safe/RESULTS.md.txt)、[統計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/compressor-table-safe/result/comparisons.json)。

## 初回候補の計算式（極小Knee境界で除外）

```text
10^(d/20) = exp2(d * log2(10) / 20)
20 * log10(x) = 20 * log10(e) * ln(x)
exp(-1000 / (t_ms * Fs)) = exp2(-1000 * log2(e) / (t_ms * Fs))
```

初回候補では標準ライブラリの関数で上記の等価式を評価した。コンポーネントは112 bytesのまま、DSP部分の変更は+13/−9行だった。実数としての式は等価でも、極小Kneeで丸め差が増幅されるため、最終候補では出力gain以外を元の式へ戻した。

この段階では、追加FXのAttack/Releaseを正規化値から実時間へ戻す換算にも、別途検査した等価な`exp2`式を使った。UIの整数tickと往復対応を保ったが、最終構成ではパラメーター換算を元draftへ戻した。

## 初回候補の通常条件の精度

1秒の比較は44.1/48/96/192 kHz、固定音、閾値以下、hard/soft knee、即時または長い時定数、全設定変化、Off、noise、無音、段差、reset、ramp、DC、impulseで行った。通常音声の最大RMS差/参照RMSは1.7319×10⁻¹⁵、最大絶対差は5.6843×10⁻¹⁴。振幅10⁸⁰の数値ストレスは別のcase14へ保存し、通常音声の最大絶対差へ混ぜていない。

120秒相当の入力・設定変化を4サンプルレートで比較した場合、最大RMS差/参照RMSは8.7430×10⁻¹⁶、最大絶対差は1.2434×10⁻¹³。Offと無音のbit一致を確認した。追加時間換算は全402 tickの整数往復が一致し、100万点の正規化値に対する最大相対差は1.2621×10⁻¹⁵だった。

この段階ではCompressor試作の115 Rust tests、fmt、clippy全対象の警告をエラーとして扱う検査が成功した。後続の極小Knee境界で大きな差を検出したため、最終候補の精度判定は上記の保守版に対して行った。

## 減衰ゼロの計算省略を全体Synthで再比較

第1案に対し、reduction_dbが厳密に0のときだけexp2を省く候補を独立に測った。10無作為ブロック・100 ms以上のburn-inと最低1周・4秒生成・5秒休止、全34対のHolm補正では、On Sine −4.54%、idle −2.99%を検出し、その他の条件では差を検出しなかった。全体音声の9条件は第1案と全6秒bit一致だった。図はこの省略候補を第1案（first）および元draftと比べた結果である。

別のpeak==0省略では、単純なreturn inputがFTZ/DAZ下のsubnormalを元の±0へ変換しない境界差を生んだため、この形は不採用とした。release履歴を更新した後にsample*0を返す修正版は、通常12条件とsubnormal境界8条件でbit一致した。

![Compressor focused comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/focused/compressor-focused.png)


## 再現資料

- [方法とケース定義](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/README.md.txt)、[初期候補の集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/summary.json)、[初回統合候補の式と変更量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/SELECTED.md.txt)。
- [screen04の全性能値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/performance-screen04.json)、[screen06の全性能値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/performance-screen06.json)、[screen07の全性能値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/performance-screen07.json)。
- [通常・ストレス入力の誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/errors-screen06.json)、[120秒の誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/errors-compressor-soak.jsonl)、[f32状態・長時定数の誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/errors-f32-long-times.jsonl)。

<!-- GENERATED:artifacts:BEGIN -->
## 試聴用バイナリと操作盤

バージョンは`dev-195411ef12caccae0d6f8dad9edf652c52ad1e40`。

![Compressor GUI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/gui/compressor-gui-panel.png)

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[検証ログと各stageのcommit](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/results.json) · [ZIP・GUIのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/artifacts.json)
<!-- GENERATED:artifacts:END -->
