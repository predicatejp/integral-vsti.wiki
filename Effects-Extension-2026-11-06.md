# 追加3時間の比較実験（2026-11-06）

[調査索引](Effects-2026-11-05) / [測定規約](Effects-Protocol-2026-11-05)

追加枠は2026-11-06 10:35:21〜13:35:21 JST。次の4群を結果取得前に登録し、全108条件・92比較を測定する。

| 群 | 改善すべき課題・比較 | 条件数 | 比較数 |
| --- | --- | ---: | ---: |
| [RV18](Effects-Reverb-RV18-2026-11-05) | 畳み込みリバーブのIR切替中に、二重計算している入力FFTと履歴を共有できるか | 12 | 6 |
| [DM18](Effects-Modulation-LFO-2026-11-06) | コーラス／フランジャーのLFOで、直接sin・全周期表・四分の一周期表・回転漸化式の速度と誤差はどう違うか | 24 | 18 |
| [DX08](Effects-Limiter-Maximum-Methods-Plan-2026-11-06) | リミッター最大値探索のdequeとsegment treeで、平均時間と個別callback時間はどう違うか | 24 | 12 |
| COMMON02 | 主要8エフェクタで44.1/48/96 kHz、32/256 frameブロックの負荷・状態量・遅延はどう違うか | 48 | 56 |

CPU0に固定し、各実行3秒以上のburn-in後に4秒分の音声を計時する。各群で全条件を無作為順に実行する10ブロックを設け、ブロック間は5秒空ける。同じブロックの実行を対にし、対応のある両側t検定と群内Holm補正を用いる。平均・標準偏差・中央値・範囲・差の95%信頼区間・t値・p値を全比較について保存する。個別信頼区間は同時信頼区間ではない。

クールタイム自体が独立性を保証するわけではない。差の時系列・自己相関・分布を併せて確認する。数値結果を見て比較対象・反復数を変えず、外れ値の削除もしない。CPU計測中は他のコンパイル・数値解析・描画・圧縮を停止する。

## COMMON02の固定条件

各エフェクタ1方式を選び、既存実験と同じ実行ファイルを使用する。ReverbはFDN8 Householder、Delayは固定線形補間、Chorusは2tap線形補間、Flangerは線形補間、Phaserは固定6段正規化格子、EQはTDF2の3band、CompressorはPeakLog/Max、Limiterは5ms Max/Box。設定値・実行ファイルの出典は[条件一覧](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/rate-buffer/origins.json)、[48条件・56比較の登録](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/rate-buffer/plan.json)へ保存した。

各ブロック長で48 kHz→44.1 kHz／96 kHz、各サンプルレートで256→32 frameを比較する。サンプルレート変更時は、そのレートで入力・係数・時間に応じたバッファを生成する。異なるレート間の波形一致を前提にしない。同じレートでのブロック長変更は音声指紋の一致も照合する。ns/stereo frameと実時間1秒当たりの推定処理割合を区別して表示する。

## 登録と再現資料

- [全4群の事前登録](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/extension-registration.json)
- [追加枠の実行環境](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/extension-environment.json)
- [実行スクリプト](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/run_extension.py)、[独立監査](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/audit_extension.py)
- [変更していないブロック計測コード](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/run_blocks.py)、[統計計算コード](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/standard_statistics.py)
- [COMMON02のソース一式](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/rate-buffer/source.tar.gz)、[ソース指紋とビルド指定](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/rate-buffer/source-manifest.json)

既存の計測コードが結果へ埋め込む環境欄は初回調査時点の記録であり、この追加枠では上記の追加環境記録と対応付ける。全実行ファイル・計測コード・登録内容は測定前後にSHA-256で照合する。

## サーバ再起動後の再登録

02:18 UTCのサーバ復旧時、計測プロセスの終了とlockの解放を確認した。RV18は全10ブロックを完了していたため、その結果を保持した。DM18は8ブロック・192実行を完了した時点の記録を保存した。

DM18は同じ実装・入力・24条件・18比較で、新しいseedのDM18-R1として全10ブロックを再実行する。中断した実行は新しい検定へ混ぜない。DX08とCOMMON02は登録条件のまま続ける。

[再登録](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/extension-recovery-registration.json)、[DM18-R1のplan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/lfo_methods/recovery-plan.json)、[中断時の全生値](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/performance-interrupted-20261106.json)、[中断ログ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/extension-interrupted-timing.log)、[登録の対応付け](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/extension_registration.py)、[再開スクリプト](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/run_extension_recovery.py)を保存した。
