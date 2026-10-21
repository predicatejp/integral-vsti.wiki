# DSP改善の実装と速度測定（2026-10-21）

改善は非正規化数対策、無音省略、発振器キャッシュ、フィルタ係数キャッシュ、Detune/正弦波テーブルの順に独立PRへ分割する。

## 条件

Linux x86_64 / Intel Core i9-14900K / CPU0固定 / governor powersave（周波数固定なし）。Rust 1.99.1、opt-level=3、panic=abort、codegen-units=16。48kHz、32音×7ユニゾン、Detune=30 cent、LP2、既定AHDSR。steadyはSaw、sineだけSine。automationは毎サンプルQを変更する。GUI・ホストキューの費用を含まない。

`benchmarks/dsp.rs`、4096ウォームアップ、20ms以上×7バッチ、3ラウンドのバッチ中央値の中央値。比較する2構成をラウンドごとに順序反転して逐次測定。`--scoped-ftz`は本体と同じMXCSR保存・復元を256操作ごとに実施。初期化・予備発音は計測外。

## 1. 非正規化数対策（PR #16）

processスコープ内（イベント・パラメーターキュー呼出しを含む）でFTZ/DAZを有効にし、終了時に元のMXCSR全体を復元する。DSP状態の極小値をゼロへ落とすため、非正規化数域の残響は一致を要求しない。Miriはレジスタ操作を行わない。通常のdebug/releaseテスト41件、Clippy、format成功。

FTZ/DAZの意味は[Intel公式資料](https://www.intel.com/content/www/us/en/docs/dpcpp-cpp-compiler/developer-guide-reference/2026-0/set-the-ftz-and-daz-flags.html)を参照。本体追加は96行（レジスタ単体テスト含む）、統合テスト2行、計測・手順19行追加/2行削除。依存関係変更なし。

| ケース | 対策前 ns/sample | 対策後 ns/sample | 短縮率 |
|---|---:|---:|---:|
| synth/p32/u7/render | 2763.420 | 2762.428 | 0.04% |
| synth/p32/u7/unchanged | 2765.669 | 2765.409 | 0.01% |
| synth/p32/u7/automation | 2838.901 | 2838.955 | -0.00% |
| synth/p32/u7/idle | 760.719 | 760.785 | -0.01% |
| synth/p32/u7/released | 6963.652 | 875.645 | 87.43% |
| synth/p32/u7/sine | 4005.435 | 4006.162 | -0.02% |
| filter/LowPass2/decayed-tail | 204.467 | 15.276 | 92.53% |

小さな差は周波数変動・測定揺れを含む。Windows/MSVCと実DAWの速度は未測定。通常発音の高速化ではなく、消音後の負荷増大対策として採用する。

[生データ](DSP-optimization-2026-10-21-raw)

## 2. 無音処理の省略（PR #17）

本体9行、回帰テスト57行追加、依存変更なし。停止済み発振器と無入力・無履歴のSVFのみ省略。release完了・新規ノート・リセットを先に反映し、無音attackや第2段に残る残響を維持。releaseテスト43件、Clippy、format成功。両構成とも256操作ごとのFTZ/DAZ保存・復元あり。

| ケース | 前段 ns/sample | 今回 ns/sample | 短縮率 |
|---|---:|---:|---:|
| filter/LowPass2/modulated | 19.371 | 19.926 | -2.87% |
| filter/LowPass2/zero-state | 15.274 | 4.094 | 73.20% |
| filter/LowPass2/decayed-tail | 15.265 | 4.094 | 73.18% |
| oscillator/idle/u7 | 15.930 | 7.403 | 53.53% |
| synth/p32/u7/render | 2761.814 | 2748.139 | 0.50% |
| synth/p32/u7/unchanged | 2764.876 | 2750.903 | 0.51% |
| synth/p32/u7/automation | 2839.874 | 2823.914 | 0.56% |
| synth/p32/u7/idle | 760.712 | 279.840 | 63.21% |
| synth/p32/u7/released | 875.386 | 290.908 | 66.77% |
| synth/p32/u7/sine | 4005.694 | 3986.249 | 0.49% |

## 3. 発振器の定常計算キャッシュ（PR #18）

周波数倍率・位相増分・√ボイス数をOscillatorStateに保持し、各入力が変化したサンプルで再計算する。キャッシュを含むState全体コピーは除去した。近似計算なし。小数cent・レート・基音・ユニゾン数をサンプルごとに変更して直接計算の位相と比較。release44テスト、Clippy、format成功。依存変更なし。

| ケース | 前段 ns/sample | 今回 ns/sample | 短縮率 |
|---|---:|---:|---:|
| oscillator/Sawtooth/u7/d30 | 67.573 | 21.926 | 67.55% |
| oscillator/Sawtooth/u7/d0 | 21.211 | 16.374 | 22.80% |
| oscillator/Sine/u7/d30 | 101.067 | 57.399 | 43.21% |
| oscillator/Sine/u7/d0 | 24.331 | 19.428 | 20.15% |
| synth/p32/u7/render | 2746.223 | 1275.028 | 53.57% |
| synth/p32/u7/unchanged | 2748.344 | 1278.231 | 53.49% |
| synth/p32/u7/automation | 2823.417 | 1354.884 | 52.01% |
| synth/p32/u7/idle | 274.512 | 252.496 | 8.02% |
| synth/p32/u7/released | 290.994 | 282.792 | 2.82% |
| synth/p32/u7/sine | 3979.784 | 2598.590 | 34.71% |

## 4. SVF係数キャッシュ（PR #19）

SvfStateに入力キー・計算済み係数を保持し、2段では係数だけを共用する。積分器は独立。Hz・Q・レートの変更時だけ更新し、サンプルごとの変調を維持。通常数の演算順序と除算を保持し、全6応答の変調テストで直接計算と完全一致。release45テスト、Clippy、format成功。依存変更なし。

| ケース | 前段 ns/sample | 今回 ns/sample | 短縮率 |
|---|---:|---:|---:|
| filter/LowPass2 | 15.835 | 9.338 | 41.03% |
| filter/LowPass2/modulated | 19.926 | 18.768 | 5.81% |
| filter/LowPass2/zero-state | 4.094 | 3.558 | 13.09% |
| filter/LowPass2/decayed-tail | 4.094 | 3.559 | 13.07% |
| svf/one-stage | 9.299 | 7.124 | 23.39% |
| synth/p32/u7/render | 1275.289 | 1039.421 | 18.50% |
| synth/p32/u7/unchanged | 1278.600 | 1042.915 | 18.43% |
| synth/p32/u7/automation | 1355.311 | 1589.317 | -17.27% |
| synth/p32/u7/idle | 252.509 | 341.301 | -35.16% |
| synth/p32/u7/released | 282.762 | 371.579 | -31.41% |
| synth/p32/u7/sine | 2605.889 | 2370.620 | 9.03% |
