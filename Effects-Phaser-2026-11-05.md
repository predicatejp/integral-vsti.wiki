# Phaser比較調査

[調査索引](Effects-2026-11-05) / [Phaser](Effects-Phaser-2026-11-05)

[エフェクタ調査全体](Effects-2026-11-05)

Phaserはオールパスの位相と原音の干渉でノッチを動かす。段数やQで形を選び、LFO・ステレオ位相・帰還で動きを作る。固定特性が同じ実現形式でも、パラメーター変化時の状態とエネルギーは異なる。

- [方式と計算式](Effects-Phaser-Methods-2026-11-05)
- [音響実験と図](Effects-Phaser-Experiments-2026-11-05)
- [CPU・メモリ・遅延を含む比較](Effects-Phaser-Comparison-2026-11-05)
- [公開一次資料](Effects-Phaser-References-2026-11-05)

初回試作では正規化Latticeの固定6段処理がDF1より軽く、係数急変時のエネルギー保存も確認できた。毎sample係数生成では費用が逆転するため、構造と係数更新方法を別々に比較する。二次オールパスはQを追加でき、同じノッチ数でも異なる音響設計になる。

既知LFOの64sample係数補間は、単なる保持より小さい音響差で係数計算を削減した。二次SchurはQと正規化状態を両立する。帰還遅延・Dryの取り出し位置・左右LFO位相は、それぞれノッチやモノ合成を変える独立した設計軸として比較した。

[再現手順と独立試作ソース](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/REPRODUCE.md) · [再現アーカイブ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/eq-phaser-reproduction.tar.gz)

[アーカイブSHA256](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/eq-phaser-reproduction.sha256) · [各ファイルのhash一覧](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/reproduction-manifest.json)

[独立展開からの再現監査](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/reproduction-audit.json) · [ビルド・機能検証ログ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/reproduction-audit.log)

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
