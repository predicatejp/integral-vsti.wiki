# RV18: IR出力crossfadeの入力FFT・履歴共有

[Reverb比較](Effects-Reverb-2026-11-05) / [RV16: IR切替の音響](Effects-Reverb-RV16-2026-11-05)

2つのstereo IR bankを同じ入力履歴で常時処理し、出力サンプルの重みで混合した。独立した2個のconvolverと、入力FFT・周波数領域の入力履歴を共有する構成を比較する。

## 計算と条件

`y[n]=(1−a[n])y0[n]+a[n]y1[n]`。入力block m、bank bの周波数積和は `S_b,m[k]=Σ_j H_b,j[k]X_m−j[k]` であり、Xの変換・履歴はbankに依存しない。Sharedは左右2本の入力FFTとFDLを共用し、bankごとのIR積和・逆FFT・OLA尾部を維持する。FFT planとscratchも共用する。Independentはこれらを2組所有する。

入力FFTは1partitionあたり4回から2回、逆FFTは4回のまま。IR係数は左右・bankで異なり、全4本ともエネルギー1へ揃えた固定合成IR。性能測定はP=64/256/1024、IR長8192/96000、48 kHz、f64 stereo、callback256frame、2秒の入力履歴準備と4秒の測定区間を使用する。測定全区間でaを0→1へ線形変化させ、両bankは端点でも計算を続ける。重みの和が1でも、IR間の相関と位相によって混合音の実効値は変わる。

両sample単位入口は前partitionの出力を返してから現在入力を蓄積し、同じPサンプルの信号遅延を持つ。fade重みは遅延後の出力サンプル時刻へ適用する。この遅延は本試作の返却順序による値である。P点が揃い、ホストcallback長BがPの倍数でpartition境界も整合し、同callback内に計算を完了できる入口では、そのcallbackの対応出力へ返す構成も取れる。

## 音声・境界の照合

3rate（44.1/48/96 kHz）、同一／別IR、（fade開始offset, fade長）=(0,0)/(31,64)/(P−1,1024)の3組、callback1/127/256/511の432条件を比較し、全左右sampleがbit一致した。IR96000/P1024の部分partitionと全尾部も含む。独立SciPy参照は各bank・channelをfftconvolveした後にPサンプル遅延と出力fadeを適用し、72出力の最大絶対誤差は **2.22045e-16** だった。

[[assets/effects-2026-11-05/reverb/rv18/crossfade-waveform.png|alt=同じ出力fadeと独立参照との差]]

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

## 再現と一次資料

[ソース・固定条件・生データのアーカイブ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv18/reproduction.tar.gz)、[再現手順](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv18/README.md)、[事前plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv18/plan.json)、[凍結指紋](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv18/frozen-manifest.json)、[432条件の値](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv18/validation.jsonl)、[独立参照の全72結果](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv18/audio.json)、[代表波形配列](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv18/selected-waveforms.npz)。
[独立展開・再生成監査](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv18/reproduction-audit.json)。

Frank Wefers, *Partitioned convolution algorithms for real-time auralization* (2015), §4.4.1 pp.95–96 と §5.7 p.142。出力crossfadeで入力FFTを再利用できる一方、各filter側の積和・逆FFTが残ること、および一様partition方式への適用を説明している。本試作はOLAでbank別尾部を保持する。[RWTH公式PDF](https://publications.rwth-aachen.de/record/466561/files/466561.pdf)。
