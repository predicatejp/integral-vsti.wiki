# パラメーター更新時の換算再利用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

**最新評価:** [無作為化ブロック・20回の対応比較による再測定](Parameter-conversions-paired-2026-11-02)で、標準21ケース中3件の有意な低速化を検出した。PR #56は悪化を解消する具体策を確立できず、不採用としてcloseした。

**評価更新:** [新条件での再測定](Performance-regression-strict-2026-11-01)では悪化したケースがあり、PR #56はDraft・採用保留となった。以下は旧測定方式の記録。

比較元: `a5a2f1642c886487fc4e83eb41c67fd38def6943`。改善実装: `ba3278f7bc34ac17a88cb367804606266ea492a2`。標準測定の改善側JSONはコミット前の同じDSP実装で採取したため、`dirty=true`となっている。

## 変更

- 音量・カットオフのAHDSR換算済み値をSynthesizerStateに保持する。Waveform・Detune・PhaseやCutoff Amountだけを変えたときに、AHDSRの時間換算を繰り返さない。
- 各発振器のTune倍率とVol倍率を独立に更新する。VolやWaveformだけの変更ではTuneの指数計算を省き、Tuneだけの変更ではVolの指数計算を省く。
- Cutoffの倍率を親で換算してVoiceへ渡す。QやFilterタイプだけの変更では倍率を再計算しない。
- MixやClipperだけの変更では、保存済みの線形Gainを再利用する。内部時刻のGain補間境界の更新条件は維持する。

全32枠への設定配送を維持し、未発音枠にも最新値を反映する。追加した固定長の換算値は1インスタンスあたり136バイト。変更量は3ファイル、79行追加・28行削除。

## 測定条件

Intel Core i9-14900K、Linux x86_64、Rust 1.99.1、CPU 0固定。48 kHz・256サンプル。各反復は2秒分のウォームアップ後に4秒分を測定し、5反復の中央値を使用。コンパイルは`opt-level=3`、`panic=abort`、`codegen-units=16`。

[標準21ケース](Standard-performance-suite-2026-11-01)を変更前→変更後、続いて変更後→変更前の順で測定した。追加5ケースも同じ順序で比較した。時間はステレオ1サンプルあたりのns。設定更新・ノート処理・DSP・出力バッファ書き込みを含み、曲線生成・初期化・出力検査を計測区間の外で行う。

## 標準21ケース：順序を逆にした再測定

| ケース | 変更前 ns | 変更後 ns | 処理時間の変化 |
| --- | ---: | ---: | ---: |
| `sine-mono` | 39.600 | 39.675 | +0.19% |
| `saw-bass` | 56.766 | 56.231 | -0.94% |
| `triangle-pluck` | 101.704 | 101.708 | +0.00% |
| `square-lead` | 50.521 | 50.593 | +0.14% |
| `saw-chords` | 287.606 | 287.587 | -0.01% |
| `slow-pad` | 342.541 | 343.221 | +0.20% |
| `three-osc-keys` | 221.262 | 222.401 | +0.51% |
| `phase-mod-bell` | 134.909 | 136.926 | +1.50% |
| `soft-x1-off` | 86.374 | 87.015 | +0.74% |
| `soft-x2-first` | 152.802 | 152.984 | +0.12% |
| `soft-x4-second` | 235.398 | 234.290 | -0.47% |
| `hard-x2-second` | 117.801 | 119.031 | +1.04% |
| `idle-pad` | 120.243 | 119.481 | -0.63% |
| `auto-cutoff` | 301.588 | 304.276 | +0.89% |
| `auto-resonance` | 339.428 | 345.899 | +1.91% |
| `auto-drive` | 1009.195 | 1001.540 | -0.76% |
| `auto-mix` | 1002.777 | 984.436 | -1.83% |
| `auto-pan` | 332.698 | 334.128 | +0.43% |
| `auto-volume` | 319.256 | 318.258 | -0.31% |
| `auto-width` | 327.947 | 329.765 | +0.55% |
| `auto-phase-mod` | 164.955 | 164.240 | -0.43% |

Mixの連続変更は初回1.5%、再測定1.8%の短縮。Resonanceは初回1.4%短縮、再測定1.9%増加と方向が安定せず、ほぼ同等と評価する。ほかの標準ケースも概ね同等で、両測定とも10%の性能低下しきい値を通過した。

## 追加ケース

標準ケース定義を固定したまま、一時ディレクトリの比較プログラムで個別の変更を測定した。すべて標準`saw-chords`を基に、対象1パラメーターを4秒周期で往復させる。

- `extra-detune`: Detuneを5〜20 cent。
- `extra-cutoff-amount`: Cutoff Amountを0〜2400 cent。
- `extra-osc2-volume`: Osc2 Volを−24〜−6 dB。
- `extra-osc3-volume`: Osc3 Volを−24〜−6 dB。
- `extra-osc2-tune`: Osc2 Tuneを−1200〜1200 cent。

Osc2/3のVol・Tuneのケースは、Osc2/3をSine・Tune=0、Vol=−12/−18 dBとしてから対象の1値を動かす。標準コード設定はSaw、Polyphony 8、Unison 3、Detune 9 cent、Width 60%、LP2、Cutoff +3600 cent、Q=0.8。音量AHDSRは15/0/200/0.6/400、カットオフAHDSRは10/0/100/0.7/100（時間はms）。演奏は4音コードの2秒交代でreleaseを重ねる。

| ケース | 初回 変更前→変更後 ns | 再測定 変更前→変更後 ns | 再測定の短縮 |
| --- | ---: | ---: | ---: |
| `extra-detune` | 402.800 → 397.118 | 401.330 → 402.070 | -0.18% |
| `extra-cutoff-amount` | 415.444 → 386.147 | 415.200 → 385.928 | 7.05% |
| `extra-osc2-volume` | 357.588 → 359.605 | 358.006 → 356.940 | 0.30% |
| `extra-osc3-volume` | 358.986 → 359.716 | 358.740 → 359.585 | -0.24% |
| `extra-osc2-tune` | 362.251 → 355.977 | 361.478 → 354.982 | 1.80% |

Cutoff Amountは約7.0%、Osc2 Tuneは約1.8%の短縮が再現した。DetuneとOsc2/3 Volはほぼ同等。全26ケースで変更前後の出力ハッシュ・ピーク・RMSが一致した。

## 検証

- `cargo test --locked --lib`: 88件成功。
- パラメーター反映の既存回帰テストを拡充。初期状態からの更新と、別音色から戻す更新を、独立Voiceの出力と比較する。設定後にPolyphonyを増やし、未発音枠への反映も確認する。
- 拡充した回帰テストはRust 1.95の最適化ビルドでも成功。
- Clippy（全target、警告をエラー扱い）、rustfmt、差分検査が成功。

## 測定データ

- [after-0.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/parameter-conversions-2026-11-01/after-0.csv)
- [after-1.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/parameter-conversions-2026-11-01/after-1.csv)
- [before-0.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/parameter-conversions-2026-11-01/before-0.csv)
- [before-1.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/parameter-conversions-2026-11-01/before-1.csv)
- [standard-after-repeat.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/parameter-conversions-2026-11-01/standard-after-repeat.csv)
- [standard-after.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/parameter-conversions-2026-11-01/standard-after.json)
- [standard-before-repeat.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/parameter-conversions-2026-11-01/standard-before-repeat.csv)
- [standard-before.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/parameter-conversions-2026-11-01/standard-before.json)
