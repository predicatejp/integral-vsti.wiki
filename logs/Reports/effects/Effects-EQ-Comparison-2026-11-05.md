# EQの選択に使う比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [EQ](Effects-EQ-2026-11-05)

[EQ索引](Effects-EQ-2026-11-05) · [方式](Effects-EQ-Methods-2026-11-05) · [音響実験](Effects-EQ-Experiments-2026-11-05)

冒頭表の固定処理時間は、EQPH01-C3S（3秒burn-in）の独立確認値を示す。初回の数値と比較族は後段に保持する。 各節のEQPH番号だけの表記は初回の実時間burn-in10 ms以上、末尾-C3Sは3秒以上の独立確認を表す。

| 選択肢 | 適する判断軸 | 今回明らかになった交換条件 |
|---|---|---|
| f64 DF1 | 入出力履歴が明瞭な小さいIIR | 固定3段9.688 ns/frame。DCのBell操作では過渡がほぼ出なかった。任意時変の安定性は別問題。 |
| f64 TDF2 | 状態の少なさと固定設定の処理費用 | 固定3段8.004 ns/frame。DF1より17.38%短縮。ただしBell操作でDCにも過渡が出た。 |
| f64 TPT SVF混合 | 連続操作・内部状態の性質・低域精度 | 固定3段10.197 ns/frame。DF1より5.26%増。操作時とf32低域精度の面では有利な結果。 |
| 線形位相FIR | 周波数によらない群遅延 | タップ数と遅延が必要。4097タップでも80 Hz/Q8の狭帯域形状には大きな誤差が残った。 |
| Nyquistゲイン指定IIR | 高域のBell形状をアナログ原型へ近づける | 位相線形化とは別の設計軸。同じ数値のQと同じ物理帯域幅を区別して比較する。 |

## EQPH01: CPUと所有メモリ

Intel Core i9-14900KのCPU0、Rust 1.99.1、generic x86-64、`opt-level=3`・`panic=abort`・`codegen-units=16`。48 kHz、stereo、256 frame、4秒分の音声を処理した。入力・出力は事前確保し、準備2秒、本測定前の実時間burn-inは10 ms以上。全36条件をブロック内で無作為に並べた10ブロック、ブロック間5秒、seed511051。図は平均±標本SD、検定は対応t検定と事前登録35比較全体のHolm補正。

| 形式 | 固定3段 | 固定6段 | 1 Bellを毎sample更新 | 係数64sample保持 | 3段の所有メモリ |
|---|---:|---:|---:|---:|---:|
| DF1 | 9.398 ns | 13.878 ns | 25.207 ns | 9.785 ns | 488 B |
| TDF2 | 7.631 ns | 12.354 ns | 25.576 ns | 8.283 ns | 392 B |
| SVF | 9.939 ns | 17.621 ns | 25.768 ns | 10.483 ns | 440 B |

更新時には周波数・ゲインからの係数計算を含む。LFO自体の生成は事前計算とした。64sample保持は同じ時間応答を保つ最適化ではない。IIR3形式の追加アルゴリズム遅延は0サンプル。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-performance.png|alt=EQの処理負荷]]

対称直接畳み込みFIRは257/1025/4097タップで97.676/361.116/1451.867 ns/frame、所有メモリ9344/36992/147584 B。これはFFT畳み込みの費用ではなく、対称FIRを直接計算した試作の費用である。bypassの平均は3.117 ns/frameで、各測定値から差し引いていない。

固定3段のTDF2対DF1は−1.7677 ns、対応差95%CI [−1.9482,−1.5872]、p Holm=5.52e−8。SVF対DF1は+0.5407 ns、p Holm=0.00410。毎sample更新のTDF2では1つの大きい観測値も保持され、中央値24.431 nsに対し平均25.576 nsとなった。DF1との差のp Holm=0.765であり、同等性を示す結果ではない。

[全条件の統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-statistics.md.txt) · [生値・実行順・環境JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-performance.json) · [事前登録plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/EQPH01-plan.json)

## EQPH01-C3S: 3秒burn-inによる独立確認

同じbinaryのSHA256、36条件、35比較を維持し、各実行の実時間burn-inを3000 ms以上にした。10ブロック、5秒cooldown、seed202611056108。初回と今回の時刻は異なるため、その平均の差をburn-inだけの因果効果とは扱わない。各実験内の対応差を、それぞれ独立に検定する。

| 形式 | 固定3段 | 固定6段 | 1 Bellを毎sample更新 | 係数64sample保持 |
|---|---:|---:|---:|---:|
| DF1 | 9.688 ns | 14.272 ns | 25.735 ns | 10.200 ns |
| TDF2 | 8.004 ns | 12.738 ns | 24.724 ns | 8.436 ns |
| SVF | 10.197 ns | 17.931 ns | 26.122 ns | 10.760 ns |

固定3段のTDF2−DF1は−1.6840 ns（95%CI [−1.8602,−1.5078]、p Holm=5.01e−8）、SVF−DF1は+0.5095 ns（p Holm=0.000180）。固定形式の順位と短縮方向は維持された。毎sample更新のTDF2−DF1は−1.0109 ns（95%CI [−1.2864,−0.7355]、p Holm=9.86e−5）となり、初回の差未検出から今回の短縮検出へ変わった。初回の大きい観測値も保持し、この1比較だけが35比較全体で有意性の分類を変えた。

対称直接FIR257/1025/4097は97.466/360.774/1451.673 ns/frame、bypassは3.496 ns/frame。初回と同じ比較族で、処理時間と音響特性の交換条件を確認する結果となった。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/EQPH01-C3S-confirmation.png|alt=初回と独立確認の全比較]]

図は各実験の対応差と95%CIを、その実験のreference平均で割った値。±10%以内は線形、それより外は対数の横軸とし、FIRの大きい差と小さい実装差を同時に示す。塗りつぶしは各族内のHolm補正後p<0.05、白抜きは差未検出を表す。

[今回の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-C3S-statistics.md.txt) · [全生値・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-C3S-performance.json) · [事前登録plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-C3S-plan.json) · [初回との照合JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH01-C3S-comparison.json)

## EQPH03: 同一IRの直接和とFFT分割

48 kHz、stereo、256frame、4秒分、準備2秒、10ブロック、5秒cooldown、seed511053。全15条件を無作為化し、14比較にHolm補正を適用した。単位は平均ns/stereo-frame。IRの設計と初回FFTは準備段階、入力FFT・履歴・複素積・逆FFT・出力への加算は計時内である。

| 計算法 | 257 | 1025 | 4097 | 本試作の追加信号遅延 |
|---|---:|---:|---:|---:|
| 対称直接和 | 96.036 | 364.446 | 1456.726 | 0 samples |
| 均等分割64 | 46.729 | 65.820 | 137.348 | 64 samples |
| 均等分割256 | 49.968 | 54.147 | 71.754 | 256 samples |
| Hybrid64 | 70.103 | 89.794 | 160.513 | 0 samples |
| Two-level64 | — | 127.038 | 135.825 | 0 samples |

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-fir-convolution-performance.png|alt=FIRの計算法とCPU・メモリ]]

全FFT条件で対称直接和より処理時間が短く、Holm補正後も有意だった。4097tap・分割256では−1384.972 ns、95%CIと全生値は資料へ保存した。分割256と64の比較では、257tapは256の方が+3.240 ns、4097tapは−65.594 nsとなる。小さいIRと大きいIRで同じ分割を最適と決めつけられない。Two-levelの1025tapは単一Hybridより平均が大きく、階層追加の費用が上回る例になった。この2方式間の直接の検定は事前比較族に登録していないため、平均の観察として扱う。

本試作は前partitionの出力を逐次返すため、4097tap・分割256の群遅延は2048+256=2304サンプル（48 ms）、Hybridでは2048サンプル（42.667 ms）となる。2048はFIRの応答中心で、先頭の非0出力までの待ち時間とは異なる。ホストのB点が揃い、BがPの倍数で境界が整合し、対応出力を同じcallback内で計算・返却する構成では追加Pは必須ではない。[方式説明](Effects-EQ-Methods-2026-11-05)に時間関係を示した。

すべて同じ係数を使うので振幅特性やFIRの近似誤差は変わらない。実装の照合ではblock1/127/256/511で直接和との差が最大9.01e−14未満。分割方式は本試作の整数遅延を整合して比較した。

[全統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH03-statistics.md.txt) · [全生値・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH03-performance.json) · [事前登録plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/EQPH03-plan.json) · [直接和との照合ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-fir-convolution-tests.log)

### EQPH03-C3S: 3秒burn-inの独立確認

同じbinary・15条件・14比較を、実時間burn-in3000 ms以上、10ブロック、5秒cooldown、seed202611056110で確認した。初回と確認はそれぞれ独立した測定で、下表は確認実験の平均ns/stereo-frameを示す。

| 計算法 | 257 taps | 1025 taps | 4097 taps |
| --- | ---: | ---: | ---: |
| 対称直接和 | 96.188 | 365.513 | 1455.272 |
| 均等分割64 | 48.485 | 65.949 | 138.179 |
| 均等分割256 | 50.343 | 54.695 | 72.220 |
| Hybrid64 | 70.258 | 89.813 | 160.774 |
| Two-level64 | — | 127.804 | 136.491 |

14比較すべてで初回の有意差分類を維持した。4097tap・分割256の直接和に対する差は−1383.052 ns（個別95%CI [−1383.976,−1382.128]、p Holm=1.22e−27）。分割256−64は257tapで+1.858 ns（[+0.146,+3.571]、p Holm=0.0365）、4097tapで−65.959 ns（[−67.678,−64.240]、p Holm=7.25e−14）だった。257tap・分割64の標本SDは2.332 nsで、全試行を保持している。CIは各対応差の未補正95%区間、Holmは今回の14比較全体に適用する。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/EQPH03-C3S-confirmation.png|alt=FIR計算法の初回と3秒burn-in確認]]

[今回の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH03-C3S-statistics.md.txt) · [全生値・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH03-C3S-performance.json) · [事前登録plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH03-C3S-plan.json) · [初回との照合JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH03-C3S-comparison.json)

## EQPH04: 既知LFOの係数補間

48 kHz、stereo、256frame、4秒分、準備2秒。19条件を10ブロック内で無作為化し、5秒cooldown、seed511054、事前登録18比較にHolm補正を適用した。3段EQの中央Bellを250〜4000 Hz・±9 dB・Q1.2で動かす。次の端点を計算できるLFOという前提で、毎sample設計、64sample保持、64sample線形補間を比較した。

| 形式 | 毎sample設計 | 64sample保持 | 64sample補間 | 補間のRMS差/参照RMS |
|---|---:|---:|---:|---:|
| DF1 | 25.700 ns | 10.165 ns | 13.873 ns | −112.47 dB |
| TDF2 | 24.730 ns | 8.512 ns | 9.758 ns | −112.70 dB |
| SVF | 26.156 ns | 10.811 ns | 10.928 ns | −119.32 dB |

表はLFO0.5 Hz。RMS差は[EQ10](Effects-EQ-Experiments-2026-11-05#eq10-係数の線形補間と保持)の1 kHz正弦波で、性能は共通の複合音と雑音による。LFO3 Hzでは補間のRMS差がそれぞれ−81.40/−81.62/−88.06 dBとなった。係数保持との差はDF1で+3.707 ns、TDF2で+1.247 nsとなり有意だった。SVFの差+0.117 nsはp Holm=0.244で、今回の試行では差を検出しなかった。これは同等性の証明ではない。毎sample設計からの短縮は全形式・両速度で有意だった。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-interpolation-performance.png|alt=EQ係数の保持と補間の負荷]]

[全統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH04-statistics.md.txt) · [生値と実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH04-performance.json) · [事前登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/EQPH04-plan.json)

## EQPH04-C3S: 既知LFOの係数補間の独立確認

初回と同じ19条件・18比較・バイナリを固定し、実時間burn-inを3000 ms以上とした。10ブロック、5秒cooldown、seed202611056111。全18比較で初回と同じ短縮／増加／差未検出の分類だった。

| 形式・LFO0.5 Hz | 毎sample設計 | 64sample保持 | 64sample補間 |
|---|---:|---:|---:|
| DF1 | 25.471 ns | 10.136 ns | 13.841 ns |
| TDF2 | 24.891 ns | 8.464 ns | 10.170 ns |
| SVF | 25.887 ns | 10.731 ns | 10.784 ns |

毎sample設計からの短縮は全形式・両LFO速度で再確認した。保持から補間への費用はDF1で+3.7046 ns（p Holm=1.31e−10）、TDF2で+1.7058 ns（p Holm=0.0211）。TDF2補間では最大14.569 nsの観測も保持し、平均10.170 ns・SD1.554 ns・中央値9.632 nsとなった。SVFの差は+0.0529 ns（95%CI [−0.2642,0.3700]、p Holm=1）で、初回同様に差を検出しなかった。差未検出を同等性の証明とは扱わない。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/EQPH04-C3S-confirmation.png|alt=EQPH04の初回と独立確認]]

各点と95%CIは各実験内の対応差であり、初回と今回の平均差に対する検定ではない。音響差と、未来の端点が既知であるLFOの前提はEQ10の条件を維持する。

[確認の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH04-C3S-statistics.md.txt) · [全生値・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH04-C3S-performance.json) · [確認plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH04-C3S-plan.json) · [初回との照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH04-C3S-comparison.json)

## EQPH05: 演算精度と出力領域の再利用

係数設計をf64に固定し、入力・係数・状態・サンプル演算をf64/f32で比較した。入力変換は準備時、FTZ/DAZは有効。48 kHz、4秒分、出力領域32/256frameの再利用、10ブロック、5秒cooldown、seed511055。26条件・26事前比較を同じ族でHolm補正した。固定3段EQの所有状態・係数はf64=384 B、f32=192 B。サンプル型を変えるとデータ量は半分になるが、速度は生成命令にも依存する。

| 形式 | f64/32frame | f32/32frame | f64/256frame | f32/256frame |
|---|---:|---:|---:|---:|
| TDF2 | 3.848 ns | 3.920 ns | 3.603 ns | 3.785 ns |
| SVF | 5.358 ns | 10.568 ns | 5.222 ns | 10.272 ns |

256frameでのf32−f64差はTDF2で+0.183 ns（p Holm=2.81e−5）、SVFで+5.050 ns（p Holm=6.27e−12）。このSVF配列配置をLLVMがf32で複雑な4lane命令へまとめ、shuffleとstack退避が増えた。対応するhot loopの静的命令数はf32=177/f64=86、shuffle数64/4、stackメモリー参照31/17だった。静的個数は実行サイクル数ではなく、f32一般の性能を表す結論でもない。[生成命令の集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-svf-assembly-summary.json)と[監査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/code/inspect_svf_assembly.py)で対象binaryのhash・範囲を記録した。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/mixed-precision-performance.png|alt=精度と出力領域の負荷]]

同じf64実装・256frame呼出しで、全4秒の出力配列へ書く場合のSVFは8.271 ns、256frameだけ再利用する場合は5.222 ns（差−3.049 ns、p Holm=2.34e−10）。外部出力配列は3,072,000 Bから4,096 Bへ減る。入力と状態進行は同じで、再利用版も毎blockの全出力をblack_boxへ渡す。旧EQPH01とは配列構成が異なるため、その差を出力領域だけの効果と解釈しない。bypassも同じ出力契約で測定し、差し引いていない。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/output-workspace-performance.png|alt=出力領域だけを変えた対照]]

[全26条件の統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-statistics.md.txt) · [全生値・診断範囲](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-performance.json) · [事前登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/EQPH05-plan.json) · [音響差45条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/mixed-precision.json)

## EQPH05-C3S: 精度と出力領域の独立確認

同じ26条件・26比較・バイナリを、burn-in実時間3000 ms以上、10ブロック、5秒cooldown、seed202611056112で測定した。全26比較で初回と同じ有意性の分類となった。単位は平均ns/stereo-frame。

| 形式 | f64/32frame | f32/32frame | f64/256frame | f32/256frame |
|---|---:|---:|---:|---:|
| TDF2 | 3.830 | 3.883 | 3.615 | 3.790 |
| SVF | 5.331 | 10.555 | 5.199 | 10.269 |

256frameのf32−f64はTDF2で+0.1747 ns（p Holm=9.73e−5）、SVFで+5.0704 ns（p Holm=1.14e−14）。同じf64 SVFで全区間出力8.211 ns→256frame再利用5.199 ns、差−3.0124 ns（95%CI [−3.1197,−2.9052]、p Holm=6.88e−12）だった。音声型と命令生成、出力領域の効果をそれぞれ同一試作内で比較するという結論を確認した。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/EQPH05-C3S-confirmation.png|alt=EQPH05の初回と独立確認]]

[確認の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-C3S-statistics.md.txt) · [全生値・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-C3S-performance.json) · [確認plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-C3S-plan.json) · [初回との照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH05-C3S-comparison.json)

## EQPH06: 同じソースでSLPだけを切り替える対照

EQPH05の固定ソースをそのまま使い、[rustcの`-C no-vectorize-slp`](https://doc.rust-lang.org/rustc/codegen-options/index.html#no-vectorize-slp)だけを追加した。48 kHz、出力256frame再利用、準備2秒、本測定4秒分、10ブロック、5秒cooldown、seed511056。12条件・6比較を事前登録した。FTZ/DAZは有効、既定コンパイルとの所有メモリと追加遅延は同じ。

| 形式 | 精度 | 既定 | SLP無効 | 変化 | p Holm |
|---|---|---:|---:|---:|---:|
| TDF2 | f64 | 3.589 ns | 3.676 ns | +2.41% | 0.0248 |
| TDF2 | f32 | 3.785 ns | 3.804 ns | +0.49% | 0.286 |
| SVF | f64 | 5.175 ns | 7.168 ns | +38.51% | 8.89e−14 |
| SVF | f32 | 10.216 ns | 7.384 ns | −27.72% | 6.70e−20 |

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-slp-performance.png|alt=SLP無効化の対照]]

f32 SVFの短縮は全10ブロック、f64 SVFの増加も全10ブロックで同じ向きだった。f64 TDF2の小さい差は対応差のShapiro p=0.0080も併記し、分布の診断を含む全統計を保存した。bypass両精度とf32 TDF2は、補正後に差を検出しなかった。

f32 SVFのhot loopはSLP無効でshuffle64→0、scalar浮動小数点演算15→102となった。一方、静的命令数は177→180、stack参照は31→56へ増えた。それでも処理時間は短縮しており、単なる命令数やメモリー参照数では速度を判断できない。f64では効率のよかった2lane処理がscalar化し、命令数86→178となって遅くなった。この対照は精度・配列配置・コンパイラーの組合せによる費用を示し、全体のSLP無効化を一律に推奨する根拠ではない。

3rate×3入力×2EQ形式×6秒を各精度で比較し、全出力サンプルと最終12状態・36係数はbyte一致した。

[全統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH06-statistics.md.txt) · [生値と実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH06-performance.json) · [事前登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/EQPH06-plan.json) · [精度・最終状態照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-slp-validation.json) · [生成命令の集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-slp-assembly-summary.json)

## EQPH06-C3S: SLPの独立確認

初回と同じ12条件・6比較・バイナリ、burn-in実時間3000 ms以上、10ブロック、5秒cooldown、seed202611056113。全6比較で初回と同じ分類となった。

| 形式 | 精度 | 既定 | SLP無効 | 対応差 | p Holm |
|---|---|---:|---:|---:|---:|
| TDF2 | f64 | 3.637 ns | 3.705 ns | +0.0677 ns | 0.0434 |
| TDF2 | f32 | 3.840 ns | 3.806 ns | −0.0346 ns | 0.472 |
| SVF | f64 | 5.185 ns | 7.166 ns | +1.9812 ns | 1.61e−12 |
| SVF | f32 | 10.222 ns | 7.437 ns | −2.7853 ns | 1.27e−12 |

f32 SVFの短縮、f64 SVFの増加は再確認できた。f32 TDF2と両bypassは差未検出である。既定のf64 TDF2に対する増加は約0.068 nsと小さく、方式全体の一律設定より、音声型・配置ごとのコード生成を確認する材料として扱う。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/EQPH06-C3S-confirmation.png|alt=EQPH06の初回と独立確認]]

[確認の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH06-C3S-statistics.md.txt) · [全生値・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH06-C3S-performance.json) · [確認plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH06-C3S-plan.json) · [初回との照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/EQPH06-C3S-comparison.json)
