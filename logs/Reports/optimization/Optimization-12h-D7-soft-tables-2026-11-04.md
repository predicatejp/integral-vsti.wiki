# Distortion: Softテーブルの次数・間隔・飽和範囲

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

Soft ADAA2の表参照は、各点の第2原始関数F2を計算するために4次多項式を評価する。表を小さくする案と、多項式の次数を下げる案を比較した。次数を下げるとSoftの実シンセサイザー3ケースで約1〜2.3%短縮した。一方、小さな表へ変えるだけでは、オートメーション中に有意な速度低下が生じた。

[[logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/timing.png|alt=表方式ごとの処理時間]]

## 解く課題と比較方式

基準は`27ecc45`。既存方式は幅1/64、範囲0〜16のHermite形式で、F2を4次、F1をその微分、クリップ波形をさらに微分した2次式として評価する。既存と比較した候補は次の3つ。

| 方式 | 範囲 | 間隔 | F2の次数 | 係数表のサイズ |
|---|---:|---:|---:|---:|
| 既存Hermite | 0〜16 | 1/64 | 4 | 40 KiB |
| Linear 1/128 | 0〜8 | 1/128 | 3 | 32 KiB |
| Linear 1/256 | 0〜8 | 1/256 | 3 | 64 KiB |
| Hermite 1/32 | 0〜8 | 1/32 | 4 | 10 KiB |

サイズは実行時に参照する係数表の大きさ。Linearではtanhの標本を直線で結び、それを2回積分してF2の3次係数を生成する。同じ区間幅`h`、正規化位置`t∈[0,1]`、両端値`yᵢ,yᵢ₊₁`に対して、

`F2(t) = Gᵢ + h·Fᵢ·t + (h²·yᵢ/2)·t² + [h²·(yᵢ₊₁−yᵢ)/6]·t³`

とする。F1とF2を連続に接続するため、区間末尾の積分値を次の区間の定数へ渡す。ADAA履歴やStateは増やさない。範囲8以降は値1へ飽和させ、積分を2次式で継続する。

## 精度

32Voiceを同音高・同位相で鳴らし、Masterを+12dBとした。低音・中音・高音、Drive、Q=10、Gain=48dBを含む6条件を44.1/48/96kHzで6秒ずつ比較した。誤差は元の波形との絶対差であり、音量や時刻を合わせる補正をしない。

[[logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/accuracy.png|alt=同位相32Voiceの誤差]]

| 方式 | 18条件の最大絶対差 | dBFS |
|---|---:|---:|
| Linear 1/128 | 0.0007480044 | −62.52 |
| Linear 1/256 | 0.0001869476 | −74.57 |
| Hermite 1/32 | 0.0000606594 | −84.34 |

Linear 1/128は目標0.001に対して余裕が小さいため、採用候補は間隔を半分にしたLinear 1/256とする。表の容量だけを増やし、計算次数は同じまま、最大差をほぼ1/4にできた。

線形補間の波形誤差は、`max|tanh''|·h²/8 = (4/(3√3))·h²/8`で抑えられる。h=1/256では約1.469e−6となる。ADAA2は非負の三角形重みの積分であり、厳密演算では波形近似の最大誤差を増幅しない。32VoiceとMaster +12dBでは、その上限を`32×10^(12/20)`倍する。既存Hermite側の近似誤差の保守的上限も足すと約0.000212になる。この評価は差商の浮動小数点丸めとは分けて扱う。

Hermite側の上限は、区間両端で一致し、区間積分も一致する2次近似から求めた。誤差は両端と少なくとも1つの内部点で0となる。`max|tanh'''|≤2`と3点補間の剰余から`4h³/81`を上限にでき、既存h=1/64で約1.884e−7になる。これは実測値より大きい保守的な評価である。

Linear 1/128とHermite 1/32は500万組の3点入力も走査し、基準との差はそれぞれ最大5.87e−6、4.76e−7だった。同位相多声音声の試験は、この小さな単体差が加算で増える条件を対象にしている。

## 処理時間

CPU0、48kHz、256sample、4秒分生成。10ブロック、各実行前10ms以上burn-in、ブロック間5秒cooldown、ケースと前後をブロック内で無作為化した。対応のある両側t検定、各比較内4ケースでHolm補正α=0.05。図の区間は個別の対応差の95%信頼区間であり、多重比較補正後の区間ではない。

| 方式 | ケース | 前 ns/sample | 後 ns/sample | 時間差 | Holm p |
|---|---|---:|---:|---:|---:|
| Linear 1/128 | soft-bass | 87.1898 | 85.3104 | -2.156% | 0.02976 |
| Linear 1/128 | auto-drive | 602.4538 | 588.6685 | -2.288% | 2.617e-09 |
| Linear 1/128 | auto-mix | 602.7401 | 588.6230 | -2.342% | 2.168e-09 |
| Linear 1/128 | hard-lead | 71.9588 | 71.9498 | -0.012% | 0.9271 |
| Linear 1/256 | soft-bass | 86.7839 | 85.9316 | -0.982% | 2.079e-05 |
| Linear 1/256 | auto-drive | 605.1873 | 592.5797 | -2.083% | 2.079e-05 |
| Linear 1/256 | auto-mix | 606.1238 | 592.0472 | -2.322% | 8.926e-08 |
| Linear 1/256 | hard-lead | 72.5744 | 72.6381 | +0.088% | 0.6405 |
| Hermite 1/32 | soft-bass | 86.3637 | 85.2812 | -1.253% | 1.64e-05 |
| Hermite 1/32 | auto-drive | 603.2475 | 607.2343 | +0.661% | 0.0004887 |
| Hermite 1/32 | auto-mix | 602.7408 | 607.4521 | +0.782% | 0.0003718 |
| Hermite 1/32 | hard-lead | 71.8151 | 72.0328 | +0.303% | 0.1199 |
Linearはどちらの間隔でも3つのSoftケースが有意に短縮し、Hard対照では差を検出しなかった。Hermite 1/32はbassが1.25%短縮したが、auto-driveとauto-mixが0.66〜0.78%増加した。表の縮小だけを目的とする変更は採用しない。

## 入力分布による違い

ソースの一時コピーだけへカウンタを挿入し、6秒間の実行経路を集計した。カウンタ入りプログラムの時間は性能評価に使用しない。

[[logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/paths.png|alt=実行経路の内訳]]

soft-bassでは、3点が同じ表セルに収まる直接多項式の割合が既存38.05%、Hermite 1/32で59.21%、Linear 1/256で6.62%だった。粗い表はこの経路を増やすが、通常のステレオ入力では一般差商が88〜99%以上を占める。表のセル判定だけを高速化しても全条件には効かない。

Gain=36dBのステレオ条件では、3点すべてが飽和域に入って即時に±1を返す割合が、範囲16で約22%、範囲8で約51%となった。通常の標準3条件ではこの飽和経路は0%だった。表の範囲短縮の効果は高Gainで別に測る必要がある。

## 飽和範囲8だけを変更する比較

多項式の次数と間隔1/64を保ったまま、飽和境界だけを16から8へ変更した。Saw、Unison3、Detune9、Width60、LP2、Q=0.8、Mix100を使用し、実発音4/8音とGain9/24/36/48dBの8条件を事前に固定した。測定は同じ10ブロック・Holm補正とした。

[[logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/range8-drive.png|alt=飽和境界だけの効果]]

Gain9/24dBでは有意差を検出しなかった。36dBで4音2.87%、8音2.01%、48dBで4音3.33%、8音3.35%短縮した。表の多項式を変更しなくても、残りのtanhとの差が2.26e−7未満になる8以降を飽和式で処理すると、高Gainの負荷を減らせる。

## 再現資料

- 変更差分: [Linear 1/128](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/linear.patch)、[Linear 1/256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/linear-fine.patch)、[Hermite 1/32](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/hermite-coarse.patch)、[飽和範囲8](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/range8.patch)。基準`27ecc45`に適用する。
- 性能全値: [Linear 1/128](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/linear-paired.json)、[Linear 1/256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/linear-fine-paired.json)、[Hermite 1/32](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/hermite-coarse-paired.json)、[Gain別](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/range8-drive-paired.json)。各JSONにソース・バイナリのSHA256、全ブロックの順序、統計量を保存した。
- 同位相音声: [試験コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/coherent-main.rs)、[Linear 1/128](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/linear-coherent-audio.json)、[Linear 1/256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/linear-fine-coherent-audio.json)、[Hermite 1/32](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/hermite-coarse-coherent-audio.json)。共通音声比較プログラムのmainとして利用する。
- 数値走査: [再現スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/reproduce-accuracy.py)、[Rustコード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/soft-accuracy.rs)、[Linear結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/linear-accuracy.log)、[Hermite結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/hermite-coarse-accuracy.log)。2ファイルを保存し`python3 reproduce-accuracy.py BEFORE AFTER`で実行する。
- 経路集計: [スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/profile-paths.py)を`--tree REPOSITORY --harness benchmarks/standard.rs --output profile.json`で実行する。`span_lt_*`は上限を示す互いに重ならない階級であり、累積件数ではない。[既存](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/profile-baseline.json)、[粗いHermite](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/profile-hermite-coarse.json)、[細いLinear](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/profile-linear-fine.json)と、[ステレオ用ハーネス差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/stereo-harness.patch)、[Gain比較用ハーネス差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/drive-harness.patch)を保存した。

細いLinearと、[一般差商の通分](Optimization-12h-D6-division-simd-2026-11-04)を組み合わせた全体比較を次の採用判断に用いる。

図は[plot.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D7-soft-tables/assets/distortion-soft-tables/plot.py)を同じ資料ディレクトリで実行すると再生成できる（NumPy・Matplotlib）。
