# DM01：Delay・Chorus・FlangerのCPU・メモリ比較

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

48 kHzのstereo処理では、固定Delayのlinearが1.26 ns/frame、2-tap Chorusが14.50 ns/frame、Flangerが7.46 ns/frameだった。32点sincのChorusでも76.31 ns/frame、48 kHzに換算した1 core占有率は約0.366%となる。方式選択では、この費用と補間の帯域・変調特性を併せて比較できる。

[[assets/effects-2026-11-05/delay_modulation/results/performance/interpolation-cost.png|alt=7補間方式の処理時間]]

## 測定方法

Intel Core i9-14900Kの同じcoreへ固定し、44条件を各ブロック内で無作為順に実行した。10ブロック、ブロック間cooldown 5秒、固定seed 2026110501。各runは2秒分の準備区間と4秒分の測定区間を持ち、少なくとも10 msかつ全区間1周のburn-in後に状態をresetして実行した。入力とstereo出力は事前確保し、全出力を保存する。checksum・peak・RMSは計時後に求めた。

Rust 1.99.1、`opt-level=3`、`codegen-units=16`、`panic=abort`、追加CPU命令セット指定なし。f64、48 kHz、256 frames/block。全440 runで各caseの音声checksumは一定だった。図は平均と平均の95%信頼区間。事前登録した46比較は対応のある両側t検定とHolm補正を用い、[統計表](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/performance/statistics.md)へ全結果を記録した。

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

[[assets/effects-2026-11-05/delay_modulation/results/performance/topology-cost.png|alt=構成と時間変更の費用]]

固定Delayは最大2秒を保持する共通ringを使い、48 kHzでは131072 stereo frames＝2 MiB。指定時間を125/375/750 msへ変えても確保量は同じで、読出し距離を比較する。Chorus/Flangerの最大60 ms ringは4096 frames＝64 KiB。sinc係数は16点で128.125 KiB、32点で256.25 KiB、LFO表は32.008 KiBである。この試作ではinstanceごとに所有する。共有化した場合はinstance間で重複する表容量を減らせるが、ここで示す実測メモリは実際の所有量である。

通常Delay/Chorus/FlangerのDryは0追加samples。through-zeroだけDryを5 ms（48 kHzでは240 samples）遅らせる。Wetの意図的なDelay時間をhost latencyと混同しない。

再現用[plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/performance-plan.json)、[全runと検定結果](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/DM01-performance.json)、[source manifest](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/DM01-source-manifest.json)。固定snapshotは` snapshots/DM01/`。

[Delay](Effects-Delay-2026-11-05) · [Chorus](Effects-Chorus-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05) · [補間の音響差](Effects-Delay-Interpolation-Static-2026-11-05)
