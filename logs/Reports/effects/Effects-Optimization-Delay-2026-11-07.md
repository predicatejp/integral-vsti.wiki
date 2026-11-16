# Delay: 読出し位置とクロスフェードの計算削減

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

<!-- GENERATED:final-results:BEGIN -->
## 元draftを維持した対照測定

元draft `de8708e21f2f138f10826a200f1f60a028b159ad` と最終候補 `de8708e21f2f138f10826a200f1f60a028b159ad` を新しい固定seedの16対応ブロックで比較した。今回の最適化候補は採用せず、元draftを維持した。新旧ラベルには同じバイナリを使い、時間変動のA/A対照として測定した。表の差を最適化率として扱わない。全425比較にHolm補正を適用した。

各値は平均±標本SD。時間はns/stereo frame、差は最終−元。CIは対応差のpointwise 95%信頼区間。

| 48 kHzの条件 | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| コンポーネント固定On | 3.609 ± 0.040 | 3.600 ± 0.041 | -0.00926 ± 0.060 | [-0.041, +0.023] | -0.617 (15) | 1 |
| 音源全体・Saw chords On | 190.825 ± 0.210 | 190.831 ± 0.164 | +0.0064 ± 0.310 | [-0.159, +0.171] | 0.083 (15) | 1 |

[全425条件の統計表](Effects-Optimization-Statistics-2026-11-07)では各条件のブロック数と検定統計量を表示する。

正式比較の測定区間での最大絶対誤差は `0`。測定区間の相対誤差RMSの最悪値は 測定区間のRMS差0または参照無音。個別の境界・尾部試験は下記の探索記録に分けて示す。

![Delay formal comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/figures/delay-cases.png)

[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/measurements.csv) · [波形誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/audio-audit.json)

調査開始時draftからの変更量は追加0行・削除0行（試験を含む）。
<!-- GENERATED:final-results:END -->

[全体の比較・試聴ZIP](Effects-Optimization-2026-11-07) / [試作の仕様](Effect-Prototypes-Delay-2026-11-06) / [draft PR #71](https://github.com/predicatejp/integral-vsti/pull/71)

## 課題

元の試作 `de8708e` は、遅延時間が固定でも読出しのたびにサンプル位置を整数部と小数部へ分解していた。時間変更中は2つの読出し位置を使うため、その換算も2回必要になる。さらに50 msのクロスフェード幅は固定なのに、毎サンプル除算して重みを計算していた。

初回候補 `2ebb244` は、遅延位置を `(整数サンプル数, 補間係数)` として時間変更時に保存する。フェード幅の逆数はレート設定時に求め、音声処理では乗算する。時間指定・テンポ同期・50 msの2点クロスフェード・Feedback・Ping Pong・Mixは元の方式を保つ。

## 独立した比較

48 kHz、4秒分の生成、10ブロック、各実行100 ms以上のburn-in、ブロック間5秒、順序無作為化。下表は探索用コンポーネント測定の平均値で、音源全体の改善率とは区別する。

| 条件 | 元の試作 ns/frame | 初回候補 ns/frame | 対応平均差 |
| --- | ---: | ---: | ---: |
| 固定333.333 ms | 3.706 | 3.175 | −14.33% |
| 1 ms・Feedback 95% | 3.724 | 3.325 | −10.72% |
| テンポ変更 | 5.850 | 4.184 | −28.48% |
| 遅延時間変更 | 5.677 | 3.964 | −30.17% |
| Feedback/Mix変更 | 3.784 | 3.254 | −14.02% |
| On/Off・Ping Pong切替 | 2.639 | 2.388 | −9.54% |
| resetを挟む処理 | 3.605 | 3.060 | −15.12% |

初回候補のサンプル処理を逆アセンブルすると、静的命令数は219から179、float→int換算は4から0、除算は1から0となった。命令数は実行時間そのものではなく、削除できた処理の確認に用いた。

f32リングも比較した。履歴容量は半減し、音声誤差は許容範囲に収まるが、単独適用では固定処理が約4.7%遅くなった。換算キャッシュとの組合せは元より速いものの、条件ごとの利益が揃わないため、初回の統合候補にはf64リングを選んだ。

Feedback/Mixのみの変更で時間換算を省く案も保存した。分岐を増やした効果が明確でないため、初回候補には加えていない。

## 音声・状態の検証

44.1 / 48 / 88.2 / 96 / 192 / 384 kHzで、固定・短時間・同期・時間/テンポ変更・Feedback/Mix変更・切替・reset・30秒の尾部・無音を比較した。f64の3候補は198比較すべて合格し、最大絶対差は1.11×10⁻¹⁶、最悪の相対RMS誤差は−321.8 dBだった。参照が無音の場合は相対値を使わず、無音が維持されることを確認した。

f32の2候補は132比較すべて合格し、最大絶対差7.83×10⁻⁸、最悪の相対RMS誤差−142.9 dBだった。これらは区間全体の誤差であり、微小な尾部だけの相対誤差とは区別する。

有効な遅延範囲では整数部と小数部の組が元のf64位置と一意に対応するため、変更検出とフェード開始・終了サンプルは保たれる。フェード最終点の逆数乗算には最大1 ULP程度の丸め差があり、波形比較で評価した。prepareの検証・確保失敗時には元の状態を保つ。

## 第2段階: 状態を減らす案と算術の組替え

初回候補を基準に、リング非空の確認を共通化、fadeカウンタのu32化、要求時間のStateからの除去、Mixの加重和化、読出し補間の加重和化を独立に比較した。396件の音声比較は全て許容範囲だったが、単純なソース量削減が速度改善には結びつかなかった。

![Delay追加候補](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay-stage2/delay-stage2-cpu.png)

fadeのu32化は時間変更時に約32〜36%増加し、要求時間のローカル化は約76〜86%増加した。補間係数の補数を追加保存して加重和を作る案も遅くなった。非空確認はテンポ変更だけ約4%短縮したが、通常固定時には明確な利益がなかった。この段階の候補は採用しない。

[全40条件の統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay-stage2/result/comparisons.csv)と[音声照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay-stage2/audio-audit.json)を保存した。第3段階では追加Stateを持たない補間式と、小さい補助関数だけへのinline指定を分離して調べる。

## 第3段階: 補助関数と補間式

小さい読出し・時間換算関数へのinline指定、追加Stateを持たない加重和補間、その組合せを32比較・10対応ブロックで評価した。330条件の音声比較は通過した。inline単独には補正後の明確な利点がなく、加重和はテンポ・時間変更で約2%悪化した。いずれも採用しない。

![Delay第3段階](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay-stage3/result-cpu.png)

[全32比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay-stage3/result/comparisons.csv)。

## 実験記録

- [全対応差・t検定・Holm補正](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay/result/comparisons.csv)
- [各測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay/result/measurements.csv)
- [f64波形比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay/audio-audit.json)
- [f32波形比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay/audio-audit-f32.json)
- [アセンブリ比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/delay/assembly.json)
- [全ソースと再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reproduction-final.tar.gz)

## 統合時の追加探索

Clipper=Noneの後段ループで追加FXのOn/Off判定をループ外へ移す案を比較した。Mix操作は元draft比+0.914%で有意に増加したため、最終確認には元draftを維持する。別の条件の短縮でこの増加を相殺しない。

![Delayの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/delay-cpu.png)

左は元draft比、右はround2比。全164比較を1つの族とするHolm補正、10対応ブロック。横軸の負値は短縮、灰色は差未検出を表す。

[共通の比較条件・有意な悪化全6件・最終確認の方針](Effects-Optimization-Shared-2026-11-07#追加探索)・[全比較と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/RESULTS.md.txt)。

<!-- GENERATED:artifacts:BEGIN -->
## 試聴用バイナリと操作盤

バージョンは`dev-de8708e21f2f138f10826a200f1f60a028b159ad`。

![Delay GUI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/gui/delay-gui-panel.png)

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[検証ログと各stageのcommit](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/results.json) · [ZIP・GUIのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/artifacts.json)
<!-- GENERATED:artifacts:END -->
