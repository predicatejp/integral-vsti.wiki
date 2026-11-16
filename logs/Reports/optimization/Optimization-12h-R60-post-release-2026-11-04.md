# R60: 発音終了後のVoice系列処理

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

発音終了後の定常負荷を66.56〜86.23%削減した。一方で、通常演奏の3条件に0.34〜2.09%の有意な悪化があり、この形での採用は推奨しない。状態と音声は全比較でビット一致した。

Filter=NoneでAmpとCutoffの両エンベロープが停止したVoiceについて、系列先頭の通常処理を維持し、残りをゼロで埋める候補を評価した。現在のVoiceは使用済み枠を保持するため、release後も入力・エンベロープ・バイパス処理を反復する。この反復の省略が課題である。

比較元は `0ff42a745a5ca7d50d4e41b2525bf13f17aca6a8`。候補は [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/candidate.patch) の10行追加だけで、新しい状態・依存・公開APIはない。性能比較はこの候補の追加効果を測る。

## 状態と音声の条件

先頭の通常生成で停止・設定変更・Filter=Noneの履歴消去を反映した後、Filter=None、Amp/Cutoff両Envelopeがinactive、Osc1入力activeもfalseの4条件を確認する。Osc1入力の条件は、先頭のupdateでreleaseが終わった瞬間を除くためである。この瞬間は次の通常処理で入力activeをfalseへ同期する必要がある。片方のエンベロープが動いている場合も既存経路を続ける。

停止済みエンベロープの時計は進まず、次のNote Onは通常の先頭処理で現在値0から開始する。Filterが有効な場合はIIR残響を継続する。Distortionはこの系列処理の外側にあり、ゼロ入力でも既存の履歴処理を実施する。

## 精度

| 比較 | 条件数 | チャンネルサンプル数 | f64最大絶対差 | f32最大絶対差 | ビット差 |
|---|---:|---:|---:|---:|---:|
| 標準演奏・オートメーション | 69 | 51,915,600 | 0 | 0 | 0 |
| 高負荷・急速な設定変更 | 12 | 9,028,800 | 0 | 0 | 0 |
| 可変長・系列境界 | 9 | 6,771,600 | 0 | 0 | 0 |

各条件は44.1/48/96 kHz・6秒。符号付きゼロも一致した。比較時の時刻補正や振幅補正は行っていない。

[[logs/assets/optimization-12h-2026-11-04/R60-post-release/audio-standard/absolute-error.png|alt=標準条件の絶対誤差]]

さらに44.1/44.1005/48/96 kHz、3位相モード、5波形、4種類の独立release設定を組み合わせた240設定について、122,880区間・10,068,720frameを比較した。Voice以下の全フィールドを再帰的に読み、f64は`to_bits()`、共有テーブルは参照先の数値metadataを比較した。paddingは読んでいない。Envelopeの時計・pending・3発振器の位相と乱数・FilterとDistortion履歴を含め、区間末尾の全状態が一致した。停止後の再発音、同時刻のStop→On→Off、片方のEnvelopeだけの終了、無効レート・無効設定からの復帰を含む。

Polyphonyの32→1→32への変更も独立に確認した。4レート×3位相モード、12,288区間・1,011,492frameについて、未使用枠も含む全32VoiceとSynthesizer全体の状態・出力がビット一致した。停止・Polyphony再拡大後の遅延RESET、後続の同時刻Note On→Off、空系列と奇数長を含む。結果は [synth-state-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/synth-state-precision.json) に保存した。

## 性能の事前固定条件

標準23条件と発音終了後6条件を独立したfamilyとし、各10ブロック、変更前後とケースの無作為順、各実行burn-in最低10 ms、ブロック間3秒、48 kHz、ホスト256sample、準備2秒後に4秒分の音声生成を測る。対応のあるt検定とfamily内のHolm補正を用いる。乱数seedは標準62060、発音終了後62061。外れ値を除かず、すべての測定を保存する。

発音終了後の6条件はSine/1Voice、Saw/1Voice、Saw/8Voice、Noise/8Voice、Noise/32Voice、Sine/32Voice。全枠を発音させ0.1秒でNote Off、100ms release後に定常負荷を測る。Unison=1、Detune=0、Filter=None、Clipper=None、Osc1のみ0dB、Master=-6dBとする。この6条件の短縮率は、通常演奏の短縮率と分けて示す。

## 性能結果

| Family | 有意改善 | 有意悪化 | 差未検出 |
|---|---:|---:|---:|
| 標準23条件 | 1 | 3 | 19 |
| 発音終了後6条件 | 6 | 0 | 0 |

標準条件ではPhase Mod Bellが5.65%短縮した。一方、Sine Monoが2.09%、Saw Chordsが0.44%、Hard Leadが0.34%増加した。すべて事前固定した同じ23条件のHolm補正後の判定であり、不利な条件や外れ値は除いていない。

[[logs/assets/optimization-12h-2026-11-04/R60-post-release/standard-performance.png|alt=標準23条件の処理時間差]]

| 発音終了後の条件 | Before ns/frame | After ns/frame | 変化 |
|---|---:|---:|---:|
| Sine・1Voice | 4.1308 | 1.3811 | −66.56% |
| Saw・1Voice | 4.1510 | 1.3790 | −66.78% |
| Saw・8Voice | 26.6990 | 4.3143 | −83.84% |
| Noise・8Voice | 26.5211 | 4.3816 | −83.48% |
| Noise・32Voice | 103.1957 | 14.2083 | −86.23% |
| Sine・32Voice | 102.9123 | 14.2290 | −86.17% |

[[logs/assets/optimization-12h-2026-11-04/R60-post-release/post-release-performance.png|alt=発音終了後の処理時間差]]

停止済みVoiceの反復を省く効果は大きいが、発音中にも区間単位の条件確認が加わる。この追加費用を通常演奏へ波及させないことが残る課題である。観測した差だけから、分岐命令・コード配置など個別の原因は確定できない。

平均・標準偏差・対応差の95%区間・t値・Holm p値は [統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/statistics.md.txt)、各ブロックの実行順と全測定値・source/binary hashは [standard-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/standard-paired.json)、[post-release-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/post-release-paired.json) に保存した。

再現条件とパッチは [pre-registration.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/pre-registration.json)、[candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/candidate.patch)、全数値結果は [precision-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/precision-summary.json) と各比較の `audio.json` に保存した。

## 添付資料

- [再現スクリプト・測定時ソース・固定条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/reproduction.tar.gz)
- [製品の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/candidate.patch)
- [Voice全状態の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/state-precision.json)
- [Synthesizer全状態の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/synth-state-precision.json)
- [標準69条件の全精度結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/audio-standard/audio.json)
- [急変12条件の全精度結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/audio-stress/audio.json)
- [可変長9条件の全精度結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R60-post-release/audio-batch/audio.json)
