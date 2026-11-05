# EQ比較調査

[調査索引](Effects-2026-11-05) / [EQ](Effects-EQ-2026-11-05)

[エフェクタ調査全体](Effects-2026-11-05)

EQの選択は、処理の軽さ、操作中の挙動、低域の数値精度、位相と遅延、高域の形状を分けると判断しやすい。固定設定で同じ周波数特性のDF1・TDF2・SVFでも、係数を変更した瞬間の挙動は異なる。

- [方式と計算式](Effects-EQ-Methods-2026-11-05)
- [音響実験と図](Effects-EQ-Experiments-2026-11-05)
- [CPU・メモリ・遅延を含む比較](Effects-EQ-Comparison-2026-11-05)
- [公開一次資料](Effects-EQ-References-2026-11-05)

固定3段の試作ではTDF2が最も軽かった。一方、DC入力でBellを変更するとTDF2に過渡が現れ、SVFでは低域f32精度にも有利な結果が得られた。線形位相FIRは別の選択軸で、タップ数・遅延・狭帯域の近似誤差を合わせて判断する。

[再現手順と独立試作ソース](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/REPRODUCE.md) · [再現アーカイブ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/eq-phaser-reproduction.tar.gz)

[アーカイブSHA256](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/eq-phaser-reproduction.sha256) · [各ファイルのhash一覧](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/reproduction-manifest.json)
