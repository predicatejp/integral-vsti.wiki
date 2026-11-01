# ディストーションと1次ADAAの併用（2026-11-01）

**併用可能。x4＋1次ADAAは、強い飽和時の折り返しを今回の代表条件で約26 dB低減した。採用時は高域減衰と小数サンプル遅延を扱う必要がある。**

対象コミットは `5d4e93ac9fef0513c23b2a2db9ea85764272fbaa`。既存の補間／共有間引きFIRを使い、リポジトリ外の実験用コピーのクリップ部分へ1次ADAAを接続した。

## x1／x2／x4 × ADAAなし／ありの6条件

破線は従来の直接クリップ、実線は1次ADAA。灰=x1、青=x2、橙=x4。48 kHz、単一正弦波RMS 0.5、Mix 100%、Soft／Hard、Gain +12／+48 dB。約80 Hz〜20 kHzの68周波数、6方式×4設定で1,632条件。入力周波数は32768点FFTの最寄り奇数ビンとし、256サンプルの過渡を除去した。

縦軸は20 Hz〜20 kHzの正規奇数次高調波以外の成分の合計電力を、出力基本波電力に対して表したdBc。低いほどエイリアスが少ない。正常な高調波と同じビンへ重なる折り返しは除外される。−150 dBcより下は図の下端に表示する。

![6条件の比較](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/adaa-six-configurations.png)

[拡大用SVG](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/adaa-six-configurations.svg)・[6条件の全測定CSV](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/six-configurations.csv)

約10,000.488 Hz、x4の代表値：

| 設定 | ADAAなし (dBc) | 1次ADAA (dBc) | 低減 (dB) |
| --- | ---: | ---: | ---: |
| Soft +12 dB | -85.81 | -92.74 | 6.94 |
| Soft +48 dB | -21.15 | -47.02 | 25.87 |
| Hard +12 dB | -42.26 | -65.13 | 22.86 |
| Hard +48 dB | -20.99 | -46.98 | 25.99 |

+48 dB・約10 kHzでは基本波の変化は約−0.04 dBに対し、エイリアスは約26 dB低下した。単なる出力音量の低下ではない。周波数によって差があり、x1の高域では改善しない点もあるため、今回の構成ではx2／x4との併用が有望。

## 適用位置と計算

`VoiceのSVF出力 → 補間 → Gain → 1次ADAAクリップ → Mix → Voice加算 → 共有LPF／間引き`

現在のクリップはフィードバックを持たないため、SVFの計算方法を変えずに接続できる。ADAAの履歴はVoiceごと・左右チャンネルごとに独立して保持する。加算後のFIR共有も成立する。

プリゲイン済み入力を `u[n]=gain[n]×x[n]` とし、原始関数をF、元のクリップ関数をfとすると、1次ADAAは `(F(u[n])−F(u[n−1])) / (u[n]−u[n−1])` を計算する。近接値では中点のfへ切り替え、桁落ちとゼロ除算を避ける。[DAFx-16原論文](https://dafx16.vutbr.cz/dafxpapers/20-DAFx-16_paper_41-PN.pdf)

- Soft: `F(u)=log(cosh(u))`。実験では `abs(u)+log1p(exp(−2 abs(u)))−log(2)` で大入力のオーバーフローを避け、前回のFをキャッシュした。近接判定は `abs(Δu) ≤ 1e−6×(1+max(abs(u),abs(u_prev)))`。
- Hard: `abs(u)≤1` なら `F(u)=u²/2`、それ以外は `abs(u)−1/2`。実験ではこの差分を区分面積として評価し、同じ線形／飽和領域にある場合を直接計算した。クリップ境界付近でも原始関数同士の小さな差を直接引かずに評価できる。
- Gainが動く場合、保持するのは前サンプルで実際に使ったプリゲイン済みu。新しいGainで過去のuを再計算しない。今回の実験はuのサンプル間を線形につないだ信号に対するADAAである。
- Mixの原音は内部サンプルの2点平均でwet側へ合わせる。左右の原音履歴も独立させる。Mix=0でもこの整合による高域変化が生じる。
- Noneは既存の処理省略を維持する方針。クリップ種類／倍率の切替・停止でADAA履歴も更新／破棄し、再開時に古い履歴を参照させない必要がある。

## 高域減衰・遅延と接続案

線形域の1次ADAAは `H(z)=(1+z⁻¹)/2` となり、内部レートで半サンプルの遅延と高域減衰を生む。[DAFx-19](https://www.dafx.de/paper-archive/2019/DAFx2019_paper_4.pdf)

48 kHzの20 kHzにおける、既存経路に対する線形域の追加変化：

| 倍率 | 半サンプルのホスト換算 | 追加減衰 |
| --- | ---: | ---: |
| x1 | 0.5 sample | 約−11.74 dB |
| x2 | 0.25 sample | 約−2.01 dB |
| x4 | 0.125 sample | 約−0.47 dB |

既存の申告遅延68サンプルへそのまま追加すると、小数サンプル分が残る。VST3の`getLatencySamples`は整数であるため、実装時には遅延方針を決める必要がある。

小さい構成の候補として、共有間引き直前へ2点平均を追加し、さらにR−1内部サンプルの純遅延を置く案を計算した。ADAAの0.5＋平均の0.5＋純遅延R−1で、追加遅延がホストの1サンプルに揃う。None／通常x1側にもホスト1サンプルの純遅延を加えれば、申告値を69サンプルへ統一できる。一方、線形域の減衰はcos²となり、x4・20 kHzでは約−0.95 dBになる。

追加の平均は全Voice加算後に共有できる。この整合案を含めた合計2,448条件も測定し、x4・約10 kHz・+48 dBのエイリアスはSoft −47.27、Hard −47.24 dBcとなった。これは1次ADAAへ線形平均を足した案であり、2次ADAAではない。

![線形域の変化](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/adaa-linear-response.png)

![遅延整合案のエイリアス](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/adaa-alignment-alias.png)

2次ADAAも候補にはなるが、Softの高次原始関数にはdilogarithmなどの扱いが必要になる。[Faust公式資料](https://faustlibraries.grame.fr/libs/aanl/)もtanhの高次処理の複雑さを説明している。まず1次ADAAと低倍率オーバーサンプリングの組み合わせを評価する方針が適切。

## CPU計測

48 kHz、32 Voice、Unison 7、Saw、Detune=25 cent、Width=100%、Phase=Zero、LP2、Cutoff=+1200 cent、Q=1、Gain=12 dB、Mix=100%。音量AHDSRはA/H/D/R=0、S=1、MIDI 48から32音を持続発音。

Core i9-14900KのCPU 0固定、Linux、Rust 1.99.1、`opt-level=3`。各方式を別の実行ファイルにコンパイルし、2000サンプルのウォームアップ後、24000サンプル×5回の中央値。実行順を交互にして3巡し、その中央値を掲載。値はSynthesizer全体のµs／ステレオ出力サンプル。

| 方式 | 倍率 | 従来 | 1次ADAA | 差 |
| --- | --- | ---: | ---: | ---: |
| Soft | x1 | 2.929 | 2.475 | -15.5% |
| Soft | x2 | 4.183 | 3.988 | -4.7% |
| Soft | x4 | 5.093 | 5.239 | +2.9% |
| Hard | x1 | 2.148 | 1.941 | -9.6% |
| Hard | x2 | 3.132 | 3.032 | -3.2% |
| Hard | x4 | 3.337 | 3.403 | +2.0% |

x4の増加率は固定設定でSoft約2.9%、Hard約2.0%。20 ms周期でDetune／Q／Gain／Mixを変更した条件ではSoft約1.6%、Hard約7.1%。低倍率の一部では計測値が短縮したが、コンパイル結果・分岐や入力の条件に依存するため、ADAAが常に高速になるとは解釈しない。このCPU表は1次ADAAとDry整合までの実験用経路を測定したもの。69サンプル整合案の共有平均は別の音声特性実験で評価した。

## 数値検証

一定値、ゼロ付近、±1の境界、強飽和、最大±1,000,000、正負の急な切替を含む192組を60桁の原始関数参照と比較した。最大絶対誤差はSoft 1.71×10⁻¹²未満、Hard 1.12×10⁻¹⁶未満。

左右で異なる正弦波、Gainの0〜48 dBランプ／段差、Mix 0〜100%を組み合わせた512サンプルでも参照積分と比較し、最大誤差はSoft 3.92×10⁻¹³未満、Hard 1.12×10⁻¹⁶未満。全出力は有限だった。

非クリップHardでMix=0／0.5／1の線形応答を検算した。予測したcos／cos²からの最大振幅誤差は2.31×10⁻⁶ dB未満、追加遅延の誤差は7.30×10⁻⁸ホストサンプル未満。

## データ

- [遅延整合案を含む全条件（method=0:従来、1:1次ADAA、2:1次ADAA＋整合）](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/alias.csv)
- [CPU測定](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/performance.csv)
- [線形応答・Dry/Wet整合](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/linear-response.csv)
- [数値検算](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/validation.json)
- [Gain／Mix変化の検算](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/dynamic-validation.json)

## Dryを変化させない接続案

Dryをディストーション直前のホストレートで分岐し、補間FIR・ADAA・平均フィルタ・間引きFIRを通さず、整数サンプルの純遅延だけを適用する。Wet側へADAAと遅延整合処理をまとめ、両方がホストレートへ揃った後でMixする。

- Dry: フィルタ出力 → 69ホストサンプルの純遅延。
- Wet: フィルタ出力 → 補間 → Gain／ADAA → 全Voice加算 → 前述の遅延整合 → 共有LPF／間引き。公称遅延69ホストサンプル。
- 出力: `(1−Mix)×Dry + Mix×Wet`。

全Voice共通のMixであるため、DryとWetそれぞれを加算してからホストレートで混合できる。Mixオートメーションもこの最終位置へ定義し直す設計になる。

この構成のDryは振幅・波形を保ち、純遅延による時間移動だけを受ける。Mix=0なら元のサンプル列をそのまま再現する。Mixを上げたときの変化はWetとの混合によるものであり、Wet側の高域減衰を消す方式ではない。

検証用の独立Dry分岐と既存のADAA＋遅延整合実験経路を接続し、48 kHz・約1／10／20 kHz、x1／x2／x4、Mix=0／50／100%の27条件を確認した。非クリップHard・Gain=0 dBで、Mix=0の全条件は69サンプル遅延した原音とサンプル単位で一致した。

x4・約20 kHzでは、Dry単独は0.000 dB、Mix=50%は−0.461 dB、Wet単独は−0.949 dB。線形域の69サンプル純遅延からの残留位相差は数値丸めの範囲だった。

[独立Dry分岐の測定CSV](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa-2026-11-01/independent-dry.csv)
