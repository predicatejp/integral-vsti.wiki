# 実装整理に伴うDSPの比較（2026-10-30）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

重複していた定位設定の保持・配送を除き、Polyphonyの更新を変更時に限定した。入力検証も非負の有限値を上下限の比較で表す形へ整理した。60条件の処理時間の変化率の中央値は−2.60%。32音・7ユニゾンでは定常発音が2.37%、Width/Panの連続変更が3.62〜4.02%短縮した。

## 対象と変更

- 基準: `41b82b456a0bf3abec928186cf83e22244f5cdea`。
- 整理後: `4a9f7cef59ee25da170e4a18846f0a0a9564d55e`。
- Width/Panの原値を各OscillatorInputへ複製する処理を除去。Synthesizerが共通のPanningGainsを保持し、VoiceとOscillatorへ参照で渡す。
- Polyphonyが変わった場合だけ、範囲外Voiceの停止と割り当てIDの剰余を計算する。
- 周波数の`is_finite() & >= 0`を`<= f64::MAX & >= 0`へ、Oscillatorのサンプルレート検証も同じ形（下限は厳密に0より大きい）へ整理する。受理範囲は同じ。
- Voiceは992→976 bytes、Synthesizerは32,064→31,552 bytes。1インスタンス当たり512 bytes減少。

## 測定条件

Intel Core i9-14900K、Linux x86_64、rustc 1.99.1。CPU 0へ固定、governorはpowersave、クロック固定なし。`benchmarks/dsp.rs`を`rustc --edition=2024 -D warnings -C opt-level=3 -C panic=abort -C codegen-units=16`でコンパイルした。

`48000 synth/ --scoped-ftz`で測定。256サンプルごとにFTZ/DAZを保存・復元する。Polyphony=1/8/32、Unison=1/7、10モードの60条件。LP2、Cutoff=+4800 cent、Q=1、Detune=30 cent。基本波形はSaw、sineとdetuneはSine。通常は全ノートを発音して1秒進めてから測る。idleは未発音、releasedはNote Off後2秒進める。

- render: パラメーター配送なし。
- unchanged: 同じパラメーターを毎サンプル配送。
- automation: Qを毎サンプル変更。
- detune: 5〜79.925 centを0.075 centずつ毎サンプル変更。
- width: Width=100%固定。
- width-changing: 1000サンプルでWidthを0〜100%へ変更。
- pan-changing: Width=100%、1000サンプルでPanを−100〜＋100%へ変更。

各ケース7バッチ、1バッチ20ms以上。基準→整理後→整理後→基準の順に逐次実行し、各実行の中央値2個の平均を比較した。単位はns/ステレオ1サンプル時刻。

## 結果

| 条件 | 基準 ns | 整理後 ns | 処理時間の変化 |
| --- | ---: | ---: | ---: |
| synth/p1/u7/width-changing | 80.069 | 73.430 | -8.29% |
| synth/p1/u7/pan-changing | 81.213 | 74.013 | -8.87% |
| synth/p8/u1/render | 212.536 | 213.861 | +0.62% |
| synth/p32/u1/render | 838.308 | 843.227 | +0.59% |
| synth/p32/u7/render | 949.630 | 927.116 | -2.37% |
| synth/p32/u7/automation | 1063.288 | 1039.531 | -2.23% |
| synth/p32/u7/idle | 363.196 | 338.682 | -6.75% |
| synth/p32/u7/sine | 1565.986 | 1527.269 | -2.47% |
| synth/p32/u7/detune | 2097.479 | 2065.534 | -1.52% |
| synth/p32/u7/width-changing | 1012.947 | 972.189 | -4.02% |
| synth/p32/u7/pan-changing | 1019.096 | 982.219 | -3.62% |

60条件の代表値の変化は−8.87〜＋0.62%。1ユニゾンの定常発音はほぼ同等で、7ユニゾンや設定変更を伴う条件では短縮した。CPUのクロック・配置・コンパイラーに依存する測定値として扱う。

単にWidth/Panのメンバと検証を取り除いた段階では、コンパイラーが残りの入力検証に分岐を増やし、一部で約4%遅くなった。有限値の上下限を明示した最終版を再測定した結果が上表である。

## 音声の同一性

44.1/48/96 kHz × 4波形 × 7フィルタタイプ × Polyphony 1/8/32 × 定常/急変の504条件を比較した。各条件2048サンプル、左右合計2,064,384個のf64値がビット単位で一致した。Unison=7、Detune=25 centを基本とし、急変条件ではWidth/Pan/Cutoff/Q/Amountを毎サンプル変更し、UnisonとDetune=0/25、フィルタタイプも切り替えた。Note Off・再発音・停止を含み、位相はKeepで初期値0とした。

入力境界、ノートの循環割り当て、パラメーター配送、全tickの往復換算を含むRustテスト63件も成功した。

[全測定の生データ](Implementation-rationalization-2026-10-30-raw)
