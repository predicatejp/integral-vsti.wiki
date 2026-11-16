# DM06：同じ補間式の実装形とallpassの状態構造

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

## 3秒burn-inによる独立確認

同じ固定バイナリの18条件を、wall-clock burn-in3秒、10ブロック、5秒cooldownで事前登録どおり再測定した。準備2秒／測定4秒音声、48kHz・256frames・f64・FTZ/DAZ offを維持し、全180runの音声checksumが初回と一致した。seedは 202611056115。

[[logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM06/realization-cost.png|alt=3秒burn-in確認]]

| 実装 | 固定Delay | Chorus2 | Flanger |
| --- | ---: | ---: | ---: |
| Cubic Farrow | 2.619820 | 19.749498 | 10.104794 |
| Cubic直接係数 | 1.536422 | 21.850959 | 11.021434 |
| AP Direct [0.5,1.5) | 1.778414 | 15.270591 | 7.820646 |
| AP Normalized [0.5,1.5) | 1.748782 | 18.862938 | 9.865914 |
| AP Direct [0,1) | 1.787016 | 16.665105 | 7.599032 |
| AP Normalized [0,1) | 1.797670 | 18.455671 | 9.677665 |

単位はns/stereo frame。対応差・個別95%CI・全15比較のHolm補正は[確認統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM06/statistics.md.txt)へ保存した。初回との分類変更は3/15件。

- delay-fixed-allpass1-zero → delay-fixed-allpass1-normalized-zero: slower → not_detected、Holm p 0.0363959 → 1。
- chorus2-allpass1 → chorus2-allpass1-zero: faster → not_detected、Holm p 0.00173154 → 1。
- chorus2-allpass1-zero → chorus2-allpass1-normalized-zero: slower → not_detected、Holm p 3.73653e-14 → 1。

ChorusのDirect AP [0,1)は、10回中1回が31.303563 ns/frame、残る9回は14.952896〜15.330932だった。全値を残す平均は16.665105、中央値15.006245、SD 5.144616。この分散を図の区間と対応検定へそのまま反映した。

直接CubicのFarrowに対する差は、固定／Chorus／Flangerの順に -41.35% / +10.64% / +9.07% で、3条件ともHolm補正後p<0.05だった。

初回と確認は別の無作為化ブロックであり、変化をburn-in長だけの因果効果と解釈しない。外れ値を除去せず全値を残した。

[確認の全run](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM06-performance.json) · [確認plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM06-plan.json) · [照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM06-integrity.json)

## 初回10ms以上の測定

同じ3次補間でも、固定Delayでは直接係数形が速く、動くChorus/FlangerではFarrow形が速かった。正規化allpassのenergy保存は、動く条件で約24%の追加処理時間を要した。方式と設定変化の頻度を分けて比較する必要がある。

[[logs/assets/effects-2026-11-05/delay_modulation/results/realizations/realization-cost.png|alt=実装形のCPU比較]]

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

再現：`snapshots/DM06/`、`analysis/plan_realizations.py`、`analysis/realizations_validate.py`、`analysis/plot_realizations.py`。[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/DM06-plan.json)、[測定生値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/DM06-performance.json)、[全15比較の統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/realizations/statistics.md.txt)、[音声の対照](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/realizations/validation.json)、[source manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/DM06-source-manifest.json)。

[補間式](Effects-Delay-Interpolation-Methods-2026-11-05) · [allpassの音響差](Effects-Delay-Allpass-State-2026-11-05) · [Delay](Effects-Delay-2026-11-05)
