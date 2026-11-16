# Delay・Chorus・Flanger：再現資料と比較条件の監査

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

4つの性能族は計104条件を各10ブロック測定した。計測runner・統計コード・plan・実測バイナリのSHA-256を結果と照合し、全て一致した。DM01／DM06／DM11／DM12の全104条件を、それぞれ同じ条件のまま3秒burn-inで独立確認し、初回と別の記録として保持した。音響分析の入力・LFO seed・時間軌跡は固定ソースへ収録する。

## 資料

- [再現ソース・数値記録・図のarchive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/reproduction/delay-modulation-reproduction.tar.gz)
- [実行手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/REPRODUCE.md.txt)
- [archiveの指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/reproduction/archive.json)
- [収録ファイルの指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/reproduction/archive-members.json)
- [大きいNPZ/WAV原データの指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/reproduction/raw-data-manifest.json)
- [リンク・固定source・正式測定の照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/reproduction/audit.json)
- [参考資料9種類の著者・年・題名の照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/references/bibliography-audit.json)
- [独立展開後のビルド・回帰試験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/reproduction/extracted-build.json)
- [文面修正時の数値コード・測定値の同一性監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/reproduction/document-update-audit.json)
- [文面修正監査のコード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/audit_dm_document_update.py)
- [最終確認資料の独立展開・再生成監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/reproduction/confirmation-package-audit.json)

archiveから独立したディレクトリへ展開し、固定4ソースの6バイナリ、4つの音響probe、2つのunit-testバイナリをビルドした。unit test計8件と、DM11の全出力・最終状態を比較する分割条件計144件が成功した。大きい音響NPZ/WAVは各実験ページのassetとして保持し、archiveのコードから全入力とともに再生成できる。

文面修正監査は、説明条件と文献URLを整えた2版のarchiveを比較した記録である。全Rustソース・数値記録・図は同一で、文献URLを加えたPythonも冒頭docstringを除く構文木が一致した。監査JSONには同Wikiの履歴コミット、assetパス、比較した両archiveのSHA-256を保存した。

## 性能族の境界

| 族 | 条件数 | 事前比較数 | 数値型・格納 | 浮動小数点環境 |
|---|---:|---:|---|---|
| DM01 | 44 | 46 | f64、全出力 | 起動環境を継承、明示変更なし |
| DM06 | 18 | 15 | f64、全出力 | 全runでMXCSR=0x1f80 |
| DM11 | 30 | 35 | f64／音声f32・制御f64、全出力／再利用 | FTZ/DAZ on |
| DM12 | 12 | 10 | f64／音声f32・制御f64、出力再利用 | FTZ/DAZ on/offを分離 |

各族の同一ブロック内で比較し、異なる族の絶対CPU値をそのまま実装差の改善率へ置き換えない。共通のcooldownはdriftを減らす操作であり、ブロックの統計的独立性を保証するものではない。全試行を保存し、外れ値を除外していない。

## 固定値と動く値

DM01/DM06の固定Delayは375 ms＋0.37 sample、feedback 0.6、Mix 50%。Chorus2は20±2 ms、0.7 Hzを基準に比率1／0.83、feedback 0。Flangerは2.5±2 ms、0.25 Hz、feedback 0.7。これらは補間器だけでなくLFO・tap数・読出し位置も異なるため、固定DelayとChorusのCPU比を「係数変更だけの費用」とはしない。

同一構成内でCubic Farrow／直接係数やallpass構造を比較するDM06は、固定値と時変値における実装式の交換条件を評価する。固定値はコンパイラーが係数を再利用できる一方、変調中は位置・係数が更新される。補間次数や式の項数だけでは性能順位を決められない。

## 入力・精度・観測の境界

DM11のf32混合版は、同じf64入力生成式を最後にf32へ丸める。音声差は入力量子化を含む系全体の差である。f32で全ての位置計算を行う方式との比較ではない。f64版とDM01の出力は12条件・各6秒で数値一致したが、構成の抽出やFTZ/DAZ設定も変わるためCPUの横断比較はしない。

出力再利用では全入力ストリームを継続し、毎ブロックの出力をblack_boxへ渡す。計時後の観測量は最後のブロックだけになるため、全出力・最終状態の一致を別の分割試験で確認した。bypassの時間をDSPから差し引かない。

DM03の解析式参照はhost rateで直接sampleした時間変換であり、そのモデルのaliasを含む。DM09は16倍rateで時間変換した後に理想LPFを通す参照を別に用意した。DM12は極小tailの扱い、DM14は意図的にtap周期と操作周期を揃えた帰還の対照であり、通常入力の音色順位を与える試験ではない。

[Delay](Effects-Delay-2026-11-05) · [Chorus](Effects-Chorus-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05)
