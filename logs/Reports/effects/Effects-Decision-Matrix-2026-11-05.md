# 方式を比較するときの判断材料

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / 全体比較

音響目的、操作時の挙動、CPU、状態メモリ、遅延を分けて比較する。同じ固定周波数特性を持つ構造でも、内部状態や係数変更の方法が異なると、操作中の音は変わり得る。

## 音響と操作の違い

| エフェクタ | 方式で変わる音響特性 | 操作・状態で確認する点 |
| --- | --- | --- |
| Reverb | Comb、FDN、Plate、畳み込みでは反射密度・帯域別残響時間・左右配分・IRの再現性が異なる。FDNの本数を増やすことだけでは、初期拡散や音色を一意に決められない | 減衰フィルタの状態の表し方、遅延変調、係数更新時の過渡、無音末尾。入力APの単一経路の振幅保存と、左右入力の干渉を分ける |
| Delay | Linearの高域減衰は帰還の周回ごとに累積する。固定Allpassは振幅を保つが位相・群遅延を変える。Sincでは小さい振幅リップルと読出し数を比較する | 読出し位置の移動は音程を変え、2-head crossfadeは干渉を生む。帰還内のEqual-power混合では重み合計による増幅も確認する |
| Chorus | Tap数、LFO位相、周期／Randomの選択で左右相関と揺れが変わる。Tap平均と1/√N補正は、同期・相関のある信号で音量が異なる | Depth、Rate、Mixは出力へ作用する時刻と不連続性が異なる。補間誤差、意図したピッチ変調、折返し、Mono合成時の干渉を区別する |
| Flanger | Wetの正負はCombの山谷を、Feedbackの正負・量は共振と減衰を変える。Through-zeroはDry/Wetの相対時間が0を跨ぐ | 固定係数の安定性やAllpass単体のエネルギー保存から、可変読出しを含む帰還全体の安定性までは決まらない |
| Phaser | 1次／2次Allpass、段数、2次AllpassのQ、帰還、Dry位置、左右LFO位相でノッチ形状・共振・ステレオ像が変わる | 正規化状態によるエネルギーの保証と、瞬間ピークの上限は別の性質。係数補間の誤差は変調速度・入力帯域・帰還量・更新間隔へ依存する |
| EQ | 固定特性が等しいDF1・TDF2・SVFでも変更時の過渡が異なる。線形位相FIRと最小位相FIRでは、振幅近似と位相・群遅延・打撃前後の応答を分ける | 安定した固定極を切り替えても時変系全体が安定とは限らない。状態形式、補間の意味、低域f32の丸め、高域Bellの0 dB近傍の数値条件を確認する |
| Compressor | Peak/RMSと平滑化する量の違いで、同じAttack/Release値でも減衰の到達時刻・周期内ゲイン変動・定位が異なる | 音声検出用Attack/ReleaseだけではThreshold・Ratio・Makeupの変更が滑らかになるとは限らない。検出と制御の適用位置を比較する |
| Limiter | 即時制御と先読み平均で低音歪み・過渡音・回復時間が異なる。サンプル上限と、再構成信号のtrue-peakを別々に評価する | Input Gainを入力時刻、Ceilingを出力時刻へ適用する意味、起動直後の挙動、移動和の長時間丸め誤差を確認する |

## 処理時間・メモリ・遅延の具体例

以下は各比較族の3秒burn-in確認から抜き出した例。Intel Core i9-14900K、48 kHz、stereo、256-frame呼出し、f64、10無作為化ブロック、ブロック間5秒。処理時間は左右1組あたりの平均ns、メモリは処理器が所有する構造体・係数・遅延線・作業領域の合計である。共通の入力／観測用出力配列を除く。

各行は記載した試作と音響設定の費用であり、異なる音を作る方式を単一の音質順位へ並べた表ではない。対応差・信頼区間・検定と条件の詳細は各比較族に置く。効果として指定する遅延と、アルゴリズムによる追加遅延の区別は[処理の配置](Effects-Placement-2026-11-05)を参照する。

| エフェクタ・具体的な構成 | 平均ns/stereo frame | 所有メモリ B | 追加遅延 samples | 根拠 |
| --- | ---: | ---: | ---: | --- |
| Reverb: 8線Householder、入力APなし | 8.539 | 162,504 | 0 | [RV01確認](Effects-Reverb-Confirmation-2026-11-05#rv01) |
| Reverb: 16線Hadamard、入力APなし | 31.580 | 331,720 | 0 | [RV01確認](Effects-Reverb-Confirmation-2026-11-05#rv01) |
| Reverb: Plate、整数tap、固定 | 13.501 | 291,240 | 0 | [RV04確認](Effects-Reverb-Confirmation-2026-11-05#rv04) |
| Reverb: Plate、固定tapを整数化、変調あり | 16.598 | 291,448 | 0 | [RV04確認](Effects-Reverb-Confirmation-2026-11-05#rv04) |
| Reverb: 96,000-tap IR、分割1024、全スペクトル | 323.401 | 9,355,512 | 1024 | [RV02確認](Effects-Reverb-Confirmation-2026-11-05#rv02) |
| Reverb: 同条件、半スペクトル | 189.344 | 4,739,736 | 1024 | [RV03確認](Effects-Reverb-Confirmation-2026-11-05#rv03) |
| Delay: 固定Linear、最大2秒ring | 1.251 | 2,097,608 | 0 | [DM01確認](Effects-Delay-Performance-2026-11-05) |
| Delay: 同条件、Sinc32 | 18.564 | 2,360,008 | 0 | [DM01確認](Effects-Delay-Performance-2026-11-05) |
| Chorus: 計2 taps（左右各1）、Linear | 14.535 | 99,792 | 0 | [DM01確認](Effects-Delay-Performance-2026-11-05) |
| Chorus: 2 taps、Sinc32 | 76.048 | 362,192 | 0 | [DM01確認](Effects-Delay-Performance-2026-11-05) |
| Flanger: Linear、中心2.5 ms、深さ2 ms、0.25 Hz、帰還0.7 | 7.480 | 99,792 | 0 | [DM01確認](Effects-Delay-Performance-2026-11-05) |
| Flanger: Through-zero、Linear | 7.863 | 164,304 | 240 | [DM01確認](Effects-Delay-Performance-2026-11-05) |
| Phaser: 正規化Lattice6段、固定係数 | 13.710 | 928 | 0 | [EQPH01確認](Effects-Phaser-Comparison-2026-11-05) |
| Phaser: 同6段、毎sample係数設計 | 123.136 | 928 | 0 | [EQPH01確認](Effects-Phaser-Comparison-2026-11-05) |
| EQ: 固定3段TDF2 | 8.004 | 392 | 0 | [EQPH01確認](Effects-EQ-Comparison-2026-11-05) |
| EQ: 同目標の固定3段SVF | 10.197 | 440 | 0 | [EQPH01確認](Effects-EQ-Comparison-2026-11-05) |
| Compressor: Bass、Peak→dBゲイン平滑化 | 11.195 | 240 | 0 | [DX01確認](Effects-Dynamics-Confirmation-2026-11-05) |
| Compressor: Bass、窓RMS検波 | 13.878 | 15,584 | 0 | [DX01確認](Effects-Dynamics-Confirmation-2026-11-05) |
| Limiter: Bass、即時制御 | 2.794 | 424 | 0 | [DX01確認](Effects-Dynamics-Confirmation-2026-11-05) |
| Limiter: Bass、Box先読み5 ms | 7.900 | 15,768 | 240 | [DX01確認](Effects-Dynamics-Confirmation-2026-11-05) |

表の追加遅延は各試作が実際に加えた信号の遅延である。特にuniform FFTのPサンプルは今回の逐次出力スケジュールに対応し、分割法一般の必須値とは区別する。[ホストのブロック待ちとの関係](Effects-Placement-2026-11-05#畳み込みの分割長とホストのブロック待ち)に条件を整理した。

表のChorusは全体で2 tapを持ち、左右へ1 tapずつ出す構成。変調Plateの「固定tapを整数化」は、時間が動かない読出しだけを整数にする意味で、動く拡散器の読出しは線形補間を使う。

Phaserの928 Bは最大12段を予約した試作の所有量である。Phaserの毎sample設計は、事前生成済みLFO値から係数を設計して音声を処理する費用を測っている。

窓RMSの検出応答の遅れは音声経路の先読み遅延とは異なる。PhaserのAllpass群遅延や帰還内1 sampleも、ここでの追加バッファ遅延とは分けて記録している。各試作の表と遅延線は、その試作が実際に所有している量を計上した。

平均時間と1回の呼出しへ集中する処理も分ける。[畳み込みの短いコールバック](Effects-Reverb-Confirmation-2026-11-05#コールバックごとの時間分布)では、大きい分割で平均時間が短くなってもp99は短縮しなかった。[Limiterの先読み最大値](Effects-Limiter-Methods-2026-11-05)に使う単調キューは償却O(1)だが、1サンプルで最大O(D)の更新が生じる。いずれも平均CPUだけから処理時間の上限を保証することはできない。

## 音響を保つ改善と、音響を選び直す変更

| 比較 | 保たれる条件・変わる条件 | 実験 |
| --- | --- | --- |
| Plateの固定tapを整数読出しへ分離 | 同じ遅延長・係数・出力波形。固定時と変調時で不要な計算の範囲が異なる | [RV04](Effects-Reverb-RV04-2026-11-05) |
| 畳み込みの共役対称性・分割・FFT共有 | 同じIRと経路構成で比較し、追加遅延を整合する。分割サイズによってCPUと遅延を交換する | [RV02](Effects-Reverb-RV02-2026-11-05)、[RV03](Effects-Reverb-RV03-2026-11-05)、[RV07](Effects-Reverb-RV07-2026-11-05)、[RV09](Effects-Reverb-RV09-2026-11-05)、[RV17](Effects-Reverb-RV17-2026-11-05) |
| 畳み込みIRの切替と保存尾部 | 同じ入力履歴を共有して出力を混ぜる方式、ブロック保持、IRスペクトルだけの更新、新系を空で始める方式では応答が異なる。2つのIRを継続駆動する同じ切替方式内では、入力FFT・履歴共有によって波形を保ちCPUとメモリを減らせる | [RV16](Effects-Reverb-RV16-2026-11-05)、[RV18](Effects-Reverb-RV18-2026-11-05) |
| FDNの行列・入力配分・拡散段数 | 反射密度、周波数着色、左右相関が変わる。処理時間だけで同じ音の高速化とは扱わない | [RV05](Effects-Reverb-RV05-2026-11-05)、[RV11](Effects-Reverb-RV11-2026-11-05) |
| FDN行列のdense／butterfly計算 | 同じ角度列・同じ直交行列を異なる計算順序で適用する。固定角度と変調角度の間は別の音響条件になる | [RV15](Effects-Reverb-RV15-2026-11-05) |
| FDNの減衰状態の正規化 | 固定応答が一致しても、係数変更時に保持する状態が異なる。内部エネルギーの保証条件と操作時の波形を同時に比較する | [RV10](Effects-Reverb-RV10-2026-11-05) |
| 観測用出力バッファの再利用 | DSPの出力は保てるが、メモリへの書込み量とキャッシュ使用が変わる。全出力保存の数値を実機負荷へ直結させない | [RV12](Effects-Reverb-RV12-2026-11-05)、[Delay](Effects-Delay-Precision-2026-11-05) |
| パラメータ更新頻度・係数補間 | 既知LFOなら次の端点を計算できる。ホスト由来の未知の将来値とは条件が異なり、誤差も更新間隔へ依存する | [EQ](Effects-EQ-Experiments-2026-11-05)、[Phaser](Effects-Phaser-Experiments-2026-11-05) |
| 音声型をf64からf32へ変更 | 丸め誤差とメモリが変わる。生成命令、移動和の精度、極小の残留状態が処理ごとに異なる | [FDN](Effects-Reverb-RV13-2026-11-05)、[EQ](Effects-EQ-Comparison-2026-11-05)、[Dynamics](Effects-Dynamics-Precision-Buffer-2026-11-05) |
| Chorus/FlangerのLFO生成 | 直接sin・全周期表・四分の一周期表・回転漸化式を同じ効果内で比較する。小さい表が速いとは限らず、漸化式ではRate変更と長時間の状態精度も確認する | [4方式](Effects-Modulation-LFO-2026-11-06)、[f32/f64長期精度](Effects-Modulation-LFO-Precision-2026-11-06) |
| Limiterの最大値探索 | dequeとsegment treeは出力が一致しても、平均時間と短いcallbackのp99が異なる。今回のtreeは平均CPUが増え、16frame時のp99が減った | [DX08](Effects-Limiter-Maximum-Methods-2026-11-06) |
| Compressor/Limiterの検出・平滑化領域 | 静特性が似ていても、attack/release、低音歪み、上限への追従が変わる | [Compressor](Effects-Compressor-Calibrated-2026-11-05)、[Limiter](Effects-Limiter-Inverse-Domain-2026-11-05) |

[44.1/48/96 kHzと32/256 frameの横断比較](Effects-Rate-Buffer-2026-11-06)では、1 frameの処理時間と実時間当たりの推定CPU割合を分けた。同じレートでブロック長を変えた24組は音声指紋が一致した。測定した条件と方式ごとの結果を参照する。

## エフェクタごとの資料

- [Reverb](Effects-Reverb-2026-11-05): 方式、音響、畳み込み、状態・精度、聴取資料。
- [Delay](Effects-Delay-2026-11-05): 固定補間、変調、帰還、時間変更、聴取資料。
- [Chorus](Effects-Chorus-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05): ステレオ構成、Mono合成、Comb特性、操作。
- [EQ](Effects-EQ-2026-11-05) / [Phaser](Effects-Phaser-2026-11-05): 固定・時変応答、精度、係数生成、FIR、聴取資料。
- [Compressor](Effects-Compressor-2026-11-05) / [Limiter](Effects-Limiter-2026-11-05): 検出・時間応答、定位、長時間精度、true-peak、聴取資料。

[表の全20行と元の測定条件の照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/decision-matrix-audit.json)では、平均値の丸め・全試行の状態容量と遅延・構成を確認した。[照合コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/audit_decision_matrix.py)も保存する。
