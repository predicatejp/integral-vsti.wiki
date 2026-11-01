# ディストーションのエイリアス周波数特性（2026-11-01）

**x4はGain +12 dBのSoftで大きく改善する。一方、HardやGain +48 dBでは内部4倍レートでも大きな折り返しが残る。高ゲイン時はLPFのタップ数追加だけでは解決しない。**

対象はPR #53、コミット `a7aaaea9a4ba42caa080f85149e488f9af72132e`。実装の `Upsampler`、`Distortion`、`Downsampler` を直接呼び出して測定した。

## 測定条件と指標

- フィルタ直後へ単一正弦波を入力。入力RMS=0.5（ピーク1/√2）、Mix=100%、パラメーター固定。
- Fs=44.1／48／96 kHz、x1／x2／x4、Soft／Hard、Gain=0／12／24／48 dB。
- 各Fsにつき約80 Hz〜20 kHzの対数配置64点と約1／6／10／18 kHzの4点、合計68周波数。計4,896条件。
- 32768サンプルのコヒーレントFFT。入力周波数を最寄りの奇数FFTビンへ合わせ、256サンプルの過渡を除去。矩形窓を使用し、窓由来の漏れを避ける。48 kHzの周波数分解能は1.46484375 Hz。
- 周波数掃引の縦軸は20 Hz〜20 kHzに現れる**本来の奇数次高調波以外の成分の合計電力／出力基本波電力**。`10 log10(Σ|Y_alias|² / |Y_fundamental|²)`、単位dBc。値が低いほど折り返しが少ない。
- 正常な高調波そのものは歪みの意図した出力として除外する。正規高調波と全く同じFFTビンへ重なった折り返しもこの指標では除外される。ピーク1本の値やTHDとは異なる。
- 図の下限は−150 dBc（スペクトル線図は−140 dBc）。CSVには下限処理前の値、20 Hz〜20 kHz合計、全Nyquist帯域合計、最大1本のレベル、基本波レベルを保存した。
- FIR係数は試作の129タップ＋17タップ。x1も68サンプル遅延で整合。定常スペクトルの振幅評価なので、遅延の位相差はエイリアスと数えない。

![48 kHzの周波数掃引](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/alias-sweep-48000.png)

## Gain +12 dB、48 kHz

| 方式 | 入力周波数 (Hz) | x1 (dBc) | x2 (dBc) | x4 (dBc) | x1→x4の低減 (dB) |
| --- | ---: | ---: | ---: | ---: | ---: |
| Soft | 1000.488 | -133.3 | -194.5 | -200.5 | 67.2 |
| Soft | 6001.465 | -22.2 | -59.3 | -88.4 | 66.2 |
| Soft | 10000.488 | -12.5 | -40.8 | -85.8 | 73.3 |
| Soft | 18001.465 | -12.4 | -22.7 | -50.6 | 38.1 |
| Hard | 1000.488 | -45.1 | -60.1 | -72.4 | 27.3 |
| Hard | 6001.465 | -18.5 | -34.2 | -47.3 | 28.8 |
| Hard | 10000.488 | -10.4 | -34.6 | -42.3 | 31.8 |
| Hard | 18001.465 | -10.4 | -19.0 | -35.0 | 24.6 |

約10 kHzではSoftがx1の−12.5からx4の−85.8 dBcへ73.3 dB低減する。Hardは−10.4から−42.3 dBcへ31.8 dB低減する。同じ倍率でもHardはより大きな折り返しを残す。

以下の黒破線は連続時間の非線形処理から求めた本来の高調波、色線は折り返し成分。入力が約10 kHzなので、20 kHz以内の本来の成分は基本波だけになる。

![約10 kHzの出力スペクトル](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/alias-spectrum-10000.png)

## Gain +48 dB、48 kHz

| 方式 | 入力周波数 (Hz) | x1 (dBc) | x2 (dBc) | x4 (dBc) | x1→x4の低減 (dB) |
| --- | ---: | ---: | ---: | ---: | ---: |
| Soft | 1000.488 | -18.9 | -26.8 | -36.2 | 17.3 |
| Soft | 6001.465 | -9.3 | -16.1 | -22.7 | 13.4 |
| Soft | 10000.488 | -6.9 | -14.9 | -21.2 | 14.2 |
| Soft | 18001.465 | -6.4 | -11.8 | -18.4 | 12.0 |
| Hard | 1000.488 | -18.6 | -25.9 | -34.1 | 15.5 |
| Hard | 6001.465 | -9.2 | -16.0 | -22.4 | 13.2 |
| Hard | 10000.488 | -6.9 | -14.8 | -21.0 | 14.1 |
| Hard | 18001.465 | -6.4 | -11.7 | -18.3 | 11.9 |

+48 dBでは、入力ピーク1/√2に約251.2倍のプリゲインを掛けるため、ピークは約177.6になる。Softも強く飽和し、Hardに近い結果になる。約10 kHzではx4でも両方式とも約−21 dBc、約18 kHzでは約−18 dBcが残る。倍率を4にしただけで広帯域・高ゲイン条件のエイリアスを十分小さくできるとはいえない。

## 残存原因の分離

48 kHz、Gain +12／+48 dBについて、補間FIRと間引きFIRを個別に理想化する追加2,176条件を測定した。

- 理想補間: 入力の正弦波を内部時刻で直接計算し、補間イメージを発生させない。
- 理想間引き: 内部レートの定常FFTからホストNyquistより上を完全に除く。
- 両方を理想化しても内部レートでの非線形処理はx2／x4で行うため、その段階で帯域内へ折り返した成分は残る。

| x4・48 kHzの条件 | 実装 (dBc) | 補間のみ理想化 | 間引きのみ理想化 | 両方理想化 |
| --- | ---: | ---: | ---: | ---: |
| Soft +12 dB、約6 kHz | −88.39 | −107.40 | −89.22 | −133.27 |
| Soft +12 dB、約10 kHz | −85.81 | −87.02 | −85.91 | −87.08 |
| Soft +12 dB、約18 kHz | −50.58 | −50.56 | −50.59 | −50.57 |
| Hard +12 dB、約10 kHz | −42.26 | −42.27 | −42.26 | −42.27 |
| Soft +48 dB、約10 kHz | −21.15 | −21.15 | −21.15 | −21.15 |
| Hard +48 dB、約10 kHz | −20.99 | −20.99 | −20.99 | −20.99 |

Soft +12 dB・約6 kHzでは、−88 dBc付近の残留は補間FIRの有限な阻止性能が主に制約する。これに対しHardや強い飽和では、理想FIRでも結果がほぼ変わらない。これらの条件を改善するには、内部倍率を上げるか、非線形処理自体で折り返しを抑える方式を検討する必要がある。

![FIR理想化による原因分離](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/alias-sources.png)

## サンプルレートとLPF

約10 kHz・Gain +12 dBのx4では、Softは44.1 kHzで−74.1、48 kHzで−85.8、96 kHzで−106.3 dBc。Hardはそれぞれ−46.5、−42.3、−52.5 dBcとなった。Hardは高調波係数の谷と折り返し位置の変化により、サンプルレート上昇だけで全ての単一周波数の値が単調に改善するとは限らない。

129タップFIR単体のホストNyquist以降の阻止域最大値は約−50.65 dB。20 kHzでの単体減衰は44.1 kHz時−0.0274 dB、48 kHz時−0.00398 dB。補間と間引きを往復する線形経路では、それぞれの振幅応答を掛け合わせる。フィルタの阻止域値と、非線形処理を含む最終エイリアス量は別の指標である。

![FIR応答](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/fir-response.png)

![44.1 kHz掃引](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/alias-sweep-44100.png)

![96 kHz掃引](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/alias-sweep-96000.png)

## 折り返し先の周波数

横軸が出力周波数、縦軸が入力正弦波の周波数。色は100 Hz帯域ごとの折り返し電力／基本波電力。正規高調波を除去している。

![エイリアスの周波数マップ](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/alias-map.png)

## 参照と検算

64倍／128倍で正弦波を生成して歪ませ、理想LPFで間引く参照も比較した。強い飽和では128倍にも最大−56.68 dBcの折り返しが残り、64倍との差は最大−46.02 dBcとなった。そのため、高倍率参照の全出力を無エイリアスの正解とは扱わない。

正規高調波の参照は、Hardではクリップ正弦波を区分積分して解析的に計算し、Softでは連続時間波形の1周期を262144点／1048576点で積分した。Softの高調波係数の最大差は2.23×10⁻¹⁶未満。エイリアス量は高倍率参照との差分ではなく、上記の正規高調波以外のビンから直接求めた。

Noneの線形対照では、選択した約1／6／18／20 kHz・全倍率で基本波以外の残留が−307.7 dBc以下。Hard・Gain 0 dBもクリップ閾値に届かず線形対照となる。原因分離実験の「両FIRが実装通り」の結果と本測定の差は最大2.85×10⁻¹⁴ dBだった。

## データ

- [全4,896条件](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/alias-sweep.csv)
- [原因分離2,176条件](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/stage-isolation.csv)
- [代表条件](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/selected-results.csv)
- [64倍／128倍参照の残留](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/reference-audit.json)
- [連続時間参照の検算](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/distortion-alias-2026-11-01/ideal-reference-audit.json)

## 技術資料

非線形処理で生成された高調波は内部レートのNyquistを越えると折り返す。オーバーサンプリングはその境界を引き上げるが、無限に続く高調波全てを有限倍率で収めることはできない。今回の理想FIR比較は、この制約を実装条件で確かめたもの。

- Parker, Zavalishin, Le Bivic, [Reducing the aliasing of nonlinear waveshaping using continuous-time convolution, DAFx-16](https://dafx16.vutbr.cz/dafxpapers/20-DAFx-16_paper_41-PN.pdf)
- Julius O. Smith, [Nonlinear Distortion](https://dsprelated.com/freebooks/pasp/Nonlinear_Distortion.html)
