# DM01：Delay・Chorus・FlangerのCPU・メモリ比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

## 3秒burn-inによる独立確認

同じ固定バイナリの全44条件を、各caseのwall-clock burn-inを3秒以上に延ばし、10ブロック・5秒cooldown・seed 202611056114で独立に再測定した。準備2秒／測定4秒分、48 kHz、256 frames、全区間出力保存と46個の事前比較を維持した。全440 runで音声checksumは初回と一致した。

[[logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM01/interpolation-cost.png|alt=3秒burn-in確認のCPU比較]]

| 補間 | 固定Delay | 2-tap Chorus | Flanger |
|---|---:|---:|---:|
| nearest | 1.263 | 10.739 | 6.103 |
| linear | 1.251 | 14.535 | 7.480 |
| lagrange3 | 2.633 | 19.656 | 10.067 |
| lagrange5 | 1.995 | 33.294 | 17.090 |
| sinc16 | 10.041 | 59.606 | 30.083 |
| sinc32 | 18.564 | 76.048 | 38.390 |
| allpass1 | 1.792 | 15.279 | 8.927 |

単位はns/stereo frame。bypassは0.443 ns/frame。固定Lagrange5が今回のFarrow形Lagrange3より速いことや、動く遅延で5次の費用が増えることは再確認された。

Flangerのallpassは10回中1回が19.243 ns/frame、残る9回は7.676〜7.847 ns/frameだった。全試行を保持した平均は8.927、中央値7.811、SD 3.625。Linearとの差は初回のHolm補正後有意から、確認ではp=1.0の差未検出へ変わった。事前46比較の判定分類が変わったのはこの1件であり、図と統計表もその分散をそのまま示す。独立した2回の測定差をburn-in長だけの因果効果とは扱わない。

[[logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM01/topology-cost.png|alt=構成・操作の確認結果]]

[確認の全統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM01/statistics.md.txt) · [全440 runと検定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM01-performance.json) · [事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM01-plan.json)

## 初回10ms以上の測定

48 kHzのstereo処理では、固定Delayのlinearが1.26 ns/frame、2-tap Chorusが14.50 ns/frame、Flangerが7.46 ns/frameだった。32点sincのChorusでも76.31 ns/frame、48 kHzに換算した1 core占有率は約0.366%となる。方式選択では、この費用と補間の帯域・変調特性を併せて比較できる。

[[logs/assets/effects-2026-11-05/delay_modulation/results/performance/interpolation-cost.png|alt=7補間方式の処理時間]]

## 測定方法

Intel Core i9-14900Kの同じcoreへ固定し、44条件を各ブロック内で無作為順に実行した。10ブロック、ブロック間cooldown 5秒、固定seed 2026110501。各runは2秒分の準備区間と4秒分の測定区間を持ち、少なくとも10 msかつ全区間1周のburn-in後に状態をresetして実行した。入力とstereo出力は事前確保し、全出力を保存する。checksum・peak・RMSは計時後に求めた。

Rust 1.99.1、`opt-level=3`、`codegen-units=16`、`panic=abort`、追加CPU命令セット指定なし。f64、48 kHz、256 frames/block。全440 runで各caseの音声checksumは一定だった。図は平均と平均の95%信頼区間。事前登録した46比較は対応のある両側t検定とHolm補正を用い、[統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/performance/statistics.md.txt)へ全結果を記録した。

| 補間 | 固定Delay | 2-tap Chorus | Flanger |
|---|---:|---:|---:|
| nearest | 1.283 | 10.690 | 6.110 |
| linear | 1.260 | 14.502 | 7.458 |
| Lagrange3 | 2.622 | 19.658 | 10.097 |
| Lagrange5 | 1.997 | 33.355 | 17.157 |
| sinc16 | 10.072 | 59.722 | 30.057 |
| sinc32 | 18.563 | 76.312 | 38.535 |
| allpass1 | 1.798 | 15.187 | 7.738 |

単位はns/stereo frame。配列を通すだけのbypassは0.458 ns/frameで、この値を他の結果から差し引いていない。固定Lagrange5が3次より速い結果は、3次をFarrow式、5次を係数の積として書いた今回の実装・コンパイラーの結果である。動く遅延では5次の方が高コストとなり、次数だけで速度順位を一般化できない。

[[logs/assets/effects-2026-11-05/delay_modulation/results/performance/topology-cost.png|alt=構成と時間変更の費用]]

固定Delayは最大2秒を保持する共通ringを使い、48 kHzでは131072 stereo frames＝2 MiB。指定時間を125/375/750 msへ変えても確保量は同じで、読出し距離を比較する。Chorus/Flangerの最大60 ms ringは4096 frames＝64 KiB。sinc係数は16点で128.125 KiB、32点で256.25 KiB、LFO表は32.008 KiBである。この試作ではinstanceごとに所有する。共有化した場合はinstance間で重複する表容量を減らせるが、ここで示す実測メモリは実際の所有量である。

通常Delay/Chorus/FlangerのDryは0追加samples。through-zeroだけDryを5 ms（48 kHzでは240 samples）遅らせる。Wetの意図的なDelay時間をhost latencyと混同しない。

再現用[plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/performance-plan.json)、[全runと検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/DM01-performance.json)、[source manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/DM01-source-manifest.json)。固定snapshotは` snapshots/DM01/`。

[Delay](Effects-Delay-2026-11-05) · [Chorus](Effects-Chorus-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05) · [補間の音響差](Effects-Delay-Interpolation-Static-2026-11-05)
