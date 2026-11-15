# DX02: sample detectorと4倍補間detector

目的はサンプル上限をtrue peakと区別し、検出器の追加コストと改善量を測ること。共通のBox lookahead limiterを使い、入力検出だけをsample absolute / ITU-R BS.1770-5の4相×12tap FIRへ切り替える。左右最大でlink。FIRを使う候補は入力を6 samples遅延し、その音声サンプル自身の絶対値も最大値へ含める。lookaheadに6 samplesを加えた実遅延を申告する。

## 固定条件

- ceiling -1 dBFS、release100ms、lookahead1/5ms、入力gain0/6/12dB。
- 44.1/48/96kHz。4倍は全レートで同じ倍率とし、ITU推奨のレート別最小倍率と区別する。
- EBU3341 15–19の合成信号で検出器を照合。
- 80/1000/12000/19000Hzと高周波短バースト、低周波＋高周波、多音、左右別のピーク。
- referenceは128 input-tap相当、Kaiser beta12の16x/64x補間。既知の定常sin振幅と再構成誤差を先に確認する。
- 出力のsample peakと再構成peakを別欄に記録。ゲイン変動が新たなsample間peakを生成する可能性があるため、4倍検出だけでtrue-peak上限を保証しない。
- 0/0.3/0.7dBの追加headroomを別条件として比較し、音量低下を明示する。
- 方式によるゲイン差と、オーバーサンプリング検出の誤差を分ける。

初回DX01のsnapshotは保持する。DX02版は未使用FIR/未使用チャンネルのheap確保を減らしたため、方式別最小容量ではなく各試作の所有容量として記録する。Box referenceも同じDX02 binaryに含め、CPU比較を同じ構成内で行う。

実施記録の補足: 検出器の15条件はTest15〜19の周波数・振幅・位相を用いた0.25秒の無窓sin波とし、冒頭64sample後を評価した。EBU記載の10ms fadeを含む試験波形とは区別し、定常波の検出誤差の比較として報告する。
