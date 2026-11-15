# コンプレッサー: 実装方式と性能

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / コンプレッサー

## 比較する問い

静特性、attack/release、低音歪み、ステレオ連動と負荷を測り、音響目的と計算資源の交換条件を整理する。

## 方式候補

ピーク/二乗平均/窓RMS検波、線形/dB領域の時間応答。

## 調査記録

- [Compressorのスロット追加・性能](Compressor-Slots-2026-11-11)
- [Compressorのインパルス・矩形パルス応答](Compressor-Impulse-2026-11-10)
- [方式と数式](Effects-Compressor-Methods-2026-11-05)
- [音響実験](Effects-Compressor-Experiments-2026-11-05)
- [CPU・メモリ・遅延の比較](Effects-Compressor-Comparison-2026-11-05)
- [一次資料](Effects-Compressor-References-2026-11-05)

共通条件は[測定規約](Effects-Protocol-2026-11-05)に従う。

## 目的から比較資料を選ぶ

検出器、時間応答、左右連動を個別に選ぶ。同じThresholdやAttack/Releaseを指定しても、検出する量・平滑化する量が違えば同じ圧縮にはならない。1 kHzで6 dB減衰へ校正した比較も、その基準音に対する一致である。低音、過渡音、左右相関は別に判断する。[方式と時間の定義](Effects-Compressor-Methods-2026-11-05)・[校正した比較](Effects-Compressor-Calibrated-2026-11-05)

| 目的 | 比較する候補 | 音響・操作上の違い | 処理・状態・遅延の交換条件 | 根拠 |
| --- | --- | --- | --- | --- |
| 発音の強弱と回復の形を選ぶ | C1: 減衰dBを平滑化、C2: 検出振幅を平滑化、C5: 線形gainを平滑化 | 同じ時定数でもthreshold通過時刻・gainの曲線が異なる。C1は減衰dB、C5は線形gainの応答を直接扱う | 試験した3入力ではC5のCPUがC1より小さい。音声先読みは全方式0だが、異なる時間応答を選ぶ比較である | [方式](Effects-Compressor-Methods-2026-11-05)・[CPU](Effects-Compressor-Comparison-2026-11-05)・[確認](Effects-Dynamics-Confirmation-2026-11-05) |
| 低音の周期内gain変動を抑える | Peak検出、IIR RMS、窓RMS | 校正後の80 HzではRMS系の変動とTHDが小さかった。窓RMSの効果は周波数と窓長の関係で変わり、IIRに対する優位は一律ではない | RMSは検出の応答遅れを加える。窓RMSは有限履歴を保持し、IIRより状態量が増える。検出遅れを音声先読み遅延と区別する | [校正比較](Effects-Compressor-Calibrated-2026-11-05)・[非同期21周波数](Effects-Compressor-RMS-Frequency-Grid-2026-11-05)・[状態とCPU](Effects-Decision-Matrix-2026-11-05) |
| Peak検出で低音歪みを抑える別案を比較する | C1: 係数切替AR、C6: smooth-decoupled AR | 校正後の80 HzではC6のTHDが小さい。同じcontrolsのDC段差では、C6のrelease後にもattack段が作用して回復が遅れた | 今回のCPU比較ではC6に追加費用があり、中間包絡の状態も持つ。低THDと指定ノブ値に対する回復時間を別々に選ぶ | [C1/C6の条件別比較](Effects-Compressor-Calibrated-2026-11-05)・[確認](Effects-Dynamics-Confirmation-2026-11-05) |
| 左右相関の変化と定位を扱う | RMS前Max、RMS後Max、左右power平均、左右独立 | RMS後Maxとpower平均は今回の位相ドリフトによるgain変動を抑えた。共通gainは片側の過渡で両側を下げ、独立gainは左右比を変える | RMS後Maxは検出履歴を左右に持ち、gain計算は共有する。左右独立はgain計算とARも2系統。power平均は片側だけ大きい入力の検出量も変える | [左右連動の4構成](Effects-Compressor-Stereo-Link-2026-11-05)・[確認](Effects-Dynamics-Confirmation-2026-11-05) |
| Threshold・Ratio・Makeupを演奏中に動かす | 内部ARの位置と、実単位でのパラメータ補間 | C2は圧縮曲線がARの後にあり、Threshold/Ratioの段差がgainへ直接出る。Makeupは全方式でARより後にあり、別の補間が必要 | 音声検出の時間応答と操作値の補間を別の状態・処理として扱う。DC試験の隣接gain差は、クリックの聴感やalias量そのものではない | [54条件の操作比較](Effects-Compressor-Automation-2026-11-05) |
| 無音を継続処理する費用を調べる | gradual underflow / FTZ+DAZ | 出力がゼロでも小さい内部値が残る方式がある。通常値でgainが丸め停滞する方式とは区別する | 120秒の無入力後、subnormalが残るPeakLog／RMS IIRでCPUが短縮し、通常値のGainLinear対照は有意差未検出。FP制御の保存・復帰と診断時点を併せて定義する | [DX09：状態とCPU](Effects-Dynamics-Silence-Performance-2026-11-06)・[無音後の小入力](Effects-Dynamics-Silence-2026-11-05) |
| 計算量と状態容量を減らす | f64、f32のC6／RMS後Max | 入力の量子化を両方式で揃えた短時間試験でも、内部演算の丸めによる出力差が残った | 今回の確認測定では対象Compressorのf32化でCPU短縮を検出した。出力バッファ再利用の費用は型変更とは別で、小さい領域が一律に高速とはならなかった | [数値型・出力領域](Effects-Dynamics-Precision-Buffer-2026-11-05)・[確認](Effects-Dynamics-Confirmation-2026-11-05) |

時間ノブの比較では「何が63.2%へ到達する時間か」を明示する。kneeは静的圧縮曲線の遷移幅であり、操作値を時間方向へ滑らかにする機能とは異なる。音量差を揃えた聴取例は[共通の聴取資料](Effects-Dynamics-Listening-2026-11-05)から辿れる。

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
- [無音尾部の微小値とCPU費用](Effects-Dynamics-Silence-Performance-2026-11-06)
