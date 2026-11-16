# RV18: IR出力crossfadeの入力FFT・履歴共有

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[Reverb比較](Effects-Reverb-2026-11-05) / [RV16: IR切替の音響](Effects-Reverb-RV16-2026-11-05)

2つのstereo IR bankを同じ入力履歴で常時処理し、出力サンプルの重みで混合した。独立した2個のconvolverと、入力FFT・周波数領域の入力履歴を共有する構成を比較する。

## 計算と条件

`y[n]=(1−a[n])y0[n]+a[n]y1[n]`。入力block m、bank bの周波数積和は `S_b,m[k]=Σ_j H_b,j[k]X_m−j[k]` であり、Xの変換・履歴はbankに依存しない。Sharedは左右2本の入力FFTとFDLを共用し、bankごとのIR積和・逆FFT・OLA尾部を維持する。FFT planとscratchも共用する。Independentはこれらを2組所有する。

入力FFTは1partitionあたり4回から2回、逆FFTは4回のまま。IR係数は左右・bankで異なり、全4本ともエネルギー1へ揃えた固定合成IR。性能測定はP=64/256/1024、IR長8192/96000、48 kHz、f64 stereo、callback256frame、2秒の入力履歴準備と4秒の測定区間を使用する。測定全区間でaを0→1へ線形変化させ、両bankは端点でも計算を続ける。重みの和が1でも、IR間の相関と位相によって混合音の実効値は変わる。

両sample単位入口は前partitionの出力を返してから現在入力を蓄積し、同じPサンプルの信号遅延を持つ。fade重みは遅延後の出力サンプル時刻へ適用する。この遅延は本試作の返却順序による値である。P点が揃い、ホストcallback長BがPの倍数でpartition境界も整合し、同callback内に計算を完了できる入口では、そのcallbackの対応出力へ返す構成も取れる。

## 音声・境界の照合

3rate（44.1/48/96 kHz）、同一／別IR、（fade開始offset, fade長）=(0,0)/(31,64)/(P−1,1024)の3組、callback1/127/256/511の432条件を比較し、全左右sampleがbit一致した。IR96000/P1024の部分partitionと全尾部も含む。独立SciPy参照は各bank・channelをfftconvolveした後にPサンプル遅延と出力fadeを適用し、72出力の最大絶対誤差は **2.22045e-16** だった。

[[logs/assets/effects-2026-11-05/reverb/rv18/crossfade-waveform.png|alt=同じ出力fadeと独立参照との差]]

## 所有メモリ

構造体・IR係数・入力FDL・FFT plan・scratch・積和・OLA状態を含む。共通の入力・fade重み・出力配列は計算コンポーネントの外で準備する。

| P | IR長 | Independent bytes | Shared bytes | 削減率 |
| ---: | ---: | ---: | ---: | ---: |
| 64 | 8192 | 1,084,096 | 812,560 | 25.05% |
| 64 | 96000 | 12,499,136 | 9,373,840 | 25.00% |
| 256 | 8192 | 1,127,104 | 843,280 | 25.18% |
| 256 | 96000 | 12,410,432 | 9,305,776 | 25.02% |
| 1024 | 8192 | 1,345,216 | 1,000,720 | 25.61% |
| 1024 | 96000 | 12,628,416 | 9,463,120 | 25.06% |

## CPU比較

10無作為化ブロック、各試行3秒以上の実時間burn-in、ブロック間5秒、seed2026110618。全12ジョブをブロック内でshuffleし、対応のある両側t検定を6比較全体でHolm補正した。95%CIは各対応差の未補正区間。固定音声4秒分を計時し、出力統計は計時後に計算する。

| P / IR長 | Independent平均ns/frame | Shared平均ns/frame | 平均比 | 差の95%CI ns/frame | Holm p |
| --- | ---: | ---: | ---: | --- | ---: |
| 64 / 8192 | 449.555 | 427.154 | 0.950170 | [-24.489, -20.314] | 1.63249e-09 |
| 64 / 96000 | 4964.983 | 4585.174 | 0.923503 | [-402.457, -357.159] | 6.10215e-11 |
| 256 / 8192 | 182.427 | 160.198 | 0.878151 | [-22.962, -21.495] | 6.01348e-13 |
| 256 / 96000 | 1264.702 | 1177.693 | 0.931201 | [-90.403, -83.617] | 2.03122e-12 |
| 1024 / 8192 | 128.382 | 103.591 | 0.806898 | [-25.395, -24.187] | 5.93441e-14 |
| 1024 / 96000 | 383.746 | 354.901 | 0.924832 | [-29.712, -27.979] | 3.23482e-13 |

[[logs/assets/effects-2026-11-05/reverb/rv18/performance.png|alt=CPU平均と対応差]]

全6条件で共有版が短縮し、平均の短縮率は4.98〜19.31%だった。全6比較でHolm補正後p<0.05。

入力変換の共有による費用差は、PとIR長により変わる。IR積和の割合が大きい条件では、FFT回数削減だけから全体の短縮率を推定できない。上表は同じ音声処理を保持した実装構成間の結果である。

## 再現と一次資料

[ソース・固定条件・生データのアーカイブ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/reproduction.tar.gz)、[再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/README.md.txt)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/plan.json)、[凍結指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/frozen-manifest.json)、[432条件の値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/validation.jsonl)、[独立参照の全72結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/audio.json)、[代表波形配列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/selected-waveforms.npz)。
[独立展開・再生成監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/reproduction-audit.json)、[追加枠の実行環境](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/extension-environment.json)。
[全10ブロックの実測値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/performance.json)、[全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv18/performance-statistics.md.txt)。

Frank Wefers, *Partitioned convolution algorithms for real-time auralization* (2015), §4.4.1 pp.95–96 と §5.7 p.142。出力crossfadeで入力FFTを再利用できる一方、各filter側の積和・逆FFTが残ること、および一様partition方式への適用を説明している。本試作はOLAでbank別尾部を保持する。[RWTH公式PDF](https://publications.rwth-aachen.de/record/466561/files/466561.pdf)。
