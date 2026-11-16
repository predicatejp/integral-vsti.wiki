# RV04: プレート型の拡散・変調・処理負荷

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV04

このページのCPU表・図は初回探索（実時間burn-in 10 ms以上）の記録。[同じ全条件を3秒burn-inで確認した結果](Effects-Reverb-Confirmation-2026-11-05#rv04)を別に保存している。

## 問い

プレート型の交差帰還タンクで、減衰係数と微小な遅延変調が、反射密度・帯域別減衰・左右相関・CPUへどう影響するか。

## 構成

[Dattorro (1997) Fig.1 / Table2](https://www.convexoptimization.com/TOOLS/EffectDesignPart1.pdf)に基づく独立試作。左右を平均し、入力の1極lowpassと4個のallpassへ通す。2本のタンクはallpass→long delay→1極damping→decay gain→allpass→delayで構成し、反対側の末端をdecay gainで帰還する。出力は遅延線の14tapを指定の符号で加算する。

遅延長とtap位置は29,761 Hzの数値をサンプルレートで換算して丸めた。入力allpass係数−0.75/−0.75/−0.625/−0.625、タンクの最初+0.7、次−0.5。ここでのallpassは`v=x+g*d; y=d−g*v`。入力bandwidthは18kHz、dampingは6kHzに相当する`1−exp(−2πf/fs)`の1極設計。値fで厳密に−3dBとなる設計ではない。

変調ありでは、各タンクの最初のallpass delayへ1Hzのsin/cos、±8/29761秒を加え、線形補間で読む。固定時と変調時を同じ入力・decayで比較する。左右平均の入力なので、完全に逆相の入力はWetへ入らない。

## 音響条件と結果

48kHz、12秒、左右同時の単位インパルス。EDCはstereo平均powerの逆積分を各方式で正規化。T20は−5〜−25dB回帰を60dBへ外挿。帯域別T20は左chへoctave bandpassを適用して測定した。NEDは左chの20ms窓/5ms hop、IACCは80〜1000ms内の±1ms最大絶対相関。最初にNED≥0.9となる時刻は、そこから常に閾値以上となる時刻ではない。

[[logs/assets/effects-2026-11-05/reverb/rv04/plate-acoustics.png|alt=Plate decay modulation density and stereo correlation]]

| 方式 | Decay | fullband T20外挿s | R² | NED最初≥0.9 ms | IACC |
| --- | ---: | ---: | ---: | ---: | ---: |
| 固定 | 0.40 | 1.296 | 0.99729 | 260 | 0.0136 |
| 変調 | 0.40 | 1.309 | 0.99808 | 205 | 0.0532 |
| 固定 | 0.60 | 2.122 | 0.99946 | 275 | 0.0109 |
| 変調 | 0.60 | 2.159 | 0.99925 | 205 | 0.0421 |
| 固定 | 0.80 | 4.821 | 0.99706 | 280 | 0.0120 |
| 変調 | 0.80 | 4.817 | 0.99856 | 335 | 0.0291 |
| 固定 | 0.92 | 13.151 | 0.99770 | 275 | 0.0120 |
| 変調 | 0.92 | 12.971 | 0.99850 | 270 | 0.0208 |

変調は高域の減衰を少し増やした。線形補間が帰還路に加える低域通過特性も、この音響差に含まれる。反射密度の到達時刻や左右相関は、変調を加えれば一方向に改善するという結果ではない。タンク固有の音色、ピッチ変化、帯域ごとの減衰を併せて選ぶ材料になる。

## 固定遅延の計算とCPU

初期の共通試作は固定遅延にも分数補間を使っていた。固定箇所を1回の整数readへ分け、変調を使う2箇所だけ分数readへ残した。固定時はLFOの回転も止める。8条件×12秒の全出力は変更前と数値差0。44.1/48/96kHz、1/3/127/256/511frameの分割でも出力が一致した。

性能はdecay0.6、準備2秒＋4秒分の音声、256frame、10無作為化ブロック。3比較へHolm補正。図の誤差棒は標本SD。

[[logs/assets/effects-2026-11-05/reverb/rv04/plate-performance.png|alt=Plate fixed and modulated processing costs]]

| 比較 | 変更前平均±SD | 変更後平均±SD | 差の95%CI ns/frame | t | Holm p |
| --- | ---: | ---: | --- | ---: | ---: |
| generic_fixed → integer_fixed | 23.188 ± 0.152 | 13.634 ± 0.139 | [-9.688, -9.421] | -162.20 | 1.96e-16 |
| generic_mod → integer_mod | 23.193 ± 0.116 | 16.713 ± 0.211 | [-6.684, -6.276] | -71.90 | 1.97e-13 |
| integer_fixed → integer_mod | 13.634 ± 0.139 | 16.713 ± 0.211 | [+2.880, +3.280] | 34.84 | 6.53e-11 |

固定時の単純な読み出しへ分けると、初期試作に対して固定41.2%、変調27.9%の短縮となった。整理後の変調の追加費用は約3.08ns/stereo-frame。この結果は上記の具体的なタンクと補間器に対する値である。

## 再現資料

- [条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv04/conditions.json)、[全音響指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv04/metrics.json)、IR: [固定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv04/impulses-fixed.npz)・[変調](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv04/impulses-mod.npz)
- [性能の全生値・統計・実行順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv04/performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv04/performance-plan.json)
- [整数read化の出力一致](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv04/integer-delay-validation.json)、[実験ソースと手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv04/reproduction.tar.gz)
