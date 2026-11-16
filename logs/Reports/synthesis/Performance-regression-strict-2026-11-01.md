# 性能回帰の測定条件厳格化とPR #56の再評価

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

**最新評価:** [無作為化ブロック・20回の対応比較による再測定](Parameter-conversions-paired-2026-11-02)で、標準21ケース中3件の有意な低速化を検出した。PR #56は悪化を解消する具体策を確立できず、不採用としてcloseした。

**測定方式更新:** 現行方式は各実行最低1周・実時間10ms下限のburn-in、無作為化した10ブロック、ブロック間5秒、対応t検定とHolm補正を使用する。[設計・統計的妥当性・実測結果](Paired-performance-statistics-2026-11-02)を参照。[時間設定の短縮実験](Performance-duration-2026-11-02)も参照。以下は旧方式の記録。

PR #56は**採用保留・要再検証**とし、Draftへ戻した。標準21ケースのうち8ケース、追加5ケースのうち2ケースで中央値が増加した。Mixの短縮約0.68%に対して、Hard／Rate x2／Smooth 2ndの増加が約0.82%と上回った。ほかの改善で相殺して自動合格にはしない。

## 測定方式

測定スイート: `f6fd16e1f307ceb8e33219316ce00b327eb6a3e3`。比較するDSPは変更前`a5a2f1642c886487fc4e83eb41c67fd38def6943`と変更後`ba3278f7bc34ac17a88cb367804606266ea492a2`。JSONの`dirty=true`は新ハーネスの適用によるもの。追加ケースは一時ディレクトリの検証用worktreeにのみ置いた。

- 起動後、選択したケースのDSPを実時間30秒以上動かしてburn-inする。
- 全ケースを1巡する試行を10回実施し、試行間に5秒間待機する。
- 各試行の各ケースは新しい音源で同じ2秒分の演奏をウォームアップし、続く4秒分を計測する。
- 各ケースの全10測定値と、起動からの試行開始・終了時刻を保存する。
- 偶数試行の中央値は中央2値の平均。外れ値を自動除外しない。
- 固定10%の悪化許容とその指定オプションを廃止する。1ケースでも中央値が増えれば終了コード1（要再検証）。ほかのケースの改善や全体平均で相殺しない。

Intel Core i9-14900K、Linux x86_64、Rust 1.99.1、CPU 0固定、48 kHz・256サンプル。`opt-level=3`、`panic=abort`、`codegen-units=16`。標準ケースは変更前を2回、その後に変更後を測定した。追加ケースは変更後→変更前の順に測定した。測定を同時実行していない。

同じ実装の2回の標準測定でも、中央値は−0.609〜＋1.269%変動した。微小な増加を直ちに真の性能低下と断定することはできないが、誤差として切り捨てて採用する根拠にもできないため、再検証対象とする。

## 実際の開始時刻・間隔

| 測定 | 試行数 | 最初の試行開始（起動後s） | 最短の試行間待機s |
| --- | ---: | ---: | ---: |
| `standard-before-control.json` | 10 | 30.909369 | 5.000219 |
| `standard-before.json` | 10 | 30.952680 | 5.000244 |
| `standard-after.json` | 10 | 30.840452 | 5.000116 |
| `extra-before.json` | 10 | 30.256482 | 5.000102 |
| `extra-after.json` | 10 | 30.127451 | 5.000189 |

## 標準21ケース

変更前2回目を、変更後の測定を始める前に比較基準として選んだ。単位はステレオ1サンプルあたりのns。正の変化は処理時間の増加。全測定値・最小・最大・ハッシュ・ピーク・RMSは末尾のJSONに保存した。

| ケース | 変更前 中央値ns | 変更後 中央値ns | 処理時間の変化 | 判定 |
| --- | ---: | ---: | ---: | --- |
| `sine-mono` | 39.8820 | 39.7510 | -0.328% | 同等以下 |
| `saw-bass` | 57.2790 | 56.4165 | -1.506% | 同等以下 |
| `triangle-pluck` | 102.2095 | 101.9400 | -0.264% | 同等以下 |
| `square-lead` | 50.6570 | 50.5190 | -0.272% | 同等以下 |
| `saw-chords` | 288.3250 | 288.1035 | -0.077% | 同等以下 |
| `slow-pad` | 344.1410 | 344.0655 | -0.022% | 同等以下 |
| `three-osc-keys` | 221.7065 | 221.7005 | -0.003% | 同等以下 |
| `phase-mod-bell` | 138.3755 | 137.7855 | -0.426% | 同等以下 |
| `soft-x1-off` | 87.2490 | 87.1240 | -0.143% | 同等以下 |
| `soft-x2-first` | 153.6345 | 154.2500 | +0.401% | 要再検証 |
| `soft-x4-second` | 237.5135 | 239.2820 | +0.745% | 要再検証 |
| `hard-x2-second` | 117.7765 | 118.7410 | +0.819% | 要再検証 |
| `idle-pad` | 123.5590 | 122.6945 | -0.700% | 同等以下 |
| `auto-cutoff` | 302.8790 | 303.0480 | +0.056% | 要再検証 |
| `auto-resonance` | 341.1025 | 338.5840 | -0.738% | 同等以下 |
| `auto-drive` | 1015.7430 | 1018.0630 | +0.228% | 要再検証 |
| `auto-mix` | 1005.9130 | 999.1240 | -0.675% | 同等以下 |
| `auto-pan` | 333.8725 | 333.8790 | +0.002% | 要再検証 |
| `auto-volume` | 318.4570 | 319.1030 | +0.203% | 要再検証 |
| `auto-width` | 328.6840 | 329.4435 | +0.231% | 要再検証 |
| `auto-phase-mod` | 167.9195 | 167.9015 | -0.011% | 同等以下 |

## 追加5ケース

[前回の追加ケース](Parameter-conversions-2026-11-01)と同じ音色・演奏・変化範囲を、新しい測定方式で実行した。全ケースは標準`saw-chords`を基に、対象1パラメーターを4秒周期で往復させる。Detuneは5〜20 cent、Cutoff Amountは0〜2400 cent、Osc2/3 Volは−24〜−6 dB、Osc2 Tuneは−1200〜1200 cent。Osc2/3のVol・Tuneケースは両発振器をSine、Tune=0、Vol=−12/−18 dBとしてから対象1値を動かす。

| ケース | 変更前 中央値ns | 変更後 中央値ns | 処理時間の変化 | 判定 |
| --- | ---: | ---: | ---: | --- |
| `extra-detune` | 405.4810 | 399.9775 | -1.357% | 同等以下 |
| `extra-cutoff-amount` | 413.8780 | 386.1800 | -6.692% | 同等以下 |
| `extra-osc2-volume` | 357.8945 | 358.6025 | +0.198% | 要再検証 |
| `extra-osc3-volume` | 359.5915 | 360.0785 | +0.135% | 要再検証 |
| `extra-osc2-tune` | 362.6740 | 356.1265 | -1.805% | 同等以下 |

## 評価の反映

- 全26ケースの音声ハッシュ・ピーク・RMSは変更前後で一致した。
- Cutoff Amount（約6.69%）とOsc2 Tune（約1.80%）の短縮は確認できた。
- 標準ケースの悪化8件と追加ケースの悪化2件を理由に、PR #56をDraftとして採用保留にした。旧方式の「10%しきい値通過」を採用根拠から外す。
- 測定条件・判定規則の変更は音源の改善PRと分け、main向けの独立PRとする。

スイートの検証では、集計・最小試行数・burn-in／間隔不足・出力不一致・他ケースの改善での相殺禁止についてPython回帰テスト4件が成功。Rust 1.95で新ハーネスをコンパイルし、ケース一覧を確認した。旧測定形式との比較拒否、Python構文・rustfmt・差分検査も成功。

## 測定データ

- [standard-before-control.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/performance-regression-strict-2026-11-01/standard-before-control.json)
- [standard-before.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/performance-regression-strict-2026-11-01/standard-before.json)
- [standard-after.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/performance-regression-strict-2026-11-01/standard-after.json)
- [extra-before.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/performance-regression-strict-2026-11-01/extra-before.json)
- [extra-after.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/performance-regression-strict-2026-11-01/extra-after.json)
