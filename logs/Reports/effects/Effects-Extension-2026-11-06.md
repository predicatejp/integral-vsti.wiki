# 追加3時間の比較実験（2026-11-06）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [測定規約](Effects-Protocol-2026-11-05)

追加枠は2026-11-06 10:35:21〜13:35:21 JST（[実行記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-session.json)）。次の4群を結果取得前に登録し、全108条件・92比較を測定した。

| 群 | 改善すべき課題・比較 | 条件数 | 比較数 |
| --- | --- | ---: | ---: |
| [RV18](Effects-Reverb-RV18-2026-11-05) | 畳み込みリバーブのIR切替中に、二重計算している入力FFTと履歴を共有できるか | 12 | 6 |
| [DM18](Effects-Modulation-LFO-2026-11-06) | コーラス／フランジャーのLFOで、直接sin・全周期表・四分の一周期表・回転漸化式の速度と誤差はどう違うか | 24 | 18 |
| [DX08](Effects-Limiter-Maximum-Methods-Plan-2026-11-06) | リミッター最大値探索のdequeとsegment treeで、平均時間と個別callback時間はどう違うか | 24 | 12 |
| COMMON02 | 主要8エフェクタで44.1/48/96 kHz、32/256 frameブロックの負荷・状態量・遅延はどう違うか | 48 | 56 |

CPU0に固定し、各実行3秒以上のburn-in後に4秒分の音声を計時する。各群で全条件を無作為順に実行する10ブロックを設け、ブロック間は5秒空ける。同じブロックの実行を対にし、対応のある両側t検定と群内Holm補正を用いる。平均・標準偏差・中央値・範囲・差の95%信頼区間・t値・p値を全比較について保存する。個別信頼区間は同時信頼区間ではない。

クールタイム自体が独立性を保証するわけではない。差の時系列・自己相関・分布を併せて確認する。数値結果を見て比較対象・反復数を変えず、外れ値の削除もしない。CPU計測中は他のコンパイル・数値解析・描画・圧縮を停止する。

## 追加比較から分かった交換条件

| 比較 | 今回の測定結果 | 併せて確認した点 |
| --- | --- | --- |
| IR切替の入力FFT・履歴共有 | 処理時間4.98〜19.31%短縮、状態メモリ25.00〜25.61%削減 | 同じ2つのIRを継続駆動する条件。432境界条件で出力一致 |
| LFOの直接sin→2D rotation（f64） | Chorus／Flanger全体で45.61〜49.07%短縮 | Rate変更・長期精度を別に確認。f32へ置換すると結果が異なる |
| 全周期表→四分の一周期表 | 表は32,776 B→8,200 B、処理時間は30.07〜36.98%増加 | 同じ位相解像度でも折り畳み計算の費用がある |
| Limiterのdeque→segment tree | 平均処理時間49.25〜94.08%増加。16frame時の試行別p99中央値は6.1〜31.0%短縮 | 平均・p99・観測最大値を区別。最大値は実時間締切の保証ではない |
| 2D rotation→MCF（f64） | Chorus／Flanger全体で2.13〜3.61%短縮 | Rate変更時の座標変換を含む。18条件の長期精度も比較 |
| 無音尾部のgradual→FTZ+DAZ | subnormalが残る4対で91.44〜95.85%短縮 | GainLinear対照2対は有意差未検出。全条件で音声出力はゼロ |
| レート・処理ブロック長 | 1frame当たりの費用と、実時間当たりの推定CPU割合を分離 | 同じレートの24組はブロック長を変えても音声一致 |

CPUの範囲は、各行に示した条件群における、事前登録済み比較の効果量の範囲である。p99の行は試行別要約の記述統計。速度差の対応検定・信頼区間・条件の詳細は各ページで確認できる。

## COMMON02の固定条件

各エフェクタ1方式を選び、既存実験と同じ実行ファイルを使用する。ReverbはFDN8 Householder、Delayは固定線形補間、Chorusは2tap線形補間、Flangerは線形補間、Phaserは固定6段正規化格子、EQはTDF2の3band、CompressorはPeakLog/Max、Limiterは5ms Max/Box。設定値・実行ファイルの出典は[条件一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/origins.json)、[48条件・56比較の登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/plan.json)へ保存した。

各ブロック長で48 kHz→44.1 kHz／96 kHz、各サンプルレートで256→32 frameを比較する。サンプルレート変更時は、そのレートで入力・係数・時間に応じたバッファを生成する。異なるレート間の波形一致を前提にしない。同じレートでのブロック長変更は音声指紋の一致も照合する。ns/stereo frameと実時間1秒当たりの推定処理割合を区別して表示する。

## 登録と再現資料

- [全4群の事前登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-registration.json)
- [追加枠の実行環境](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-environment.json)
- [実行スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/run_extension.py)、[独立監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/audit_extension.py)
- [変更していないブロック計測コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/run_blocks.py)、[統計計算コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/standard_statistics.py)
- [COMMON02のソース一式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/source.tar.gz)、[ソース指紋とビルド指定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/source-manifest.json)
- [保存済み結果の再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/REPRODUCE-EXTENSION.md.txt)、[解析依存のバージョン](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-analysis-requirements.txt)
- [使用した解析環境](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-analysis-environment.json)

既存の計測コードが結果へ埋め込む環境欄は初回調査時点の記録であり、この追加枠では上記の追加環境記録と対応付ける。全実行ファイル・計測コード・登録内容は測定前後にSHA-256で照合する。

## サーバ再起動後の再登録

02:18 UTCのサーバ復旧時、計測プロセスの終了とlockの解放を確認した。RV18は全10ブロックを完了していたため、その結果を保持した。DM18は8ブロック・192実行を完了した時点の記録を保存した。

DM18は同じ実装・入力・24条件・18比較で、新しいseedのDM18-R1として全10ブロックを再実行した。中断した実行は新しい検定へ混ぜず、DX08とCOMMON02は登録条件のまま完了した。

[再登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-recovery-registration.json)、[DM18-R1のplan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/lfo_methods/recovery-plan.json)、[中断時の全生値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/performance-interrupted-20261106.json)、[中断ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-interrupted-timing.log)、[登録の対応付け](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension_registration.py)、[再開スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/run_extension_recovery.py)を保存した。

## 測定結果と照合

[LFOのf32/f64長時間精度（DM19）](Effects-Modulation-LFO-Precision-2026-11-06)では、3レート・3周波数・固定／Rate操作の18条件について、両精度を1時間進めた。係数の丸めから予測した半径と実際の状態誤差を分けて比較した。単純な2D回転式のf64で得た安定性を、f32へそのまま一般化できないことを確認した。

| 群 | 完了試行 | 対応比較 | Holm p<0.05 | 開始〜終了 UTC |
| --- | ---: | ---: | ---: | --- |
| RV18 | 120 | 6 | 6 | 2026-11-06T01:58:38.192549+00:00〜2026-11-06T02:06:34.310160+00:00 |
| DM18 | 240 | 18 | 18 | 2026-11-06T02:22:03.926556+00:00〜2026-11-06T02:35:11.161533+00:00 |
| DX08 | 240 | 12 | 12 | 2026-11-06T02:35:11.550064+00:00〜2026-11-06T02:48:03.506818+00:00 |
| COMMON02 | 480 | 56 | 3 | 2026-11-06T02:48:04.506745+00:00〜2026-11-06T03:13:15.327814+00:00 |

同じ効果・設定の実装を比較するRV18/DM18/DX08と、レート・処理ブロック長を変更するCOMMON02は問いが異なる。Holm補正は登録した各群内で行っている。

[COMMON02の図と全比較](Effects-Rate-Buffer-2026-11-06) / [DX08の平均・callback時間](Effects-Limiter-Maximum-Methods-2026-11-06)

[[logs/assets/effects-2026-11-05/common/extension-order.png|alt=全実行の順序と時間変動]]

各点は全実行を保持したまま、自分と同じcaseの中央値からの時間差を百分率で示した。縦線はブロック境界。個々の入力条件の速さを差し引き、実行時刻に伴う変動を見る図であり、ここで正規化した値をt検定へ入れ直していない。

[実行条件・出力指紋・全92比較の独立再計算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-audit.json)、[時系列補助診断](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-diagnostics.json)、[登録・生値・監査コードの再現一式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-reproduction.tar.gz)、[一式の独立展開監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/extension-package-audit.json)を保存した。

再現一式を展開し、NumPy/SciPyがあるPython環境で `python3 common/audit_extension.py --metadata-only` を実行すると、測定時刻・全条件・対応差・統計量を照合できる。実測時間の再生成と、保存済み値からの再計算は区別する。各実装の音響・図表の再現手順は個別ページに置く。

## 再帰LFOの追加比較

単純な2D rotationのf32長期誤差を受け、[modified coupled formの音響・処理時間](Effects-Modulation-MCF-2026-11-06)と[MCFのf32/f64長期精度](Effects-Modulation-LFO-MCF-Precision-2026-11-06)を追加で比較した。速度実験DM20は、同じChorus2/4・Flangerの固定Rate／Rate操作に対して12条件・6比較を別途事前登録し、全120試行を完了した。長期精度は3レート・3周波数・固定／操作の18条件を両精度で1時間進める。

[DM20の共通実行環境・runner登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/dm20-registration.json)、[独立統計監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/audit_dm20.py)。MCFではsとcが直交座標ではないため、診断とRate変更に同じ座標変換を使う。

DM20は2026-11-06T03:29:29.455894+00:00〜2026-11-06T03:36:25.228656+00:00 UTCに実行した。MCFは2D rotationに対して全6条件で平均処理時間が2.13〜3.61%短縮し、6比較のHolm補正後も有意だった。個々の平均値・対応差・信頼区間は個別ページに示す。DM18の直接sin比較とDM20は別に取得した対応実験であり、改善率を掛け合わせて新しい検定結果とは扱わない。

f64のMCFは長期精度でも小さい誤差だった。一方、f32のMCFは直接回転で生じた大きな半径変化を抑えても、96kHz・0.1HzのRate操作時に毎秒観測した最大出力差が0.04534となった。構造だけで保存精度の影響が消えるとは判断しない。全18条件を比較資料に残す。

DM20までのCPU実験は計120条件・98対応比較・1,200試行となった。最初の4群とDM20は別の登録群として解析し、精度実験や中断した192試行をこの統計へ混ぜていない。

## 無音尾部のCPU費用（DX09）

[Compressorの無音尾部](Effects-Dynamics-Silence-Performance-2026-11-06)を最後に追加した。既存の無音試験で観測した内部値に対し、CPU費用を直接対応付けるための実験である。PeakLog／RMS IIR／GainLinear、f64／f32、gradual underflow／FTZ+DAZの12条件・6比較を[別途事前登録](Effects-Dynamics-Silence-Performance-Plan-2026-11-06)し、全120試行を完了した。

DC1を1秒、無入力を120秒処理して自然到達した状態を準備し、その状態から4秒の無入力を測った。各burn-inと本計時の開始状態をcloneで揃え、準備とcloneを本計時から外した。計測は2026-11-06T03:55:14.982441+00:00〜2026-11-06T04:02:18.726711+00:00 UTC。

subnormalが残ったPeakLog／RMS IIRの4対は、FTZ+DAZで平均処理時間が91.44〜95.85%短縮し、6比較のHolm補正後も有意だった。通常値の丸め停滞を持つGainLinearの2対は有意差を検出しなかった。全条件で出力は厳密にゼロだった。無音尾部の費用と内部値の扱いを比較する結果として読む。

[共通実行環境・runner登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/dx09-registration.json)、[独立統計・状態監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/parent-audit.json)、[監査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/audit_dx09.py)。

追加枠のCPU実験は最終的に計132条件・104対応比較・1,320試行。すべて事前に定めた10ブロックを完了し、各登録群内の対応比較を保存した。途中で中断した192試行は別記録として保持した。
