# Compressor: パラメータ変更と平滑化の位置

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](https://github.com/predicatejp/integral-vsti/wiki/Effects-2026-11-05) / [Compressor](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-2026-11-05)

attack/releaseがあることだけでは、全パラメータ変更が滑らかになるとは限らない。検出器の後ろに圧縮曲線を置くC2では、Threshold/Ratioの段差がそのままgainへ現れた。Makeupは全方式で音声出力の後段倍率なので、滑らかに変更するには独立したパラメータ補間が必要になる。

## 固定条件

48kHz、左右同じDC1を1.5秒処理し、0.75秒で1つのパラメータだけを変更した。元の設定はThreshold−18dB、Ratio4、Knee6dB、Attack10ms、Release100ms、Makeup0。Compressor6方式×3パラメータ×3変更時間の54条件。RMSは左右検出後のmax、それ以外は検出前のmax。

| パラメータ | 開始値 | 終了値 |
|---|---:|---:|
| Threshold | −18dB | −30dB |
| Ratio | 4 | 1 |
| Makeup | 0dB | +6dB |

変更は0msの段差、5ms、50msの線形ramp。rampは表示する実単位でサンプルごとに補間し、始点・終点を含める。0msは変更位置で終点を適用する。DCを使うことで出力値が実効gainとなり、carrierの位相による瞬間差を混ぜない。これは設定変更の構造比較である。

## ThresholdとRatio

[[logs/assets/effects-2026-11-05/dynamics/results/automation/threshold-response.png|alt=Thresholdの変更]]

Threshold段差でC2の隣接gain差は0.136359だった。C1/C3/C4/C6は後段のdB減衰ARを通り約0.000455267、C5の線形gain ARでは約0.000283787。C2でも設定を50msで補間すると最大隣接差は約0.000091227へ下がった。

[[logs/assets/effects-2026-11-05/dynamics/results/automation/ratio-response.png|alt=Ratioの変更]]

Ratio4→1では減衰が解除される。C2の段差は約0.788651に対し、他方式はgain/reductionのreleaseを通る。C6はrelease段とattack段が直列なので、最初の変化が小さく、回復曲線も異なる。Ratio自体を線形に動かしてもgainが線形に変わるとは限らない。

一定DCのこの条件ではC1/C3/C4の後段AR応答が重なる。これは入力検出の違いが消える条件であり、音楽入力で全方式が同じになるという意味ではない。

## Makeup

[[logs/assets/effects-2026-11-05/dynamics/results/automation/makeup-response.png|alt=Makeupの変更]]

Makeupの0→+6dB段差は全方式で約0.210348の隣接gain差となった。ARはMakeupより前なので、この差を抑えない。50msのdB補間では約0.000121357に減った。音量補正をどこへ配置するかと、どのパラメータをどの単位で補間するかを分けて設計する必要がある。

## 最大隣接差

[[logs/assets/effects-2026-11-05/dynamics/results/automation/adjacent-change.png|alt=最大隣接gain差]]

変更開始から500msの範囲の`max(abs(g[n]−g[n−1]))`を示す。瞬間的な変化の指標であり、聴感評価やalias量そのものではない。設定のrampが内部releaseより短い場合など、rampを長くしても最大差がほぼ変わらない条件もある。

| パラメータ | 方式 | 段差 | 5ms | 50ms |
|---|---|---:|---:|---:|
| threshold | peaklog | 0.000455267319 | 0.00028790582 | 6.24302676e-05 |
| threshold | peaklinear | 0.136359483 | 0.000910499681 | 9.12269624e-05 |
| threshold | rmsiir | 0.000455267319 | 0.00028790582 | 6.24302676e-05 |
| threshold | rmswindow | 0.000455267319 | 0.00028790582 | 6.24302676e-05 |
| threshold | gainlinear | 0.000283786543 | 0.000214191991 | 6.0469495e-05 |
| threshold | decoupled | 0.000455267319 | 0.00028790582 | 6.24302676e-05 |
| ratio | peaklog | 7.664155e-05 | 7.664155e-05 | 7.664155e-05 |
| ratio | peaklinear | 0.788651096 | 0.0252597744 | 0.00258383041 |
| ratio | rmsiir | 7.664155e-05 | 7.664155e-05 | 7.664155e-05 |
| ratio | rmswindow | 7.664155e-05 | 7.664155e-05 | 7.664155e-05 |
| ratio | gainlinear | 0.000164285198 | 0.000162787123 | 0.000150457288 |
| ratio | decoupled | 7.62274924e-05 | 7.62250607e-05 | 7.6043723e-05 |
| makeup | peaklog | 0.210347599 | 0.00121199507 | 0.000121356545 |
| makeup | peaklinear | 0.210347599 | 0.00121199507 | 0.000121356545 |
| makeup | rmsiir | 0.210347599 | 0.00121199507 | 0.000121356545 |
| makeup | rmswindow | 0.210347599 | 0.00121199507 | 0.000121356545 |
| makeup | gainlinear | 0.210347599 | 0.00121199507 | 0.000121356545 |
| makeup | decoupled | 0.210347599 | 0.00121199507 | 0.000121356545 |

## 再現資料

[固定計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/automation/PLAN.md.txt)、[入力・変更点・render・図生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/automation/analyze.py)、[全54条件の数値とbinary hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/automation/metrics.json)、[本文生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/automation/summarize.py)。全1.5秒の実効gainは[Threshold](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/automation/threshold.npz)、[Ratio](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/automation/ratio.npz)、[Makeup](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/automation/makeup.npz)へ保存した。左右同じDC1なので1列の保存値から両出力を復元できる。

使用したRust [core](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/stereo-link/dynamics.rs)・[CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/stereo-link/main.rs)は既存の設定更新経路を使用する。今回の解析はパラメータ更新時の波形を対象にし、静的設定のCPU測定とは比較条件を分ける。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 stereo-link/main.rs -o stereo-link/dynamics-bench
python3 automation/analyze.py
python3 automation/summarize.py
```
