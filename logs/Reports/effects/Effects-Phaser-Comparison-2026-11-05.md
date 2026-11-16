# Phaserの選択に使う比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Phaser](Effects-Phaser-2026-11-05)

[Phaser索引](Effects-Phaser-2026-11-05) · [方式](Effects-Phaser-Methods-2026-11-05) · [音響実験](Effects-Phaser-Experiments-2026-11-05)

冒頭表の固定処理時間は、EQPH01-C3S（3秒burn-in）の独立確認値を示す。初回の数値と比較族は後段に保持する。 各節のEQPH番号だけの表記は初回の実時間burn-in10 ms以上、末尾-C3Sは3秒以上の独立確認を表す。

| 選択肢 | 今回の結果から見える性質 | 判断時に分けること |
|---|---|---|
| 一次DF1 | 小さい式、固定6段14.889 ns/frame | 係数変化時にエネルギーを増減させ得る。 |
| 一次Transposed | 固定6段13.716 ns/frame、1状態/段 | 固定時の等価性はDF1と同じ時変応答を保証しない。 |
| 一次TPT | 回路状態に対応する積分器形式、19.830 ns/frame | 正規化Latticeのような任意係数のエネルギー保存とは異なる。 |
| 正規化Lattice | 固定6段13.710 ns/frame、直交状態更新 | エネルギー保存を保つ設計。係数生成には平方根も必要。 |
| 二次オールパス | Qを独立に変えられる。3段10.152 ns/frame | 一次6段と同じノッチ数でも音響特性は異なる。 |

## EQPH01: 係数生成を含むCPU比較

48 kHz、stereo、256frame、4秒分の入力、準備2秒、実時間burn-in10 ms以上。Intel i9-14900K CPU0、Rust1.99.1、generic x86-64。10ブロック内で全36条件を無作為化、5秒cooldown、seed511051。グラフは平均±標本SD。事前登録35比較に対応t検定とHolm補正を用いた。

| 形式 | 固定6段 | 6段LFO/毎sample係数設計 | 6段LFO/64sample保持 | 12段LFO/帰還0.7 |
|---|---:|---:|---:|---:|
| DF1 | 14.404 ns | 110.305 ns | 16.207 ns | 211.964 ns |
| Transposed | 13.361 ns | 110.149 ns | 14.954 ns | 211.202 ns |
| TPT | 19.545 ns | 119.719 ns | 21.170 ns | 230.734 ns |
| Lattice | 13.264 ns | 122.978 ns | 15.428 ns | 233.727 ns |
| 二次（3/6段） | 9.767 ns | 101.865 ns | 11.438 ns | 205.955 ns |

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-performance.png|alt=Phaserの処理負荷]]

LFOは0.5 Hz、80〜4000 Hz、左右90度差、各段を2octへ分散、Mix0.5。二次形式は半分の段数・Q1とする。係数の周波数変換を計時に含み、LFO波形の生成は事前計算した。試作のsetterは段の周波数配置も更新ごとに換算するため、その共通費用も含む。

固定6段でLatticeはDF1より−1.1395 ns、p Holm=3.00e−5。毎sample係数設計では+12.6724 ns、p Holm=3.68e−11に変わる。フィルタ本体と係数更新は別の負荷である。64sample保持は軽いが音響差を伴うため、補間の方式も含めて選ぶ必要がある。

全形式とも試作では最大12段分を予約し、stereo処理器の所有メモリは928 B。これは形式ごとの理論最小量ではない。追加アルゴリズム遅延は0サンプルで、帰還ループの1サンプルとオールパスの周波数依存群遅延を別に評価する。bypass平均3.117 ns/frameは差し引いていない。

[全条件の統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-statistics.md.txt) · [生値・実行順・環境JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-performance.json) · [事前登録plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/EQPH01-plan.json)

## EQPH01-C3S: 3秒burn-inによる独立確認

初回と同じbinary、36条件、35比較を固定し、各実行のburn-inを実時間3000 ms以上にした。10ブロック、5秒cooldown、seed202611056108。初回データを保持した別実験で、今回の族内の対応差を検定する。

| 形式 | 固定6段 | 6段LFO/毎sample係数設計 | 6段LFO/64sample保持 | 12段LFO/帰還0.7 |
|---|---:|---:|---:|---:|
| DF1 | 14.889 ns | 110.348 ns | 16.461 ns | 212.154 ns |
| Transposed | 13.716 ns | 110.422 ns | 15.129 ns | 211.284 ns |
| TPT | 19.830 ns | 117.518 ns | 21.602 ns | 230.710 ns |
| Lattice | 13.710 ns | 123.136 ns | 15.447 ns | 234.041 ns |
| 二次（3/6段） | 10.152 ns | 102.064 ns | 11.744 ns | 205.868 ns |

Phaserの全事前比較で、初回と同じ短縮/増加/差未検出の分類になった。固定6段Lattice−DF1は−1.1789 ns（95%CI [−1.3468,−1.0109]、p Holm=6.88e−7）、毎sample係数設計では+12.7879 ns（95%CI [12.3250,13.2508]、p Holm=7.28e−12）。固定処理と係数生成を分けて選ぶという結果を確認した。異なる時刻の初回と今回の平均差を、burn-inだけの効果とは解釈しない。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/EQPH01-C3S-confirmation.png|alt=初回と独立確認の全比較]]

横軸は各実験の対応時間差/reference平均。±10%以内は線形、それより外は対数とする。塗りつぶしは各族内のHolm補正後p<0.05、区間は対応差の95%CIを同じreference平均で割った値である。

[今回の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-C3S-statistics.md.txt) · [全生値・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-C3S-performance.json) · [事前登録plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-C3S-plan.json) · [初回との照合JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-C3S-comparison.json)

## EQPH02: 制御補間・帰還・二次Schur

共通条件は48 kHz、stereo、256frame、4秒分、準備2秒、10ブロック、5秒cooldown。seed511052で全33条件をブロック内無作為化し、事前登録23比較へHolm補正した。前回と同じCPU・コンパイル条件で、各比較は今回の同一ブロック内の対応差から求めた。

| 6段Lattice・LFO0.5 Hz・帰還0.7 | 平均ns/frame | 毎sample設計に対するRMS差 |
|---|---:|---:|
| 毎sample係数設計 | 122.954 | 参照 |
| 64sample保持 | 15.193 | −30.45 dB |
| 64sample a,b線形補間 | 15.693 | −91.57 dB |
| 64sample a補間＋b正規化 | 17.820 | −90.55 dB |

RMS差は[PH04](Effects-Phaser-Experiments-2026-11-05#ph04-係数の保持と補間)の正弦波試験、処理時間は複合音＋雑音の共通性能入力である。LFOの端点が既知の場合、単なる保持より係数補間の音響差が小さかった。正規化を保つ平方根計算は線形補間に対して+2.1268 ns、95%CIと全統計は下表資料に示す。LFO3 Hzでは線形補間の差が−60.43 dBへ増えるため、この精度を速度に依存しない保証とはしない。補間器は端点と増分を保持し、所有メモリ1696 B。通常Latticeの928 Bに対して768 B増える。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-control-performance.png|alt=制御補間と二次APの処理時間]]

二次APは同じ固定伝達関数・同じ段数同士で比較した。Q1・3段固定でTDF2=9.816 ns、Schur=9.506 ns（差−0.3095 ns、p Holm=0.000811）。3段の毎sample LFOでは101.803→80.171 ns、6段・帰還0.7では205.955→160.164 nsとなり、いずれも有意に短縮した。Schurの係数生成は対称性から`k1=−cos(w)`、`b1=sin(w)`を使用する独立構成である。試作の所有メモリはTDF2=928 B、Schur=1296 B。時変のエネルギー保存という性質は[PH06](Effects-Phaser-Experiments-2026-11-05#ph06-qを持つ二次apの状態形式)で別に照合した。

帰還の代数解は音響特性を変える選択であり、単なる高速化ではない。Lattice固定6段・中心1 kHzでは1サンプル帰還13.267→代数解17.506 ns、TPTでは19.609→23.031 ns。連続LFOでも代数解の追加費用が観測された。全方式は外部の追加遅延0サンプルで、帰還内部の遅延と位相による群遅延を区別する。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/phaser-feedback-performance.png|alt=帰還構造の処理時間]]

[全33条件・23検定の統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH02-statistics.md.txt) · [全生値・実行順JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH02-performance.json) · [事前登録plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/EQPH02-plan.json)

## EQPH02-C3S: 制御補間・帰還・二次Schurの独立確認

初回と同じ33条件・23比較・バイナリを使い、実時間burn-inを3000 ms以上とした。10ブロック、5秒cooldown、seed202611056109。全23比較のうち22比較で、初回と同じ短縮／増加／差未検出の分類になった。初回との平均差をburn-inだけの因果効果とは扱わない。

| 6段Lattice・LFO0.5 Hz・帰還0.7 | 確認の平均ns/frame |
|---|---:|
| 毎sample係数設計 | 123.316 |
| 64sample保持 | 15.879 |
| 64sample a,b線形補間 | 16.056 |
| 64sample a補間＋b正規化 | 18.499 |

正規化版−線形補間は+2.4427 ns（95%CI [2.1362,2.7493]、p Holm=9.06e−8）。代数解による帰還は、中心1 kHz・固定6段Latticeで13.749→17.838 ns、TPTで19.879→23.352 nsとなり、初回と同様に追加費用を検出した。これらは音響応答の異なる選択である。

二次AP・固定3段のSchur−TDF2は−0.0444 ns（95%CI [−0.6067,0.5180]、p Holm=0.862）で、初回の小さい短縮から今回の差未検出へ変わった。Schurの全観測を保持し、平均10.185 ns・SD0.710 ns・中央値9.934 ns・最大12.180 nsである。固定時の小さい速度差を一貫した優位とはしない。一方、毎sample LFOの3段は101.751→80.124 ns、6段・帰還0.7は206.003→160.435 nsとなり、係数生成を含む大きい短縮は再確認できた。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/EQPH02-C3S-confirmation.png|alt=EQPH02の初回と独立確認]]

各点は、その実験の対応時間差/reference平均。区間は対応差の95%CIを同じreference平均で割った値で、塗りつぶしは各族内Holm補正後p<0.05を表す。

[確認の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH02-C3S-statistics.md.txt) · [全生値・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH02-C3S-performance.json) · [確認plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH02-C3S-plan.json) · [初回との照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH02-C3S-comparison.json)

## EQPH05: 状態精度と小さい出力作業領域

係数設計をf64、入力変換を準備段階に固定し、f32/f64のサンプル・係数・状態演算を比較した。48 kHz、4秒分、32/256frame出力再利用、FTZ/DAZ有効。全26条件を10ブロックで無作為化、5秒cooldown、seed511055、26事前比較へHolm補正した。

| 形式 | f64/32frame | f32/32frame | f64/256frame | f32/256frame | 所有メモリf64/f32 |
|---|---:|---:|---:|---:|---:|
| Lattice固定6段 | 9.933 ns | 9.276 ns | 9.796 ns | 9.259 ns | 712/368 B |
| Lattice補間6段 | 10.592 ns | 10.506 ns | 11.092 ns | 10.514 ns | 712/368 B |
| Schur固定3段 | 5.728 ns | 6.040 ns | 5.655 ns | 6.030 ns | 192/96 B |

256frameで固定Latticeのf32は−0.537 ns（p Holm=1.16e−9）、Schurは+0.375 ns（p Holm=1.54e−8）。同じ精度変更が全形式を同じ方向へ動かすわけではない。補間Latticeのf64/256frameは1つの大きい観測値16.294 nsも保持し、平均11.092・SD1.828・中央値10.519 nsとなった。f32との差−0.578 nsのp Holm=1であり、平均だけから短縮を断定しない。固定Latticeも補間用領域を予約した同じ型であるため、表のメモリは理論最小値ではない。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/mixed-precision-performance.png|alt=精度と作業領域のCPU比較]]

同じf64補間Lattice・256frame呼出しで、全4秒出力配列13.786 nsから256frame再利用11.092 nsへ短縮した（差−2.694 ns、p Holm=0.0146）。外部出力領域3,072,000 Bと4,096 Bの対照であり、DSP状態を初期化する比較ではない。再利用版のchecksum・peak・RMSは最後のblockだけを診断し、全4秒の指標とは区別する。音響精度は[PH08](Effects-Phaser-Experiments-2026-11-05#ph08-係数設計f64状態と演算f32)の全出力比較で別に確認した。

[全統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-statistics.md.txt) · [生値と診断範囲](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-performance.json) · [事前登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/EQPH05-plan.json)

## EQPH05-C3S: 精度と出力領域の独立確認

初回と同じ26条件・26比較・バイナリを、burn-in実時間3000 ms以上、10ブロック、5秒cooldown、seed202611056112で測定した。全26比較の短縮／増加／差未検出の分類は維持された。

| 形式 | f64/32frame | f32/32frame | f64/256frame | f32/256frame |
|---|---:|---:|---:|---:|
| Lattice固定6段 | 9.958 ns | 9.308 ns | 9.774 ns | 9.225 ns |
| Lattice補間6段 | 10.550 ns | 10.539 ns | 10.557 ns | 10.503 ns |
| Schur固定3段 | 5.745 ns | 6.045 ns | 5.674 ns | 6.000 ns |

256frameのf32−f64は固定Latticeで−0.5489 ns（95%CI [−0.5715,−0.5264]、p Holm=2.37e−11）、Schurで+0.3262 ns（p Holm=3.85e−7）。補間Latticeは−0.0538 ns（95%CI [−0.1570,0.0494]、p Holm=0.806）で、初回に大きい観測値があった比較も今回の差未検出と整合した。初回の観測を除去したり、二つの実験を混ぜて平均したりはしない。

同じf64補間Latticeでは全区間出力13.806 ns→256frame再利用10.557 ns、差−3.2484 ns（95%CI [−3.4294,−3.0673]、p Holm=3.50e−10）。型を小さくしたことと、出力領域を再利用したことの費用を区別する。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/EQPH05-C3S-confirmation.png|alt=EQPH05の初回と独立確認]]

[確認の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-C3S-statistics.md.txt) · [全生値・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-C3S-performance.json) · [確認plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-C3S-plan.json) · [初回との照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-C3S-comparison.json)
