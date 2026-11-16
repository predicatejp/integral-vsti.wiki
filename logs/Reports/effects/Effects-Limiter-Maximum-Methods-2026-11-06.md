# DX08: Limiter最大値更新の平均費用と瞬間負荷

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Limiter](Effects-Limiter-2026-11-05)

同じMax＋Box先読みLimiterの最大値管理だけを、単調dequeと配列segment treeで比較した。全12比較のうち、主DSP平均はtreeが有意に速い条件が0、遅い条件が12、差を検出しない条件が0だった。音声・gain・共通状態は同一で、方式選択の差は最大値更新の費用分布と保持メモリにある。

## 方式と評価範囲

過去D+1点の最大値を求め、release100ms、D+1点Box平均、D点音声遅延を経て共通gainを左右へ掛ける。入力Gain+6dB、ceiling−1dB、48kHz、stereo/f64。lookahead5/10msはD=240/480。左右の検出はmaxで連動し、両候補のLimiter式と演算順序を共有した。

dequeは期限切れの先頭を捨て、新入力以下の末尾をwhileで削除してから追加する。各要素は高々1回追加・削除されるため全列では償却O(1)だが、1回の更新はO(D)になり得る。treeはD+1以上の最小2冪個の葉を確保し、環状に1葉を書き換えて根まで毎回更新する。48kHzの5/10msでは比較・内部node更新は常に8/9段となる。これは操作回数の上限であり、実時間のWCET保証ではない。

musicは固定seedの打撃ノイズ・55Hz低音・3つの持続音を混ぜた合成信号。stressは512sampleごとに1.4→0.8の減少列の後へ2.0のspikeを置く人工信号で、dequeの一括popを起こす。通常の音楽信号とは別に集計した。

## 音声・状態・操作数

3レート44.1/48/96kHz、5/10ms、music/stress、急なceiling/Gain/release変更、reset、0を含む可変chunkを検証した。元MaxBox参照、deque、treeの音声とgainはto_bitsで一致し、deque/treeの共通Stateも一致した。最大値は素朴な全走査とも照合し、計数あり/なし経路の結果・Stateを一致させた。処理・設定変更・resetの動的確保/解放は0。既存参照5件を含む8テストが成功した。[テスト記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/tests.log)、[音声JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/audio-validation.json)、[共通波形NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/audio.npz)。

[[logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/identical-audio.png|alt=同一音声]]

次表は6秒列の計数で、CPU測定経路にはカウンタを入れていない。deque比較は期限のindex比較と値比較の合計、treeは値比較であり、1比較の命令費用を同一視しない。

| 信号 | lookahead ms | deque平均比較/frame | deque最大pop/更新 | deque最大比較/更新 | tree比較・node更新/更新 |
|---|---:|---:|---:|---:|---:|
| music | 5 | 2.898 | 40 | 42 | 8 |
| stress | 5 | 2.997 | 241 | 242 | 8 |
| music | 10 | 2.965 | 45 | 47 | 9 |
| stress | 10 | 2.997 | 481 | 482 | 9 |

[[logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/operation-counts.png|alt=平均と瞬間操作数]]

全レートの[操作数JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/operations.json)も保存した。stressの5/10msで1更新に241/481個をpopしたうち、1個は期限切れ先頭、240/480個は新入力による末尾削除である。

## 主DSP平均: 事前登録した12比較

24条件を各block内でshuffleし、10block・block間5秒・seed2026110608で測定。各実行は実時間3秒以上かつ準備2秒＋測定4秒の信号を1周以上処理してburn-inし、resetと2秒準備の後に4秒分を計る。入力・全出力は事前確保し、block単位に全出力へ書き込む。主区間は時計を1組だけ使い、callback時計は入れない。

差はtree−deque、率は平均値の比。検定の標本は10個のblock内対応差、両側t検定と12比較族のHolm補正。CIは差の個別95%区間で、同時信頼区間ではない。非有意は同等性の証明ではない。

| 信号 | ms | frame/callback | deque ns/frame | tree ns/frame | tree相対差 | 差 ns/frame [95%CI] | Holm p | 判定 |
|---|---:|---:|---:|---:|---:|---|---:|---|
| music | 5 | 16 | 8.712 | 13.003 | +49.25% | +4.291 [+4.158, +4.425] | 1.92176409e-13 | treeが遅い |
| music | 5 | 64 | 8.454 | 12.881 | +52.36% | +4.427 [+4.352, +4.502] | 2.2070484e-15 | treeが遅い |
| music | 5 | 256 | 8.429 | 12.776 | +51.57% | +4.347 [+4.291, +4.402] | 3.15950638e-16 | treeが遅い |
| music | 10 | 16 | 8.806 | 14.117 | +60.31% | +5.311 [+5.102, +5.520] | 7.29659567e-13 | treeが遅い |
| music | 10 | 64 | 8.622 | 13.917 | +61.42% | +5.295 [+5.190, +5.400] | 6.17565804e-15 | treeが遅い |
| music | 10 | 256 | 8.525 | 13.910 | +63.17% | +5.385 [+5.298, +5.473] | 2.2070484e-15 | treeが遅い |
| stress | 5 | 16 | 7.269 | 12.941 | +78.04% | +5.672 [+5.579, +5.766] | 2.2070484e-15 | treeが遅い |
| stress | 5 | 64 | 7.295 | 12.844 | +76.06% | +5.549 [+5.382, +5.715] | 1.92176409e-13 | treeが遅い |
| stress | 5 | 256 | 7.211 | 12.795 | +77.45% | +5.585 [+5.495, +5.675] | 2.2070484e-15 | treeが遅い |
| stress | 10 | 16 | 7.230 | 14.032 | +94.08% | +6.802 [+6.691, +6.912] | 2.2070484e-15 | treeが遅い |
| stress | 10 | 64 | 7.207 | 13.923 | +93.19% | +6.716 [+6.613, +6.820] | 1.63350196e-15 | treeが遅い |
| stress | 10 | 256 | 7.240 | 13.865 | +91.50% | +6.625 [+6.557, +6.693] | 4.71410353e-17 | treeが遅い |

[[logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/primary-performance.png|alt=主DSP平均]]

全12比較の[平均・SD・中央値・最小/最大・対応差・t値・df・p値・95%区間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/statistics.md.txt)も表形式で保存した。Shapiro pとlag-1は小標本の補助診断であり、正規性や独立性の証明には使わない。

## 別passのcallback診断

主計時後にreset＋2秒準備をやり直し、各callbackをInstantで囲んだ。durationの保存は計時外、集計は全callback終了後。全出力指紋は主計時と一致する。同じ入力・出力・chunk・black_box・時計呼出しでcopyだけを行うbypass診断も保存し、時計とコピーの参考費用として示す。差引きによる補正はしない。このpass順は全条件で固定である。

下表は各試行のmean/p99/observed maximumを先に求め、その10個の中央値をµsで示す。p99はnearest-rank。bypassは両方式に付属する20試行の平均値の中央値。図の棒は試行集約値の最小〜最大であり、数千callbackを独立標本とした検定ではない。観測最大にはOS割込み・時計・キャッシュ等も含まれ、deadlineやWCETの保証にはならない。

| 信号 | ms/B | deque mean | deque p99 | deque max | tree mean | tree p99 | tree max | bypass mean |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| music | 5/16 | 0.159 | 0.263 | 2.483 | 0.232 | 0.236 | 2.397 | 0.011 |
| music | 5/64 | 0.560 | 0.854 | 2.737 | 0.845 | 0.858 | 2.376 | 0.033 |
| music | 5/256 | 2.157 | 3.059 | 4.191 | 3.296 | 3.347 | 6.667 | 0.109 |
| music | 10/16 | 0.160 | 0.272 | 2.253 | 0.250 | 0.255 | 1.944 | 0.011 |
| music | 10/64 | 0.565 | 0.880 | 1.585 | 0.915 | 0.930 | 3.104 | 0.034 |
| music | 10/256 | 2.209 | 3.099 | 3.526 | 3.572 | 3.627 | 6.160 | 0.109 |
| stress | 5/16 | 0.135 | 0.256 | 2.200 | 0.232 | 0.236 | 2.459 | 0.011 |
| stress | 5/64 | 0.485 | 0.608 | 3.678 | 0.845 | 0.861 | 3.018 | 0.034 |
| stress | 5/256 | 1.880 | 2.036 | 3.658 | 3.299 | 3.358 | 5.761 | 0.109 |
| stress | 10/16 | 0.135 | 0.369 | 0.403 | 0.250 | 0.255 | 2.204 | 0.011 |
| stress | 10/64 | 0.482 | 0.706 | 2.820 | 0.914 | 0.930 | 3.122 | 0.034 |
| stress | 10/256 | 1.880 | 2.042 | 4.151 | 3.585 | 3.648 | 7.676 | 0.111 |

[[logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/callback-performance.png|alt=callback診断]]

全10試行中の最大観測時間も別に示す。表の単位はµs。最大値を平均や中央値へ置き換えず保存する一方、割込みを含む単発観測を方式固有の実行時間上限とは解釈しない。

| 信号 | ms/B | deque全試行最大 | tree全試行最大 |
|---|---|---:|---:|
| music | 5/16 | 19.492 | 10.968 |
| music | 5/64 | 5.785 | 16.441 |
| music | 5/256 | 15.383 | 22.592 |
| music | 10/16 | 21.428 | 20.812 |
| music | 10/64 | 25.093 | 21.040 |
| music | 10/256 | 15.972 | 12.584 |
| stress | 5/16 | 20.827 | 19.026 |
| stress | 5/64 | 25.530 | 25.450 |
| stress | 5/256 | 24.725 | 15.426 |
| stress | 10/16 | 19.456 | 20.680 |
| stress | 10/64 | 17.169 | 26.982 |
| stress | 10/256 | 23.520 | 23.090 |

最初のblock・先頭128callbackを固定して示した波形状の図も保存した。縦線は既知のspikeが入るcallback位置で、代表試行を結果から選び直していない。

[[logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/callback-prefix.png|alt=callback先頭列]]

## 費用・遅延と選択上の意味

state_bytesはコンポーネント本体と保持bufferの容量であり、共通入力・出力配列は含まない。両候補の音声遅延は同じで、treeへ変更しても音響方式は変わらない。

| lookahead ms | deque bytes | tree bytes | latency samples |
|---|---:|---:|---:|
| 5 | 9,792 | 10,032 | 240 |
| 10 | 19,392 | 19,888 | 480 |

今回のtreeは主DSP平均が49.3〜94.1%長くなった。一方、B16の4条件では、各試行p99の中央値がdequeより6.1〜31.0%短かった。[丸め前の中央値と割合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/comparison-summary.json)から計算した値である。これは別passの記述統計であり、主DSP平均に対する対応t検定の結論とは区別する。B64/256では同じp99上の利点は見られず、入力依存の集中処理がブロックへどう収まるかによって判断が変わる。

平均の軽さ、瞬間の操作数、実測callback分布は別の判断材料である。treeは根までの固定段数を持つ一方で、毎sampleの比較・書込みを増やす。dequeは平均費用が小さくても、入力列によって削除処理が集中する。この試験のmusic/stress・buffer・CPUで観測した差を、全入力・全環境の優劣へ広げない。

## 再現資料と一次資料

[全性能生値・全callback duration（gzip圧縮JSON）](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX08-performance.json.gz)、[callback試行集約](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/callback-summary.json)、[240実行・全durationの監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/performance-audit.json)、[事前計画](Effects-Limiter-Maximum-Methods-Plan-2026-11-06)、[固定条件JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/performance-plan.json)、[source/binary登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/registration.json)、[追加調査時の環境](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-environment.json)、[集計・図・本文の生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/report.py)、[音声・操作数の生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/analyze_audio.py)、[再現アーカイブ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/maximum-methods-reproduction.tar.gz)。圧縮JSONを展開すると全240実行・全callback時間を取得できる。再現アーカイブには展開済みの元JSONを収録する。

[独立展開からのビルド・8テスト・音声・全統計・図表の再現照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/maximum-methods-extraction.json)と、[gzip展開後の元JSON一致](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/maximum-methods-gzip.json)を記録した。[独立監査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/audit_package.py)から同じ手順を実行できる。

Daniel Lemire, *Streaming Maximum-Minimum Filter Using No More than Three Comparisons per Element*, Nordic Journal of Computing 13(4), 328–339, 2006。[著者公開版](https://arxiv.org/abs/cs/0610046)。Proposition 2の比較数上限はn要素全体で3n以下という意味で、各1更新が3回以下という主張ではない。今回のmax-only dequeは同論文の同時min/max方式そのものではなく、独立した構造として操作数を記録した。

[Limiter方式比較](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-Comparison-2026-11-05)へ戻る。
