# Clipper切り替え先の重複状態を削除

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

`SynthesizerState.requested_processing`は常に`distortion.clipper`と同じ値を保持していた。このメンバー、初期化、設定変更時の代入を削除し、切り替え先を設定構造体から参照する。

比較元は`608f731`、最終候補は`9327137`。変更は`src/synth.rs`の8行追加・13行削除。保持する状態は1項目減るが、レイアウトの余白に収まるため`SynthesizerState`は変更前後とも114,408 B（align=8）だった。

## 性能

23ケース×10ブロック、48 kHz・256フレーム、4秒分生成、各実行10 ms以上のburn-in、ブロック間5秒、無作為順序seed=120470、CPU0固定で比較した。ケースごとの対応t検定とHolm補正では、全23ケースで有意差を検出しなかった。有意な悪化は0件。これは同等性の証明ではなく、今回の測定で差を検出しなかった結果である。

[[logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/performance.png|alt=処理時間と対応95%信頼区間]]

各欄は1ステレオフレーム当たりns、前後は平均±標準偏差。全ケース10ブロック、自由度9。差分の標準偏差・95%信頼区間・両側p値と全生データは[集計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/paired.json)に保存した。

| ケース | 変更前 ns | 変更後 ns | 対応差 ns | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.158 ± 0.304 | 13.215 ± 0.302 | +0.057 | +0.432% | 0.376 | 1 |
| saw-bass | 35.509 ± 0.456 | 35.519 ± 0.476 | +0.011 | +0.030% | 0.059 | 1 |
| triangle-pluck | 55.843 ± 0.310 | 56.201 ± 0.410 | +0.358 | +0.640% | 2.324 | 0.903 |
| square-lead | 33.951 ± 0.339 | 33.923 ± 0.406 | -0.028 | -0.082% | -0.295 | 1 |
| saw-chords | 188.395 ± 0.882 | 189.062 ± 0.987 | +0.667 | +0.354% | 1.625 | 1 |
| slow-pad | 282.505 ± 1.527 | 282.133 ± 1.102 | -0.372 | -0.132% | -0.835 | 1 |
| three-osc-keys | 185.388 ± 0.756 | 185.888 ± 0.955 | +0.499 | +0.269% | 1.371 | 1 |
| phase-mod-bell | 83.119 ± 0.659 | 83.111 ± 0.565 | -0.007 | -0.009% | -0.026 | 1 |
| soft-bass | 43.107 ± 0.178 | 43.181 ± 0.305 | +0.074 | +0.172% | 0.662 | 1 |
| hard-lead | 36.143 ± 0.408 | 35.977 ± 0.384 | -0.166 | -0.459% | -0.969 | 1 |
| idle-pad | 0.967 ± 0.013 | 0.962 ± 0.004 | -0.005 | -0.469% | -0.904 | 1 |
| auto-cutoff | 221.352 ± 1.125 | 220.829 ± 0.680 | -0.523 | -0.236% | -1.920 | 1 |
| auto-resonance | 239.636 ± 1.968 | 239.876 ± 2.872 | +0.240 | +0.100% | 0.192 | 1 |
| auto-drive | 459.398 ± 0.631 | 461.699 ± 2.466 | +2.301 | +0.501% | 3.116 | 0.273 |
| auto-mix | 458.477 ± 1.091 | 459.284 ± 0.674 | +0.807 | +0.176% | 2.746 | 0.475 |
| auto-pan | 250.807 ± 2.146 | 249.998 ± 0.886 | -0.809 | -0.323% | -0.955 | 1 |
| auto-volume | 235.971 ± 3.038 | 236.075 ± 1.183 | +0.104 | +0.044% | 0.099 | 1 |
| auto-width | 242.166 ± 2.140 | 242.135 ± 1.671 | -0.031 | -0.013% | -0.150 | 1 |
| auto-phase-mod | 152.046 ± 1.387 | 151.073 ± 0.618 | -0.973 | -0.640% | -1.857 | 1 |
| extra-auto-detune | 509.362 ± 1.871 | 511.103 ± 5.703 | +1.741 | +0.342% | 0.953 | 1 |
| extra-auto-amp-sustain | 374.279 ± 1.552 | 377.364 ± 2.466 | +3.086 | +0.824% | 3.366 | 0.191 |
| extra-auto-osc-volume | 265.829 ± 4.525 | 264.842 ± 1.320 | -0.987 | -0.371% | -0.690 | 1 |
| extra-auto-osc-tune | 293.711 ± 1.437 | 293.726 ± 1.426 | +0.015 | +0.005% | 0.020 | 1 |

## 音声・状態遷移

- 標準57条件と負荷12条件の全サンプルが、f64/f32ともビット単位で一致した。音声の時間・振幅の補正は行っていない。
- None/Soft/Hardの全3段階組合せ、切替後0〜70サンプルでの再変更、停止の有無、単発／系列の組合せ7,668条件を処理した。2,055,024ステレオフレームの音声と、適用Clipper・切替先・遷移カウンター・started・Dry履歴・使用Voice上端・次Voice・Polyphony・Master・Gain・Mixの12項目がビット単位で一致した。変更前では両Clipper設定の一致も各境界でassertした。
- 最終実装で`cargo test --locked`110件、`cargo clippy --all-targets -- -D warnings`、`cargo fmt --all -- --check`が成功した。

[[logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/stress/absolute-error.png|alt=音声差]]

## 最終整形と測定版

測定後にClippyが指摘した入れ子のifを`clipper_changed && !started`へまとめた。同じコンパイル条件で測定版と最終整形版を再ビルドしたところ、`.text`領域370,880 Bの全バイトが一致した。最終整形後に全テストとClippyを再実行した。

## 判断・再現

高速化は示されなかったが、動作と測定性能を保った重複状態の削除として採用候補とする。

[変更パッチ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/candidate.patch)、[測定fixture](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/standard.rs)、[状態遷移比較runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/compare_requested_state.py)、[状態遷移main](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/requested-state-main.rs)、[遷移結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/transition.json)、[命令列比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/codegen.json)、[命令列再現スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/check-codegen.py)、[再現結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/codegen-reproduced.json)、[描画スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/plot-performance.py)、[標準音声JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/audio/audio.json)、[負荷音声JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D15-requested-state/assets/requested-state/stress/audio.json)を保存した。

```sh
python3 compare_requested_state.py --before /path/to/before --after /path/to/after --output transition-results
```

runnerは一時ソースの読取専用観測メソッドを追加し、状態を含む出力を全バイト比較する。一時プログラムと生データは終了時に削除する。
