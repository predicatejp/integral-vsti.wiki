# DM15：Chorus／Flangerをmonoへ畳み込む場合

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

Chorusの左右別tapをmonoへ加算すると、帯域・時刻によって打消し量が変わる。今回のFlangerは左右で同じLFOを使うため、mono化の前後を入れ替えても出力は丸め誤差の範囲で一致した。Dry/Wetによるcombと、左右加算で増えるキャンセルを区別する。

## 指標と条件

monoは`M=(L+R)/2`、比較するstereo電力は`(P_L+P_R)/2`とする。周波数ごとの比は

`P_M / P_stereo = 1/2 + Re(S_LR)/(P_L+P_R)`。

左右同振幅で完全同相なら0 dB、無相関なら約−3.01 dB、逆相成分が強い帯域ではさらに低下する。これはmono再生時の電力変化であり、エフェクト全体の利得とは異なる。

48 kHz・Lagrange3、[DM07](Effects-Chorus-Stereo-2026-11-05)と同じmono white noise、seed、20±2 msの軌跡を再利用した。10秒のうち先頭2秒を除き、8192点Hann窓・4096点hopで平均電力を求め、1/3 octaveへまとめた。時変系の結果なので、単一のLTI伝達関数とは呼ばない。

[[logs/assets/effects-2026-11-05/delay_modulation/results/mono-compatibility/mono-band-power.png|alt=mono化の帯域別電力]]

| tap／LFO | 全帯域 Mix 50% | 全帯域 Mix 100% | 最小の1/3 octave比 Mix 100% |
|---|---:|---:|---:|
| 1／sine | 0.00 dB | 0.00 dB | 0.00 dB |
| 2／sine | −1.06 dB | −2.97 dB | −3.14 dB |
| 4／sine | −0.65 dB | −2.91 dB | −3.04 dB |
| 2／random | −1.02 dB | −2.85 dB | −3.43 dB |
| 4／random | −0.65 dB | −2.90 dB | −3.37 dB |

全帯域の値はDM07と一致した。低域ではtap時間差が周期に対して小さいため同相成分が残りやすい。4 tapは片側2 tapを平均する構成で、Mix 50%ではWetが弱くなり相対的に共通Dryが増える。この条件のmono低下が小さいことを、tap数だけの優位性とは解釈しない。

## 瞬間的な打消しは平均値より深い

実際のsine LFOが2／4／6／8秒で持つtap位置を固定し、そのFIRの周波数応答を別に求めた。下図は2秒・4秒の例である。

[[logs/assets/effects-2026-11-05/delay_modulation/results/mono-compatibility/frozen-mono-notches.png|alt=固定したtapのmonoキャンセル]]

例えば2 tap・Mix 100%・2秒時点は、20〜5000 Hzの8192点grid上で最小−80.51 dBとなった。これはその周波数・固定tapでの値であり、全帯域が80 dB低下するという意味ではない。tapが動くと谷も移動するため、時間平均では上の約−3 dBに近付く。20種類の固定tapについてRustのimpulse応答から求めた複素値とも照合し、最大差は4.48×10⁻¹⁶だった。

## Flangerの左右共通LFO

既存Flangerは1 tapを左右へ共通適用する。ステレオchordで、通常の正feedback／負Wet／負feedback、through-zeroの4設定について、先にmonoへ畳んで処理する場合と、処理後に畳む場合を比較した。最大絶対差は8.33×10⁻¹⁷、mono入力の左右出力差は厳密に0だった。

この構成ではエフェクトが新しく左右差を作らず、各チャンネルのDry/Wet combはそのまま残る。through-zeroでDryとWetが打ち消す現象は[DM08](Effects-Flanger-Comb-2026-11-05)の効果であり、ステレオからmonoへの変換が追加したキャンセルではない。左右でLFOを変える構成なら、この結論の前提も変わる。

再現：[分析コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/analysis/mono_compatibility.py)、[指標・条件・impulse照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/mono-compatibility/metrics.json)、[帯域電力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/mono-compatibility/band-powers.npz)、[固定tap応答](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/mono-compatibility/frozen-fold.npz)。

[Chorus](Effects-Chorus-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05)
