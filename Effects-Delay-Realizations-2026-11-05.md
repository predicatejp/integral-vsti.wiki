# DM06：同じ補間式の実装形とallpassの状態構造

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

同じ3次補間でも、固定Delayでは直接係数形が速く、動くChorus/FlangerではFarrow形が速かった。正規化allpassのenergy保存は、動く条件で約24%の追加処理時間を要した。方式と設定変化の頻度を分けて比較する必要がある。

[[assets/effects-2026-11-05/delay_modulation/results/realizations/realization-cost.png|alt=実装形のCPU比較]]

## 条件

固定Delay、Chorus2、Flangerの3構成で、3次補間2形とallpass4形を比較した。48 kHz、f64 stereo、256 frames、準備2秒、測定4秒分。18条件を10ブロックの各内部でshuffleし、ブロック間5秒、seed 2026110506。15比較へ対応t検定・Holm補正を適用した。MXCSRは全runで0x1f80、FTZ/DAZはoff。

| 実装 | 固定Delay | Chorus2 | Flanger |
|---|---:|---:|---:|
| Cubic Farrow | 2.601 | 19.808 | 10.033 |
| Cubic 直接係数 | 1.545 | 21.774 | 11.054 |
| allpass Direct、δ∈[0.5,1.5) | 1.765 | 15.205 | 7.904 |
| allpass Normalized、δ∈[0.5,1.5) | 1.762 | 18.793 | 9.823 |
| allpass Direct、δ∈[0,1) | 1.790 | 15.010 | 7.637 |
| allpass Normalized、δ∈[0,1) | 1.817 | 18.424 | 9.718 |

単位はns/stereo frame。コンパイラーと入力・周辺構成は[DM01](Effects-Delay-Performance-2026-11-05)と同じ。表はこのDM06内で同じバイナリへ組み込んだ方式同士の比較である。

## 3次補間

同じ4点Lagrange多項式を、sampleの線形結合からFarrow係数を作る形と、小数位置から4個の直接重みを作る形で実装した。直接形は固定Delayで40.60%短縮した一方、Chorus2で9.93%、Flangerで10.18%増加した。いずれもHolm補正後p<0.05。固定条件で再利用できる係数計算と、毎sampleの位置変更による計算を区別する結果となった。

固定・遅い変化・速い変化、feedback 0/0.7の比較では最大絶対差1.56×10⁻¹⁵以下だった。次数を変えた比較ではなく、同じ式の評価順を変えた対照である。

## allpass

δ∈[0.5,1.5)のNormalizedはDirectに対して固定Delayの差を検出せず、Chorus2で23.60%、Flangerで24.28%処理時間が増えた。後者2条件はHolm補正後p<0.05。平方根を含む正規化係数は固定時に再利用できても、変調中は更新が続く。

δ∈[0,1)のDirectは、[0.5,1.5)版よりChorus2で1.28%、Flangerで3.38%短縮した。ただし[DM05](Effects-Delay-Allpass-State-2026-11-05)で示したpole・時変状態の挙動も変わる。数%のCPU差だけで分割範囲を選ばない。

固定係数のDirect/Normalized同士は最大絶対差1.56×10⁻¹⁵以下。時変条件の出力は異なる方式として扱い、同一波形とはしない。11方式×15構成×3レート×5ブロック長の分割試験はf64のto_bits比較で一致した。

再現：`snapshots/DM06/`、`analysis/plan_realizations.py`、`analysis/realizations_validate.py`、`analysis/plot_realizations.py`。[事前plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/DM06-plan.json)、[測定生値](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/DM06-performance.json)、[全15比較の統計](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/realizations/statistics.md)、[音声の対照](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/realizations/validation.json)、[source manifest](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/DM06-source-manifest.json)。

[補間式](Effects-Delay-Interpolation-Methods-2026-11-05) · [allpassの音響差](Effects-Delay-Allpass-State-2026-11-05) · [Delay](Effects-Delay-2026-11-05)
