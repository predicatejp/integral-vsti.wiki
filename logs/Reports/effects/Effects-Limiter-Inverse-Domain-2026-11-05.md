# Limiter: 振幅と逆振幅の平滑化

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Limiter](Effects-Limiter-2026-11-05)

最大振幅を平滑化してから逆数へ変換する方式と、最初に逆振幅を求めて平滑化する方式を比較した。どちらも正のFIR窓と同じ長さの先読みを使うが、減衰・回復の形は異なる。指定release100msに対し、今回の段差から線形gainの63.2%回復までの時間は前者が約217〜219ms、後者が約101〜103msだった。

## 処理の順序

[[logs/assets/effects-2026-11-05/dynamics/results/flow-diagrams/limiter-domains-flow.png|alt=振幅領域と逆振幅領域]]

[図生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/draw_dynamics_flows.py)。入力側Gainを適用した左右最大振幅をpとし、Dを先読みサンプル数とする。振幅方式はD+1点の最大値、上昇即時・下降時定数Rの包絡、正のFIR平均を経て、最後にceiling/包絡を求める。

追加方式は次の逆振幅を使う。Cは**現在の出力時刻のceiling**を表す。

```
q[n] = 1 / max(C[n], p[n])
u[n] = min(q[n], ..., q[n-D])
e[n] = min(u[n], aR*e[n-1] + (1-aR)*u[n])
s[n] = sum(h[j]*e[n-j], j=0..D)
g[n] = min(1, C[n]*s[n])
y[n] = x[n-D]*g[n]
```

hは非負・総和1のBoxまたは2段Boxを合成したTriangle。固定Cでは線形gainを平滑化する形に相当する。逆数計算はFIR後から検出側へ移るため、除算の総数が自動的に減る変更ではない。既存の最大値queueへ−qを入れて最小値を求め、履歴を追加せずに試作した。

## サンプル上限とceiling変更

C[n]>0、release係数0〜1、包絡の初期値非負、hの支持が0〜Dで非負・総和1という前提を置く。Triangleも2段の支持長を合わせてD+1にしている。各u[n-j]の窓はq[n-D]を含む。e≤uとhの非負性から、s[n]≤q[n-D]≤1/p[n-D]が成立する。したがって現在のC[n]を最後に掛けると、実数演算ではabs(y[n])≤C[n]。音声が0の初期履歴はq=1/Cとする。これはサンプル値についての導出である。

正規化gain=C/pを履歴へ直接保存すると、ceilingを下げたときに古いCが混ざる。ここでは逆振幅を保存し、出力時点のCと分ける。Input Gainは遅延前の入力時刻に適用する。

[Hämäläinen 2002](https://users.aalto.fi/~hamalap5/dafx2002/dafx_hamalainen.pdf)は最大値窓と先読みを扱い、§3.5ではgain計算を前に置いてmin窓へ反転する選択肢も述べている。今回の比較ではceilingを掛ける前の逆振幅を保存し、変化する現在のceilingと分離した上で、正のFIRについて上記の上限を導出した。4方式とも最終出力のhard clippingは行わない。

## 同じrelease指定での回復

DC4から0.1へ下げ、遅延後の変化時刻から、線形gainが最終値1まで63.2%回復する時間を観測した。ceiling−1dB、release100ms、48kHz。

[[logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/release-comparison.png|alt=回復曲線]]

| 方式 | 先読み | 線形gainの63.2%回復 |
|---|---:|---:|
| box | 1ms | 216.958ms |
| triangle | 1ms | 216.958ms |
| invbox | 1ms | 100.500ms |
| invtriangle | 1ms | 100.500ms |
| box | 5ms | 218.958ms |
| triangle | 5ms | 218.958ms |
| invbox | 5ms | 102.500ms |
| invtriangle | 5ms | 102.500ms |

方式間でRの数値だけを合わせても、同じreleaseの聴感・形状にはならない。振幅方式を短いreleaseへ調整すれば、特定の段差の回復時間を近づけられるが、曲線全体が同一になる意味ではない。

## 定常音・過渡音

[[logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/tone-comparison.png|alt=正弦波のTHD]]

3秒入力後の最後1秒をcoherent FFTで測定した。低域では先読み長と平滑化領域に応じて周期内gain変動が変わる。1kHzでは窓長が周期と同期するため、非常に小さい残差を全周波数での保証として扱わない。19kHzはNyquist内の倍音がないため、全帯域の非基本波残差をJSONに別記した。

[[logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/transient-comparison.png|alt=孤立peakと短いburst]]

低い背景音へ孤立peakと80Hz burstを重ね、先読みのpre-duckと回復を観測した。急なpeakの手前でもgainが変わるため、先読み量と音の立ち上がりの保存は別の設計軸になる。64倍FIR再構成で、この信号の上限超過は最大約0.000078dBだった。他の高域信号ではsample limiterがより大きいtrue-peak超過を生むことを[別試験](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-TruePeak-2026-11-05)で確認している。

## パラメーター変更

[[logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/automation-comparison.png|alt=設定段差と現在のceiling]]

ceiling−1→−12→−1dB、Input Gain0→12→0dB、release100→0→300msを変更した。全8条件の最大sample/現在のceilingは1.0000000000002334で、丸めによる微小超過を数値に残した。ceilingを瞬時に下げる条件では、上限を守るためのgain段差が生じる。滑らかな操作はパラメーターの補間仕様と併せて設計する。

44.1/48/96kHzの単体試験でも、0/1/5ms先読み、ceilingとGain・releaseを63サンプルごとに変える条件を確認した。旧117条件は音声とgainのbit列が一致し、51設定の処理・設定変更・reset中のallocation/deallocationは0だった。

## 再現資料

[全56音響条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/audio-metrics.json)、[入力生成と評価](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/analyze_inverse_limiter.py)、[事前計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/inverse-limiter/PLAN.md.txt)、[Rust処理器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/inverse-limiter/dynamics.rs)、[CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/inverse-limiter/main.rs)、[旧経路117条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/validation.json)、[比較コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/validate_inverse_limiter.py)、[単体テスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter-tests.log)、[確保検査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/inverse-limiter/allocation_check.rs)、[確保検査結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/allocations.json)、[性能条件の固定時metadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/premeasurement.json)。

全波形は[40Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/tone-40.npz)、[80Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/tone-80.npz)、[1kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/tone-1000.npz)、[19kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/tone-19000.npz)、[過渡音](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/transient.npz)、[release段差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/release.npz)、[設定変更](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/automation.npz)へ保存した。

## CPU費用（初回10ms以上のburn-in）

同じ実行ファイル・条件による[3秒burn-inの独立確認](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Confirmation-2026-11-05)を別記録として保存する。以下は初回探索の値である。

3信号×4方式×2先読み長とbypass3の27条件を10ブロックで測った。48kHz/256frames、準備2秒、測定4秒分、10ms以上のburn-in、ブロック間5秒、seed2026110505。Input Gainは両方式とも+6dB、ceiling−1dB、release100ms。18比較をHolm補正した。

[[logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/cpu.png|alt=処理時間]]

逆振幅方式が振幅方式より速いという結果は得られなかった。Inverse Boxは対応するBoxに対し、平均で約0.106〜0.256ns/frame増加した。6条件中4条件で有意な増加だった。Inverse Triangleは5条件で約0.192〜0.361ns増加、残るBass/1msは平均+1.670nsと広い区間になった。この差は検出・回復曲線も変わる方式間の費用である。

[[logs/assets/effects-2026-11-05/dynamics/results/inverse-limiter/outlier-all-trials.png|alt=大きい値を含む全10試行]]

Bass/1ms/Inverse Triangleは10試行のうち1試行が24.183ns/frameとなり、平均11.476、中央値10.060、SD4.469nsだった。事前固定した10試行を全て残し、この条件の対応比較では有意差を検出しなかった。都合のよい値への差し替えや試行除外は行わない。

| 比較 | 平均差ns/frame | 対応差95%CI | Holm p |
|---|---:|---|---:|
| limit.box.max.1.bass → limit.invbox.max.1.bass | +0.2247 | [+0.1664, +0.2831] | 0.000147 |
| limit.triangle.max.1.bass → limit.invtriangle.max.1.bass | +1.6695 | [-1.5115, +4.8505] | 0.455 |
| limit.invbox.max.1.bass → limit.invtriangle.max.1.bass | +2.1414 | [-1.0682, +5.3510] | 0.455 |
| limit.box.max.5.bass → limit.invbox.max.5.bass | +0.1777 | [+0.1110, +0.2444] | 0.00187 |
| limit.triangle.max.5.bass → limit.invtriangle.max.5.bass | +0.2024 | [+0.0627, +0.3421] | 0.0573 |
| limit.invbox.max.5.bass → limit.invtriangle.max.5.bass | +0.6537 | [+0.5275, +0.7799] | 1.51e-05 |
| limit.box.max.1.pad → limit.invbox.max.1.pad | +0.2559 | [+0.0621, +0.4497] | 0.0764 |
| limit.triangle.max.1.pad → limit.invtriangle.max.1.pad | +0.2427 | [+0.1511, +0.3342] | 0.00187 |
| limit.invbox.max.1.pad → limit.invtriangle.max.1.pad | +0.7385 | [+0.5957, +0.8813] | 1.51e-05 |
| limit.box.max.5.pad → limit.invbox.max.5.pad | +0.1063 | [+0.0141, +0.1986] | 0.113 |
| limit.triangle.max.5.pad → limit.invtriangle.max.5.pad | +0.3615 | [+0.2683, +0.4547] | 0.000147 |
| limit.invbox.max.5.pad → limit.invtriangle.max.5.pad | +0.9183 | [+0.8255, +1.0111] | 6.04e-08 |
| limit.box.max.1.drums → limit.invbox.max.1.drums | +0.1834 | [+0.1192, +0.2477] | 0.00129 |
| limit.triangle.max.1.drums → limit.invtriangle.max.1.drums | +0.1922 | [+0.0867, +0.2976] | 0.0181 |
| limit.invbox.max.1.drums → limit.invtriangle.max.1.drums | +0.6116 | [+0.5175, +0.7058] | 2.3e-06 |
| limit.box.max.5.drums → limit.invbox.max.5.drums | +0.2211 | [+0.1386, +0.3036] | 0.00187 |
| limit.triangle.max.5.drums → limit.invtriangle.max.5.drums | +0.2165 | [-0.0961, +0.5290] | 0.455 |
| limit.invbox.max.5.drums → limit.invtriangle.max.5.drums | +0.7049 | [+0.4717, +0.9381] | 0.000909 |

差はcandidate−reference。共有bypassは差し引かない。[全試行・順序・統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX05-performance.json)、[固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/performance-inverse-limiter-plan.json)、[図表生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/summarize_inverse_performance.py)。
