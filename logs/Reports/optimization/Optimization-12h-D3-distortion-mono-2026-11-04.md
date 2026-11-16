# Distortion: 左右が同じときのADAA2計算共有

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

基準 `27ecc45` と候補 `d8f4ac9` を比較した。現在の入力と過去2点のGain適用済み入力が左右で完全に等しい場合、ADAA2を左だけ計算して結果と履歴を右へコピーする。独立した左右信号へ変化したサンプルから通常の2チャンネル処理に戻る。追加Stateを持たず、production 13行と履歴切替の回帰テスト31行を追加した。

## 改善する課題と条件

Width=0、Pan=中央のモノラル信号でも、従来は同じ原始関数の参照・ソート・差商を左右で計算していた。右チャンネルの過去履歴が異なる間まで共有すると波形を変えるため、現在値だけでなく過去2点の一致も必須とした。Gain変更は両側で共有する現在のGainと、当時のGainを反映した過去入力で評価する。

## 性能

[[logs/assets/optimization-12h-2026-11-04/D3-distortion-mono/assets/distortion-mono/timing.png|alt=時間差と対応のある95%信頼区間]]

CPUはIntel Core i9-14900KのCPU 0に固定し、独立プロセスの測定をlockで直列化した。ブロック内で変更前後と各ケースの順序を無作為化し、各測定前に最短10msのburn-in、ブロック間に5秒のcooldownを置いた。対応のある両側t検定と比較群内Holm補正（α=0.05）を使用した。図の信頼区間は個々の対応差の95%区間であり、多重比較補正済み区間ではない。差を検出しない結果は同等性の証明を意味しない。全測定値、ハッシュ、順序、統計量はJSONに保存した。

### Distortion単体（10ブロック）

| 条件 | 変更前 ns/sample | 変更後 ns/sample | 時間差 | Holm p | 判定 |
|---|---:|---:|---:|---:|---|
| soft-mono | 14.217 | 9.705 | -31.733% | 1.173e-14 | 短縮 |
| soft-stereo | 14.534 | 14.547 | +0.091% | 1 | 差を検出せず |
| hard-mono | 7.532 | 7.122 | -5.446% | 4.401e-06 | 短縮 |
| hard-stereo | 7.532 | 7.537 | +0.074% | 1 | 差を検出せず |
| soft-fast-drive | 9.070 | 9.272 | +2.226% | 0.02087 | 増加 |
| hard-fast-drive | 9.371 | 9.468 | +1.040% | 0.07562 | 差を検出せず |

Softのモノラルでは約32%短縮した。高GainのSoftステレオ単体では約0.2ns/sample、2.23%増加した。モノラル条件確認のコストを明示するため、この回帰も保存する。

### 実シンセサイザー（20ブロック）

Saw、Unison=3、Detune=9cent、Width=60%、LP2、Q=0.8、Mix=100%を用い、Polyphony数の全枠で発音した。通常GainはSoft=9dB/Hard=6dB、高Gainは36dB。4・8・32実発音を比較し、Soft Gain=12dBのWidth 0〜100%およびPan −70〜70%の毎サンプル更新も含めた。

| 条件 | 変更前 ns/sample | 変更後 ns/sample | 時間差 | Holm p | 判定 |
|---|---:|---:|---:|---:|---|
| soft-stereo-normal | 372.334 | 370.918 | -0.380% | 0.1168 | 差を検出せず |
| soft-stereo-drive | 370.231 | 369.774 | -0.124% | 1 | 差を検出せず |
| soft-drive-8voices | 754.168 | 753.845 | -0.043% | 1 | 差を検出せず |
| soft-drive-32voices | 2805.780 | 2814.327 | +0.305% | 0.3543 | 差を検出せず |
| hard-stereo-normal | 298.911 | 298.767 | -0.048% | 1 | 差を検出せず |
| hard-stereo-drive | 325.865 | 326.420 | +0.170% | 1 | 差を検出せず |
| hard-drive-8voices | 677.706 | 678.548 | +0.124% | 1 | 差を検出せず |
| hard-drive-32voices | 2519.697 | 2523.567 | +0.154% | 1 | 差を検出せず |
| soft-width | 411.462 | 408.753 | -0.658% | 7.091e-05 | 短縮 |
| soft-pan | 419.381 | 417.468 | -0.456% | 0.797 | 差を検出せず |

この比較ではステレオの有意な悪化を検出しなかった。Widthの連続変更中は中央に近い区間や処理停止部分の一致を利用でき、0.66%短縮した。

## 波形の一致

標準19条件×3サンプルレート（44.1/48/96kHz）×6秒と、過大Gain・最大32発音・位相変調・ノイズ・急速なPan/Width/Gain/Clipper変更を含むstress 4条件×3レート×6秒で、最大絶対差はすべて0。テストでも左右別入力から同一入力へ移る3サンプルの履歴回復、Gain変更、Clipper変更を比較した。

## 比較した構成と判断

最初の構成はチャンネル処理をprivateメソッドへ抽出したが、逆アセンブルで非inline呼び出しが残ることを確認し、Softステレオ単体に5〜9%の増加が出た。inlineを強制した構成も高Gain側のコストが残った。最終候補は既存の`from_fn`内で左の結果を保持するだけとし、Stateも新しいメソッドも増やさない。

最終候補を統合候補として残す。無音Voiceを休止させる別の改善と効果が重複するため、組み合わせ全体の採否は統合比較で決める。

## 再現資料

- [最終ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D3-distortion-mono/assets/distortion-mono/mono.patch)
- [単体6ケースハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D3-distortion-mono/assets/distortion-mono/six-cases.rs)
- [実シンセ用ハーネス差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D3-distortion-mono/assets/distortion-mono/stereo-harness.patch)
- [最終単体測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D3-distortion-mono/assets/distortion-mono/mono-closure-component-paired.json)
- [実シンセ測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D3-distortion-mono/assets/distortion-mono/mono-stereo-paired.json)
- [inline構成測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D3-distortion-mono/assets/distortion-mono/mono-inline-component-paired.json)
- [標準音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D3-distortion-mono/assets/distortion-mono/mono-final-audio.json)、[stress音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D3-distortion-mono/assets/distortion-mono/mono-final-stress-audio.json)
