# DM17：時変遅延を帰還させたときの減衰と増幅

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

固定時に振幅が平坦なallpassでも、係数・整数readが動く帰還系では減衰を保証しない。今回のDirect allpassは一部の軌跡で、入力停止後も出力が増加し続けた。Normalized構造へ変えると同じ軌跡で減衰したが、局所的なエネルギー保存だけを帰還系全体の証明には使えない。

## 条件

48 kHz・f64。振幅0.25の18 kHz正弦波、または±0.25の一様noiseを0.5秒入力し、その後19.5秒をゼロ入力とした。出力はWetのみ、書込みは`v=x+g*wet`。7補間方式×2入力に次の10組を適用し、140条件を観測した。

| 軌跡 | Delay、単位sample | feedback |
|---|---|---|
| fixed | 120.37 | 0.7、0.95 |
| flanger-lfo | 120.37＋96 sin(2π·0.25t) | 0.7、0.95、0.995 |
| time-step | 120.37／200.37を100 msごとに交換 | 0.7、0.95 |
| fast-lfo | 480.37＋192 sin(2π·5t) | 0.7、0.95、0.995 |

0.25 HzのFlangerとg=0.7／0.95が通常操作の比較、100 msごとの直接step、5 Hz・depth 4 ms、およびg=0.995は診断条件である。LFOのDelay系列は解析式から生成し、全方式へ同じf64値を渡す。単位tは秒。

Linear、Lagrange3、Sinc32、およびDirect／Normalized allpassを比較する。allpassは整数部を分けた残りδについて`[0.5,1.5)`／`[0,1)`をそれぞれ用意する。固定時のDirect／Normalizedは8組で最大絶対差1.56×10⁻¹⁵以下だった。

## 通常軌跡と減衰

g=0.7では全軌跡、g=0.95ではfixed・通常Flanger・stepの全方式で、入力停止後に減衰する傾向を観測した。下図はg=0.95の100 ms区間powerで、増加を続ける条件を別図へ分けている。

[[logs/assets/effects-2026-11-05/delay_modulation/results/time-varying-feedback/feedback-tails.png|alt=通常と診断軌跡の減衰]]

通常Flanger・g=0.95・18 kHz入力の場合：

| 方式 | 入力停止後の最大sample peak | 観測tail energy／入力energy |
|---|---:|---:|
| Linear | 0.0901 | −27.95 dB |
| Lagrange3 | 0.1695 | −21.86 dB |
| Sinc32 | 1.6532 | −0.81 dB |
| Direct AP [0.5,1.5) | 1.6462 | −1.87 dB |
| Normalized AP [0.5,1.5) | 1.5524 | −1.86 dB |
| Direct AP [0,1) | 3.5116 | ＋3.67 dB |
| Normalized AP [0,1) | 1.6021 | −1.02 dB |

小さいpeakや短いtailは、Linear/Cubicが高域を減衰させる影響も含む。単独の数値を音質順位とはしない。tail energyは0.5〜20秒の出力を合計した観測量である。

## 入力停止後の増加

![減衰せず増加した帰還](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/time-varying-feedback/feedback-growth.png)

18 kHz入力に対する代表例：

| AP構造 | 軌跡 | g | 観測tail peak |
|---|---|---:|---:|
| Direct [0,1) | fast-lfo | 0.95 | 3.43×10⁴¹ |
| Direct [0,1) | flanger-lfo | 0.995 | 7.22×10⁴⁴ |
| Direct [0,1) | fast-lfo | 0.995 | 9.00×10⁸⁴ |
| Direct [0.5,1.5) | fast-lfo | 0.995 | 4.43×10⁵ |
| Normalized [0.5,1.5) | fast-lfo | 0.995 | 19.62、その後減衰 |
| Normalized [0,1) | fast-lfo | 0.995 | 4.95、その後減衰 |

最大例はnoise入力のDirect [0,1)・fast-lfo・g=0.995で9.88×10⁸⁴。140条件の値は全てf64としてfiniteだったため、NaN/Infだけを調べる試験では、この問題を見落とす。

Rustのring実装とは独立に、過去の全書込みを時刻順の配列へ保持するPythonの漸化式を実装した。表の6条件・各20秒の全サンプルが数値一致した。ringの添字や読み書き順の不具合による増幅ではなく、この係数更新と帰還式で再現する挙動である。

![高feedbackで減衰した構成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/time-varying-feedback/high-feedback-tails.png)

## 保証できる範囲を分ける

- 固定allpassの`|H|=1`と`|g|<1`は、係数を変えた系全体の減衰の証明にはならない。
- Linearの読出しは、過去の2点を非負・和1の重みで混ぜる。この因果的な読出しでは、時間ごとに位置が変わってもsup-normを増やさないため、`|g|<1`で有界性の上界を置ける。
- 4点Lagrangeの重みの絶対和は`1+u(1−u)≤1.25`。同じ保守的な根拠を使うなら`|g|<0.8`が十分条件となる。これは必要条件ではなく、今回g=0.95で減衰したこととも矛盾しない。
- Normalized APの`y=a*v+b*s, s'=b*v−a*s, a²+b²=1`は、任意の係数更新で`y²+s'²=v²+s²`を満たす。しかし、整数readの移動によって同じ履歴を読む回数が変わるため、AP sectionの保存則をそのままDelay全体・帰還系全体へ拡張できない。

Normalized・Cubic・Sinc32の今回の減衰結果は、指定した140条件の有限時間観測であり、任意のDelay変化・feedback範囲を保証するものではない。特に固定応答、分割範囲、状態更新、帰還gainを別々に評価する必要がある。[DM05の局所保存則とread移動](Effects-Delay-Allpass-State-2026-11-05)、[Phaserの時変allpass](Effects-Phaser-Methods-2026-11-05)。

再現：[条件生成と全観測](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/analysis/time_varying_feedback.py)、[140条件の指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/time-varying-feedback/metrics.json)、[powerとpeak系列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/time-varying-feedback/tail-curves.npz)、[独立漸化式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/analysis/feedback_reference.py)、[6条件の全サンプル照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/time-varying-feedback/independent-reference.json)。

[Delay](Effects-Delay-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05)
