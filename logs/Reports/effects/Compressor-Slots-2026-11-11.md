# Compressorのエフェクタスロット追加

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[コンプレッサー調査](Effects-Compressor-2026-11-05) / [インパルス・矩形パルス応答](Compressor-Impulse-2026-11-10)

[PR #89](https://github.com/predicatejp/integral-vsti/pull/89)。実装: `350c6ec06e597449dcde873cda33a8216e477507`。比較元main: `d175469e62e27a40a7d86aa179d7c98aefff87dd`。

## 実装と確認する課題

全Voiceの合成後にある3スロットへCompressorを追加する。スロットの順序は`Effector 1 → 2 → 3 → EQ → Limiter → Master Volume`。
各スロットは独立した減衰履歴を持ち、左右最大ピークから求めた同じゲインを両チャンネルに掛ける。
確認する課題は、時間応答・静特性・スロット間の独立性、オートメーションと保存復元、既存演奏の負荷、およびCompressorを使う場合の増分である。

![3スロットでCompressorを選択した描画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-slots-2026-11-11/panel.png)

| パラメーター | 範囲 | 初期値 | GUI |
|---|---|---|---|
| Threshold | −60〜0 dBFS | −18 | 0.1 dB |
| Ratio | 1〜20 | 4 | 0.1 |
| Attack | 0〜10,000 ms | 10 | 0専用端点＋1 msから100 tickで10倍 |
| Release | 0〜10,000 ms | 100 | Attackと同じ |
| Knee | 0〜24 dB | 6 | 0.1 dB |
| Makeup | 0〜24 dB | 0 | 0.1 dB、6 dBごとに吸着 |
| Mix | 0〜100% | 100 | 1% |

スロット種類の初期値はOff。Compressorの追加遅延は0サンプルで、全体の申告遅延は`3 + ceil(Fs × 0.005)`サンプル。
種類変更・処理停止・サンプルレート再設定で履歴を初期化する。7設定の変更は履歴を保ったまま反映し、係数は対応する設定の変更時に更新する。処理中の動的確保はない。

## 計算式

`p = max(abs(L), abs(R))`、`u = 20 log10(p) − Threshold`、`K = Knee`、`r = Ratio`とする。

```text
目標減衰dB = 0                          u ≤ −K/2
             (1−1/r) × (u+K/2)²/(2K)   −K/2 < u < K/2、K > 0
             (1−1/r) × u               u ≥ K/2

a = exp(−1000/(time_ms × Fs))           time_ms > 0
    0                                  time_ms = 0
reduction[n] = target[n] + a × (reduction[n−1] − target[n])
wet_gain = 10^((Makeup − reduction[n])/20)
y = x × ((1−Mix/100) + Mix/100 × wet_gain)
```

目標減衰が前回値より大きければAttack、小さければReleaseの係数を使う。時定数1回分で目標差の63.2%へ進む。Knee下端以下では対数を計算せず、無音でもRelease履歴を更新する。

## 機能検証

- Rustのdebug/releaseで各152テスト成功。静特性、soft knee、左右連動、無音時のRelease、44.1/48/96 kHzでの時間応答、3スロットの独立性・交換、単発処理と系列処理の一致を確認。
- 公式VST3 SDKのABIで100インスタンスの生成・破棄、float32/64、可変長ブロック、ゼロサンプル更新、保存復元を確認。
- 新しいCompressor試験では1〜3段を静特性の独立した式と比較。127/128/129番のKnee/Makeup/Mixランプと130番のProgramを通し、実出力の絶対誤差は1e−6未満。128を超える設定を扱うため、オートメーション対象のビット集合を固定長3×u64へ拡張。
- GUI実操作で114ノブ、種類選択、全設定の隣接交換、オーバーレイ、閉じる・再表示を検証。画面は1430×740、種類選択欄をCompressorが1行で収まる幅に拡大。
- Linux x86_64のSteinberg Validator: 47件成功。fmt、Clippy成功。
- 保存形式v32、130設定＋Programの計131パラメーター。追加依存関係0。

## 性能測定

CPUはIntel Core i9-14900K、Linux x86_64、論理CPU 0へ固定。Rust 1.99.1、`opt-level=3 / panic=abort / codegen-units=16`。
48 kHz・256 frames・4秒分の音声を測定。各実行前に音源準備と演奏1周以上、実時間10 ms以上のburn-inを行った。
23ケース×変更前後をブロック内で無作為化し、10ブロック・ブロック間5秒・seed=20261111で実施。順序・全測定値・時刻・ハッシュは[測定JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-slots-2026-11-11/paired.json)に保存した。

19ケースは従来の回帰ケース。追加4条件はベース、和音、Threshold連続変更、3段の和音で、main側のスロットはOffとした。Threshold条件のmainには当該オートメーションがないため、比較は**コンプレッサ本体と設定配送を合わせた全体費用**である。
同じ計測ハーネスを使うため、main側には未使用のCompressorモジュールを配置し、新パラメーターを処理対象から除外した。mainの既存DSP呼出しは同じ。[ハーネス差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-slots-2026-11-11/harness.patch)を最終版の`benchmarks/standard.rs`へ適用して再現できる。

![従来ケースの時間差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-slots-2026-11-11/regression.png)

固定設定11ケースではHolm補正後の有意差を検出しなかった。既存オートメーション8ケースでは1.9〜7.8%の増加があり、絶対量は約5〜15 ns/sample、48 kHzの1論理CPUに対して約0.026〜0.072ポイントである。全19ケースで出力fingerprint・peak・RMSが一致した。
設定配列は109から130要素へ増え、オートメーション中の設定比較・コピーの対象も増える。この測定はSynthesizerを直接呼び、VST3のキュー走査やGUI描画は計時しない。

![Compressorを使用した場合の負荷](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-slots-2026-11-11/cost.png)

ベースでは約9.0 ns/sample、和音では約11.4 ns/sample、3段の和音では約29.7 ns/sampleの増加。Thresholdを毎sample変える条件の全体時間は約409.5 ns/sample。48 kHzの1論理CPU相当では、それぞれの全体負荷は約0.238%、0.983%、1.070%、1.966%となる。これらの数値はDSPの計時で、DAW全体のCPU表示とは異なる。

### 全統計量

単位はns/ステレオ1sample。各行N=10、対応t検定の自由度9。±は標本標準偏差、CIは対応差の95%信頼区間（各ケース単独）。両側t検定、23ケースでHolm補正、有意水準5%。

| ケース | main 平均±SD | 最終版 平均±SD | 差 平均±SD | 差の95% CI | t | p | Holm p |
|---|---:|---:|---:|---|---:|---:|---:|
| sine-mono | 18.340±0.252 | 18.002±0.318 | -0.338±0.469 | [-0.673, -0.002] | -2.278 | 0.04869 | 0.5356 |
| saw-bass | 40.471±0.214 | 40.389±0.174 | -0.082±0.359 | [-0.338, 0.175] | -0.721 | 0.489 | 1 |
| triangle-pluck | 61.442±0.892 | 61.127±0.206 | -0.316±0.915 | [-0.970, 0.339] | -1.091 | 0.3037 | 1 |
| square-lead | 39.996±0.242 | 39.957±0.215 | -0.038±0.207 | [-0.186, 0.110] | -0.584 | 0.5733 | 1 |
| saw-chords | 193.224±0.253 | 193.270±0.230 | 0.046±0.265 | [-0.143, 0.236] | 0.551 | 0.5951 | 1 |
| slow-pad | 286.185±3.151 | 285.060±0.338 | -1.125±2.908 | [-3.205, 0.956] | -1.223 | 0.2525 | 1 |
| three-osc-keys | 191.127±0.342 | 191.033±0.173 | -0.094±0.298 | [-0.306, 0.119] | -0.994 | 0.3464 | 1 |
| phase-mod-bell | 85.778±0.457 | 85.564±0.139 | -0.214±0.426 | [-0.518, 0.090] | -1.591 | 0.1461 | 1 |
| soft-bass | 48.419±0.358 | 48.566±0.192 | 0.147±0.406 | [-0.143, 0.438] | 1.147 | 0.2808 | 1 |
| hard-lead | 42.317±0.165 | 42.444±0.269 | 0.127±0.220 | [-0.031, 0.285] | 1.822 | 0.1017 | 1 |
| idle-pad | 6.131±0.148 | 6.167±0.137 | 0.036±0.141 | [-0.065, 0.137] | 0.810 | 0.4388 | 1 |
| compressor-bass | 40.522±0.300 | 49.533±0.260 | 9.010±0.310 | [8.788, 9.232] | 91.860 | 1.089e-14 | 2.286e-13 |
| compressor-chords | 193.447±0.850 | 204.839±0.456 | 11.392±0.856 | [10.780, 12.004] | 42.107 | 1.199e-11 | 2.397e-10 |
| auto-compressor-threshold | 193.210±0.164 | 409.477±2.774 | 216.268±2.758 | [214.295, 218.241] | 247.998 | 1.434e-18 | 3.298e-17 |
| compressor-three-chords | 193.307±0.365 | 222.960±0.262 | 29.653±0.528 | [29.276, 30.030] | 177.710 | 2.877e-17 | 6.33e-16 |
| auto-cutoff | 255.160±1.096 | 260.528±0.202 | 5.368±1.112 | [4.572, 6.164] | 15.262 | 9.707e-08 | 1.747e-06 |
| auto-resonance | 274.925±3.399 | 281.932±1.209 | 7.007±3.793 | [4.294, 9.720] | 5.843 | 0.000246 | 0.002952 |
| auto-drive | 335.624±1.474 | 349.888±1.441 | 14.264±2.416 | [12.536, 15.992] | 18.673 | 1.662e-08 | 3.158e-07 |
| auto-mix | 336.702±1.616 | 350.792±2.209 | 14.090±2.951 | [11.979, 16.201] | 15.098 | 1.066e-07 | 1.812e-06 |
| auto-pan | 287.345±1.809 | 292.947±1.308 | 5.602±1.551 | [4.492, 6.712] | 11.419 | 1.174e-06 | 1.643e-05 |
| auto-volume | 270.539±0.594 | 278.945±2.107 | 8.406±2.238 | [6.805, 10.007] | 11.877 | 8.403e-07 | 1.26e-05 |
| auto-width | 283.058±2.092 | 289.238±0.656 | 6.180±2.546 | [4.359, 8.002] | 7.675 | 3.078e-05 | 0.0004002 |
| auto-phase-mod | 191.737±0.296 | 206.672±3.697 | 14.935±3.602 | [12.358, 17.512] | 13.111 | 3.609e-07 | 5.774e-06 |

無差を検出できないことは同等性の証明ではない。5秒の休止もブロック間の独立性を保証しない。差のShapiro–Wilk検定p<0.05となったケースはtriangle-pluck, slow-pad, auto-compressor-threshold, auto-cutoff, auto-resonance, auto-pan, auto-volume, auto-width, auto-phase-modで、N=10での検定結果は効果量・信頼区間と併せて読む。全ケースの差の列・Shapiro p・lag-1相関もJSONへ保存した。

## 試聴用Windowsビルド

Windows x86_64 MSVC向けにビルドし、ZIPのCRC、169ファイルの構成、PE x64、埋め込みバージョンとbuild-info.jsonの一致を確認した。

- ファイル名: `SampleVsti-windows-x86_64-pr89-350c6ec06e597449dcde873cda33a8216e477507.zip`
- バージョン: `dev-350c6ec06e597449dcde873cda33a8216e477507`
- サイズ: 27,028,516 bytes
- SHA-256: `9cc6bf2669973d18d30a263a7ab1b408fcaebe9879637333e063d04ba73ac1ff`
- プラグイン本体: `SampleVsti.vst3/Contents/x86_64-win/SampleVsti.vst3`
