# リミッター: 実装方式と性能

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[Masterへの統合・5 ms先読みの応答と性能（2026-11-10）](Limiter-Master-2026-11-10)

[調査索引](Effects-2026-11-05) / リミッター

## 比較する問い

サンプルピーク/再構成ピーク、歪み、遅延と負荷を測り、音響目的と計算資源の交換条件を整理する。

## 方式候補

即時減衰、lookahead最大値/ランプ、true-peak検波。

## 調査記録

- [Limiterのインパルス応答・各変数の推移](Limiter-Impulse-2026-11-10)
- [方式と数式](Effects-Limiter-Methods-2026-11-05)
- [音響実験](Effects-Limiter-Experiments-2026-11-05)
- [CPU・メモリ・遅延の比較](Effects-Limiter-Comparison-2026-11-05)
- [一次資料](Effects-Limiter-References-2026-11-05)

共通条件は[測定規約](Effects-Protocol-2026-11-05)に従う。

## 目的から比較資料を選ぶ

最初にサンプル上限と再構成後のtrue-peak上限を分け、許容する音声遅延を決める。その後に検出器・平滑化領域・窓形状を比較する。同じRelease値や同じ先読み長だけでは、gainの回復曲線や過渡音への作用は一致しない。[方式と上限の条件](Effects-Limiter-Methods-2026-11-05)

| 目的 | 比較する候補 | 音響・操作上の違い | 処理・状態・遅延の交換条件 | 根拠 |
| --- | --- | --- | --- | --- |
| 発音遅延と低音歪みのバランスを選ぶ | 即時制御、Max＋先読み | 今回の80 Hzでは先読みを長くするとgainの周期内変動が減った。一方、孤立peakの手前からgainが下がる | 即時版は音声遅延0。先読み版はD sampleの遅延線・最大値履歴を持ち、状態量が増える。初回／確認とも先読み版のCPUは即時版より大きい | [過渡・低音](Effects-Limiter-Experiments-2026-11-05)・[CPU](Effects-Limiter-Comparison-2026-11-05)・[確認](Effects-Dynamics-Confirmation-2026-11-05) |
| 先読み中のgain曲線を選ぶ | Box、Triangle、補償IIR | 同じ支持長でも窓の重みと応答が異なる。今回の80 HzではTriangleが常にBoxより低歪みとはならなかった。補償IIRのattackは先読み長と連動する | Triangleは2段平均、補償IIRは補償値と包絡を計算する。試作が共通領域へ予約したbytesを方式固有の最小容量と読み替えない | [式と状態](Effects-Limiter-Methods-2026-11-05)・[音響と容量](Effects-Limiter-Experiments-2026-11-05) |
| Releaseでどの量を滑らかに戻すか選ぶ | 振幅を平均してから逆数、逆振幅を先に平均 | 同じRelease指定でも線形gainの回復時間が異なる。特定の段差の到達時刻を合わせても、曲線全体の一致とはならない | 同じ支持長なら音声遅延は同じ。逆振幅化で除算の総数が自動的に減るわけではなく、確認測定でも一律の高速化とはならなかった | [平滑化領域](Effects-Limiter-Inverse-Domain-2026-11-05)・[確認](Effects-Dynamics-Confirmation-2026-11-05) |
| サンプル間ピークの見落としを減らす | Sample検出、4倍補間sidechain、追加headroom | 4倍検出で今回の超過は減ったが、開始直後にも残存超過がある。有限補間と時変gainの影響を含めて判断する | 今回の4倍版は先読みに加えて6 sampleの整列遅延とFIRの処理・状態を持つ。同じInput Gainの確認測定でCPU増加を検出。headroomは出力レベルとの交換になる | [true peakと開始時](Effects-Limiter-TruePeak-2026-11-05)・[設定を揃えたCPU](Effects-Limiter-TruePeak-Matched-2026-11-05)・[確認](Effects-Dynamics-Confirmation-2026-11-05) |
| Gain・Ceilingを操作中も意図した時刻へ適用する | Input Gainは遅延前、Ceilingは出力時刻で適用 | 新しいCeilingへ即時追従するとgain段差が生じ得る。履歴へ古いCeiling込みのgainを保存する方式と、逆振幅を保存して現在のCeilingを掛ける方式は異なる | 遅延内にある音声の入力時刻と出力時刻を区別する。現在のCeilingをいつ適用するかと、操作値の補間を併せて定義する | [Ceilingの導出と操作試験](Effects-Limiter-Inverse-Domain-2026-11-05) |
| 同じ音の平均費用と短いcallback負荷を選ぶ | 単調deque、segment tree | 検証した音声・gain・共通状態はbit一致。異なる音響方式を選ぶ比較ではない | 今回はdequeの平均CPUが小さい。treeは毎更新の段数が固定で、B16では試行p99の中央値が短い一方、B64/256では同じ利点がなかった。観測最大や固定操作数は実時間の上限保証ではない | [DX08: 平均・p99・操作数・容量](Effects-Limiter-Maximum-Methods-2026-11-06) |
| f32の容量・CPU削減と長時間の上限精度を両立させる | 全f64、全f32、履歴f32＋移動和f64 | 全f32の逐次移動和は10分試験で累積誤差と上限超過を生じた。和だけf64の対照では大きいドリフトを抑えた | mixedは今回の確認測定で全f64よりCPUが小さく、履歴幅も縮小する。queueの整数添字なども含むため、全状態が半分になるわけではない | [短時間と10分の精度](Effects-Dynamics-Precision-Buffer-2026-11-05)・[確認](Effects-Dynamics-Confirmation-2026-11-05) |

通常の入力での音響差と、最大値探索の集中処理を起こす人工入力は別の条件として読む。平均CPU、callback分布、状態メモリ、追加遅延を個別に比較し、音量を揃えた[聴取例](Effects-Dynamics-Listening-2026-11-05)と合わせて選ぶ。上表のCPUに関する記述は、リンク先の固定条件による比較結果を指す。

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
- [最大値探索の平均時間とcallback時間](Effects-Limiter-Maximum-Methods-2026-11-06)
