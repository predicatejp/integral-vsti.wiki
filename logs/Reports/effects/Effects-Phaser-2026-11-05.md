# Phaser比較調査

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Phaser](Effects-Phaser-2026-11-05)

[エフェクタ調査全体](Effects-2026-11-05)

Phaserはオールパスの位相と原音の干渉でノッチを動かす。段数やQで形を選び、LFO・ステレオ位相・帰還で動きを作る。固定特性が同じ実現形式でも、パラメーター変化時の状態とエネルギーは異なる。

- [方式と計算式](Effects-Phaser-Methods-2026-11-05)
- [音響実験と図](Effects-Phaser-Experiments-2026-11-05)
- [CPU・メモリ・遅延を含む比較](Effects-Phaser-Comparison-2026-11-05)
- [公開一次資料](Effects-Phaser-References-2026-11-05)

初回試作では正規化Latticeの固定6段処理がDF1より軽く、係数急変時のエネルギー保存も確認できた。毎sample係数生成では費用が逆転するため、構造と係数更新方法を別々に比較する。二次オールパスはQを追加でき、同じノッチ数でも異なる音響設計になる。

既知LFOの64sample係数補間は、単なる保持より小さい音響差で係数計算を削減した。二次SchurはQと正規化状態を両立する。帰還遅延・Dryの取り出し位置・左右LFO位相は、それぞれノッチやモノ合成を変える独立した設計軸として比較した。

[再現手順と独立試作ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/REPRODUCE.md.txt) · [再現アーカイブ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/eq-phaser-reproduction.tar.gz)

[アーカイブSHA256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/eq-phaser-reproduction.sha256) · [各ファイルのhash一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/reproduction-manifest.json)

[独立展開からの再現監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/reproduction-audit.json) · [ビルド・機能検証ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/reproduction-audit.log)

## 目的から比較資料を選ぶ

ノッチの数・幅・移動を選んだ後に、状態構造と係数更新を比較する。allpassの段数、帰還内部の遅延、Dryの取り出し位置が違う場合は、速度だけで置き換えを判断できない。

| 音響目的 | 候補・比較の種類 | 音・操作の違い | 処理・状態・遅延の交換条件 | 根拠Wikiページ |
| --- | --- | --- | --- | --- |
| ノッチの数・幅・響きを選ぶ | 一次APの段数・周波数分散 / Qを持つ二次AP【音響方式】 | 段数・Q・帰還でノッチと共鳴が変わる。一次6段と二次3段は、同じ音を計算する二つの実装という意味ではない | 段数と次数が演算・状態量を変える。固定応答図とプラック・持続コードの聴取例で、求める形を先に選ぶ | [PH01・PH06・PH12：応答と聴取](Effects-Phaser-Experiments-2026-11-05)、[方式](Effects-Phaser-Methods-2026-11-05) |
| 変調時の状態の振舞いを選ぶ | 一次DF1 / TPT / 正規化Lattice、二次TDF2 / Schur【音響方式・固定時の実装比較】 | 固定応答を揃えても、係数変更中の状態エネルギーは異なる。正規化状態の保存則は瞬間ピークの上限とは別の性質 | フィルタ本体と係数設計を分けて測る。固定Latticeの軽さと、毎sample係数設計の追加費用を同じ順位表へまとめない | [PH03・PH06・PH10：状態と帰還](Effects-Phaser-Experiments-2026-11-05)、[EQPH01/02-C3S：CPU](Effects-Phaser-Comparison-2026-11-05) |
| 周波数の掃引を小さい費用で近似する | 毎sample係数設計 / 保持 / 線形補間 / 補間後の正規化【近似・精度】 | 保持は階段状の係数、線形補間は滑らかな係数を使う。正規化は状態の保存則を保つが、厳密な周波数軌跡と一致することとは別 | 更新間隔とLFO速度に応じた音響差、端点・増分の保存、平方根などの更新費用を比較する。端点が既知のLFO試験として読む | [PH04・PH11：補間差](Effects-Phaser-Experiments-2026-11-05)、[EQPH02-C3S：更新費用](Effects-Phaser-Comparison-2026-11-05) |
| 帰還の共鳴とDryのノッチを選ぶ | 1sample帰還 / 代数解、Dryを帰還前 / 後から取得【音響方式】 | 帰還内の1sampleとDryの位置が伝達関数を変える。代数解は単なる高速化ではない | 代数解には追加計算がある。試作の外部追加遅延0samplesと、帰還内部の遅延・位相の群遅延を区別する | [PH05・PH07：帰還とDry](Effects-Phaser-Experiments-2026-11-05)、[EQPH02-C3S：費用](Effects-Phaser-Comparison-2026-11-05) |
| 左右の揺れとmonoのノッチを選ぶ | 左右同位相 / 位相差を持つLFO【音響方式】 | 位相差で左右のノッチの移動がずれ、mono合成後の帯域と音量も変わる | 左右独立状態で比較する。L/R相関、M/S量、monoの周波数応答を一緒に読む | [PH09：左右LFOとmono](Effects-Phaser-Experiments-2026-11-05) |
| 状態量と数値精度を選ぶ | f64 / 係数設計f64・状態演算f32【近似・精度】、出力バッファ再利用【実装】 | 精度変更は状態だけでなく補間係数にも影響する。出力領域の再利用はDSP履歴を保って行う比較 | f32で小さくなる保存量と、形式ごとに異なるCPU差を分ける。全区間出力保存と小さいバッファの差は、フィルタ自体の改善と混ぜない | [PH08：音声差と分割照合](Effects-Phaser-Experiments-2026-11-05)、[EQPH05-C3S：精度と出力領域](Effects-Phaser-Comparison-2026-11-05) |

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
