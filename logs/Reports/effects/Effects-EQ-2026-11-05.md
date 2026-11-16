# EQ比較調査

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[現行EQの位相周波数特性（帯域別・3段合成の図）](Effects-EQ-Phase-2026-11-07)

[調査索引](Effects-2026-11-05) / [EQ](Effects-EQ-2026-11-05)

[エフェクタ調査全体](Effects-2026-11-05)

EQの選択は、処理の軽さ、操作中の挙動、低域の数値精度、位相と遅延、高域の形状を分けると判断しやすい。固定設定で同じ周波数特性のDF1・TDF2・SVFでも、係数を変更した瞬間の挙動は異なる。

- [方式と計算式](Effects-EQ-Methods-2026-11-05)
- [音響実験と図](Effects-EQ-Experiments-2026-11-05)
- [CPU・メモリ・遅延を含む比較](Effects-EQ-Comparison-2026-11-05)
- [公開一次資料](Effects-EQ-References-2026-11-05)

固定3段の試作ではTDF2が最も軽かった。一方、DC入力でBellを変更するとTDF2に過渡が現れ、SVFでは低域f32精度にも有利な結果が得られた。線形位相FIRは別の選択軸で、タップ数・遅延・狭帯域の近似誤差を合わせて判断する。

追加実験では、固定時に安定なDF1/TDF2でも急な係数切替で発散する条件を確認した。SVFは無入力時に同じ状態座標でノルム非増加（非拡大）の性質を持ち、既知LFOの係数補間とも組み合わせられる。FIRはFFT分割で処理負荷を減らせる。本試作の逐次FFT入口はPサンプルの信号遅延を持ち、完成した入力blockを処理する入口のスケジュールと区別する。最小位相化は振幅をほぼ保ちながら前鳴りを減らす別の選択となる。f32化はメモリを減らしたが、速度は構造と生成命令に依存した。

[再現手順と独立試作ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/REPRODUCE.md.txt) · [再現アーカイブ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/eq-phaser-reproduction.tar.gz)

[アーカイブSHA256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/eq-phaser-reproduction.sha256) · [各ファイルのhash一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/reproduction-manifest.json)

[独立展開からの再現監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/reproduction-audit.json) · [ビルド・機能検証ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/reproduction-audit.log)

## 目的から比較資料を選ぶ

固定の振幅特性、操作中の応答、位相・遅延を別々に選ぶ。同じBellの数値設定でも、高域の設計式や係数変更時の状態によって音は変わる。

| 音響目的 | 候補・比較の種類 | 音・操作の違い | 処理・状態・遅延の交換条件 | 根拠Wikiページ |
| --- | --- | --- | --- | --- |
| 小さいIIRでBell・Shelfを構成する | DF1 / TDF2 / TPT SVF混合【固定時の実装比較・時変の音響方式】 | 固定応答を揃えた比較と、操作中の過渡を分ける。DC入力のBell変更ではTDF2の状態に由来する過渡が出た | 固定3段のCPU・状態量と、連続更新時の費用を比較する。各方式の追加アルゴリズム遅延は0samplesで、周波数別の位相は持つ | [EQ01・EQ03：同じ応答と操作差](Effects-EQ-Experiments-2026-11-05)、[EQPH01-C3S：CPU](Effects-EQ-Comparison-2026-11-05) |
| 低域・高Qまで必要な精度を選ぶ | f64 / 係数設計f64・状態演算f32【近似・精度】 | 通常Toneの差と20 Hz・高Qでの感度を分ける。試験ではf32直接形の低域誤差がSVFより大きかった | f32の保存量削減、構造・コード生成に依存する速度、帯域別誤差を併せて選ぶ。通常設定の小さい差で端の条件を代表させない | [EQ04・EQ11：精度](Effects-EQ-Experiments-2026-11-05)、[EQPH05/06-C3S：CPUとSLP](Effects-EQ-Comparison-2026-11-05) |
| 連続操作の追従と安定性を選ぶ | 毎sample設計 / 係数保持 / 線形補間、状態構造【近似・精度・音響方式】 | 保持・補間の参照は同じ形式の毎sample設計。近似差が小さいことと、参照形式自身の過渡が小さいことは別。固定極が安定でも急速な反復切替では発散する診断条件がある | 係数更新間隔・補間状態と費用を交換する。通常の既知LFO試験と、時変安定性の診断を分けて判断する | [EQ08・EQ10・EQ12：切替と補間](Effects-EQ-Experiments-2026-11-05)、[EQPH04-C3S：更新費用](Effects-EQ-Comparison-2026-11-05) |
| 高域Bellの裾と帯域幅を選ぶ | 双一次変換 / Nyquistゲイン指定【音響方式】 | 同じ数値のQと同じ物理帯域幅では比較条件が異なる。Nyquistで0 dBへ戻す形と、指定したゲインへ接続する形を選ぶ | 係数設計の有効帯域と、0 dB近傍の数値処理を一緒に決める。目標形状への近さを、そのまま音の優劣としない | [EQ05：高域形状、EQ14：数値条件](Effects-EQ-Experiments-2026-11-05)、[設計式](Effects-EQ-Methods-2026-11-05) |
| 位相と時間方向の響きを選ぶ | IIR / 線形位相FIR / 最小位相FIR【音響方式】 | 線形位相は一定群遅延、最小位相化は応答の時間分布を変える。線形FIRと振幅を揃えた最小位相FIRでも、IIR目標への近似誤差は残る | FIRの長さ・狭帯域精度・前側のリンギング・群遅延を比較する。タップ数だけから最小位相版の遅延を決めない | [EQ02・EQ09・EQ13：設計・位相・聴取](Effects-EQ-Experiments-2026-11-05) |
| 選んだFIRを所定の出力時刻で計算する | 対称直接和 / FFT分割 / Hybrid / 2段分割【実装】 | 同じIRと出力時刻を揃えた比較なので、振幅設計や位相方式は変わらない | IR長・分割長・履歴量・callbackの出力スケジュールを比較する。FIR固有の群遅延と分割実装の追加待ち時間を足し分け、整合した入力blockを同じcallbackで返す方式も参照する | [EQPH03-C3S：同一IRの計算法](Effects-EQ-Comparison-2026-11-05)、[RV17：callback入口と出力時刻](Effects-Reverb-RV17-2026-11-05) |

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
