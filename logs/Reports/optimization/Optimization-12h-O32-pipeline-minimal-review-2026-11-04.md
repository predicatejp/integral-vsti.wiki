# O32: PM系列処理の重複した入力更新を除く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

PM系列の各区間では、先頭の通常生成が発振器の定常入力を反映している。続く系列処理ではactiveがtrueからfalseへ移ることだけを扱う。このため、系列内の各発振器で繰り返していたphase_modulatedの代入とactive=trueの代入を除いた。release終了後にactive=falseへ移す処理は残す。

Filter=Noneは先行する分岐で処理を完了して次の区間へ進むため、後続のフィルタループにあったNoneの再確認も除いた。検証済み入口と発音中の確認元を指すコメントを、現在のprepare_sample／generate_prepared_sampleへ合わせた。2ファイルで+4／−8行の変更である。

## 境界と状態の確認

統合版0faf609を基点とし、100,000区間・3,019,881 samplesの独立試験を再実行した。系列版に対する参照は、各サンプルで3基の準備状態を失効させて必ず再準備するscalar処理である。Note／stop、ゼロ長・可変長、Waveform／Unison／Tune／Detune／Mod／Phase、両Envelope、Filter、レートを切り替え、active→inactive 6,693回、逆6,694回を含む。

波形はf64のto_bitsまで一致し、f64／f32の最大絶対差は0だった。変更前に22,274区間で発生していたinactiveのphase_modulated入力boolの相違も0になった。新しい準備mask以外の全Stateフィールドが一致した。

## 生成命令

同じハーネスによる.textは370,960→370,896 bytesへ変わった。pipeline関数の静的命令数は2,333→2,349であり、単純な行数や命令数の差から速度を判断せず、23ケースの対応比較を行う。

[差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O32-pipeline-minimal-review/pipeline-cleanup.patch) / [独立境界試験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O32-pipeline-minimal-review/pipeline-cleanup-review.json) / [命令集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O32-pipeline-minimal-review/pipeline-cleanup-assembly.json)


## 性能と最終候補

比較元0faf609、Intel Core i9-14900K、CPU0固定、Rust 1.99.1、48 kHz・256 frames・4秒分生成。23ケース×10ブロックで変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。事前seed703607。対応のある両側t検定と23ケースのHolm補正。±は標準偏差。全測定を保持し、外れた値も除外しない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.156 ± 0.440 | 13.140 ± 0.362 | -0.015 ± 0.168 | -0.12% | -0.291 (9) | 1 |
| saw-bass | 35.235 ± 0.230 | 35.177 ± 0.045 | -0.058 ± 0.227 | -0.16% | -0.808 (9) | 1 |
| triangle-pluck | 55.934 ± 0.357 | 55.789 ± 0.121 | -0.145 ± 0.401 | -0.26% | -1.144 (9) | 1 |
| square-lead | 33.751 ± 0.165 | 33.685 ± 0.122 | -0.067 ± 0.225 | -0.20% | -0.940 (9) | 1 |
| saw-chords | 187.751 ± 0.276 | 187.984 ± 0.453 | 0.233 ± 0.660 | +0.12% | 1.118 (9) | 1 |
| slow-pad | 282.411 ± 2.829 | 281.071 ± 0.233 | -1.339 ± 2.705 | -0.47% | -1.566 (9) | 1 |
| three-osc-keys | 184.839 ± 0.363 | 184.894 ± 0.542 | 0.055 ± 0.478 | +0.03% | 0.365 (9) | 1 |
| phase-mod-bell | 83.703 ± 0.710 | 82.938 ± 0.427 | -0.765 ± 0.837 | -0.91% | -2.887 (9) | 0.3951 |
| soft-bass | 42.981 ± 0.161 | 43.884 ± 2.912 | 0.903 ± 2.948 | +2.10% | 0.969 (9) | 1 |
| hard-lead | 35.903 ± 0.168 | 35.913 ± 0.062 | 0.010 ± 0.116 | +0.03% | 0.261 (9) | 1 |
| idle-pad | 0.971 ± 0.017 | 0.964 ± 0.006 | -0.007 ± 0.012 | -0.76% | -2.018 (9) | 1 |
| auto-cutoff | 220.957 ± 0.691 | 220.480 ± 0.675 | -0.477 ± 1.085 | -0.22% | -1.391 (9) | 1 |
| auto-resonance | 238.571 ± 0.452 | 239.150 ± 2.864 | 0.579 ± 2.564 | +0.24% | 0.715 (9) | 1 |
| auto-drive | 460.553 ± 2.238 | 460.006 ± 2.488 | -0.547 ± 0.710 | -0.12% | -2.436 (9) | 0.7517 |
| auto-mix | 459.933 ± 3.361 | 458.758 ± 2.047 | -1.175 ± 4.565 | -0.26% | -0.814 (9) | 1 |
| auto-pan | 250.107 ± 1.103 | 249.246 ± 0.931 | -0.861 ± 1.395 | -0.34% | -1.951 (9) | 1 |
| auto-volume | 235.284 ± 0.483 | 234.952 ± 0.465 | -0.332 ± 0.728 | -0.14% | -1.443 (9) | 1 |
| auto-width | 242.580 ± 2.185 | 242.059 ± 2.349 | -0.521 ± 3.507 | -0.21% | -0.470 (9) | 1 |
| auto-phase-mod | 152.029 ± 0.451 | 151.373 ± 0.504 | -0.657 ± 0.780 | -0.43% | -2.663 (9) | 0.5441 |
| extra-auto-detune | 509.677 ± 2.642 | 508.725 ± 2.100 | -0.952 ± 2.158 | -0.19% | -1.396 (9) | 1 |
| extra-auto-amp-sustain | 375.033 ± 0.920 | 374.818 ± 0.723 | -0.215 ± 1.338 | -0.06% | -0.509 (9) | 1 |
| extra-auto-osc-volume | 266.196 ± 3.091 | 264.360 ± 0.775 | -1.837 ± 3.034 | -0.69% | -1.915 (9) | 1 |
| extra-auto-osc-tune | 293.439 ± 1.119 | 292.252 ± 0.882 | -1.188 ± 0.846 | -0.40% | -4.437 (9) | 0.03748 |

[[logs/assets/optimization-12h-2026-11-04/O32-pipeline-minimal-review/pipeline-cleanup.png|alt=系列処理の最小整理]]

22ケースでは差を検出せず、Oscillator Tune自動化だけが0.41%有意に短縮した。有意な悪化は検出しなかった。主な効果は重複処理の削除とinactiveの入力State差の解消であり、広い速度改善を示す結果ではない。

最終候補は `7aaaf35c614ae48751df664e2d7e1ab88ff1112e`。110テストとClippyが成功し、69標準/control音声条件も両精度の全サンプルの数値が一致した。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O32-pipeline-minimal-review/pipeline-cleanup.json) / [69音声条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O32-pipeline-minimal-review/pipeline-cleanup-standard/audio.json)


## 残る小さい検討点

OUTPUT=falseのADAA helperは、位相・ADAA履歴だけを更新した後にも、戻り値OscillatorSampleの64 bytesを書き込む。命令列では3個の16-byte zero-store、1個の8-byte zero-store、countの8-byte storeが残っていた。呼出し元が戻り値を使わなくても、非inlineの関数境界で戻り値バッファを書き込む構成である。

生成入口で出力なしを空の配列型として表す案が候補になる。ここでは命令列上の不要な書込みとして記録する。

[該当するADAA命令列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O32-pipeline-minimal-review/adaa-muted-return.asm)
