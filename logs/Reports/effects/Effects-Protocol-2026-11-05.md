# エフェクタ比較実験の共通測定規約

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

初回調査枠: 2026-11-05 05:19:57–17:19:57 UTC。追加調査枠: 2026-11-06 01:35:21–04:35:21 UTC。基準コミット: d63b2b5f0a66605b8f3906bb0aeed74b5f22da6a。

## 問いを分ける

- 等価な計算の実装比較: 同じ伝達特性・時間応答を保った精度と速度を比較する。
- 異なる音響方式: 音色、変調、副作用、遅延、メモリ、CPUの交換条件を比較する。波形一致を品質基準にしない。
- 固定設定、現実的な連続操作、急変の頑健性を区別する。極端条件だけで一般的な負荷を代表させない。
- 音響特性、処理時間、CPU依存性を区別し、単一の総合順位に集約しない。

## 性能

基本は48 kHz、2ch、256フレーム、準備2秒、本測定4秒分の音声。音声秒数は壁時計の測定時間ではない。必要な補助条件は44.1/96 kHz、短い/奇数/可変バッファ。f64を共通参照とし、f32の研究は別条件として記録する。

測定binaryのCLIは `bench <case_id> <rate> <buffer> <audio_seconds> <burn_in_ms>`。case_idは方式を含む。標準出力は次のJSONを1行とする。

```json
{"case_id":"example","frames":192000,"channels":2,"elapsed_ns":1000000,"ns_per_frame":5.2083333333,"burn_in_ns":10000000,"burn_in_cycles":1,"checksum":"hex","peak":0.5,"rms":0.2,"state_bytes":256,"latency_samples":0}
```

`ns_per_frame`は左右1組あたり。`state_bytes`は処理器が所有する状態・遅延線・係数・作業領域を含め、共有入力/観測用出力配列を除く。固定配列とheapの重複計上をしない。静的共有テーブルは別に記録する。`latency_samples`は実装のアルゴリズム遅延とし、ディレイ効果自体の意図された遅延は音響条件として別記する。

入力と全測定区間の出力を事前確保し、指定フレーム数ごとの処理で全出力へ書き込む。計測内のallocation、I/O、ロック、入力生成、出力ハッシュは禁止。入力・出力はblack_boxで観測可能にし、ハッシュ・peak・RMSは計時後に計算する。同じ入出力配列方式のbypassも測り、短い処理での観測コストを示す。測定値からbypass時間を機械的に差し引かない。実機の再利用ブロックバッファとの差は必要時に補助比較する。

初回探索のburn-inは実時間10ms以上かつ準備+測定の1周以上とした。COMMON01で10/100/3000msを比較した後、条件監査後に事前登録した24比較族の全条件（p値による選別なし）を、同じ実行ファイル・各ケース3秒以上のburn-inで独立に再測定した。Input Gainが揃っていなかったDX02には、設定を揃えたDX07を対応させた。初回と確認の記録は別に保持する。追加のRV09/RV10/RV12/RV13/RV15/RV17は初回から3秒を用いる。本測定前に状態を初期化し直し、同じ準備音声を処理する。初期化・係数設計の単発コストは音声ループ時間へ混ぜない。連続係数更新はそのケースの計時へ含める。長い残響など準備2秒で定常化しない場合は、経過時点を明記する。

- 10ブロック以上。各ブロック内の全case×variantを固定seedで無作為化。
- ブロック間5秒のcooldown。測定CPU0、兄弟CPU1を空ける。性能測定中は全エージェントのコンパイル・重い分析を止める。
- ケース一覧、比較組、seed、ブロック数を測定前にJSONへ固定しSHA-256を保存。
- 全順序、UTC/単調時計時刻、生値、バイナリhash、音声checksum、環境を保存。
- 途中のp値で打切り/追加/試行選別をしない。実験失敗時は失敗記録を残し、修正した実験を別IDで再登録する。
- 現runnerは各ブロック完了時に保存する。途中失敗したブロックの内部run値は保存されず、それ以前の完了ブロックと失敗理由は保持される。

各比較のブロック内ペアについて平均・SD・中央値・最小/最大、対応差の同統計量、対応t検定のt/df/両側p/95%信頼区間を報告。事前登録した比較族へHolm補正を行う。差の正規性や系列相関も補助診断する。cooldownは熱・負荷状態を離す操作であり、独立性の証明ではない。有意差なしは同等性ではない。十分な改善判断は効果量・区間と音響条件を併記する。

検定の標本単位は10個のブロック内対応差であり、生成したサンプル数を試行数として扱わない。95%信頼区間は個別比較の区間で、Holmによる族内補正後の同時信頼区間ではない。Shapiro検定やlag-1相関は小標本の補助診断として表示し、これらの非有意結果から正規性・独立性が証明されたとは解釈しない。t値・p値・区間は[公式SciPyの対応t検定](https://docs.scipy.org/doc/scipy/reference/generated/scipy.stats.ttest_rel.html)で計算し、使用バージョンは環境記録へ固定する。

[burn-in時間の比較](Effects-Burnin-2026-11-05)には初回探索と確認実験を分けた理由を、[全24比較族の確認結果](Effects-Confirmation-2026-11-05)には全測定値・分類の変化・独立再計算を記録している。

事前登録: [初回24族の確認実験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/registration.json)、[RV09/RV10/RV12](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reverb-followup-registration.json)、[RV13](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reverb-precision-registration.json)、[RV15](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reverb-parametric-matrix-registration.json)。

RV15の[固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/plan.json)と[検証済みの再現ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/source-reproduction.tar.gz)を測定前に保存した。 [独立展開からの再生成記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/source-archive-audit.json)も添付する。

## 音響

- インパルス、正弦/複数正弦、広帯域信号、音源に近い音楽的信号を使い分ける。
- 位相・群遅延、過渡応答、変調サイドバンド、ピーク、周波数依存の減衰、ステレオ像を方式に応じて測る。
- FFTの窓、長さ、正規化、過渡除外、基準レベルを図または実験条件へ記録する。
- 時変処理を静的周波数応答だけで評価しない。期待する変調と数値誤差/折返しを分ける。
- 聴取用データのレベル補正を明示し、数値評価は元のデータで行う。
- 公開一次資料へのリンク、独立に書いた実験ソース、固定seed、生データ、図生成コードを保存する。

## 保存

Wikiを恒久保存先とする。各エフェクタの索引から方式、実験、比較表、参考資料へ辿れるようにする。公開データ内の環境依存絶対パスを正規化してからmanifestを作る。push成功と読戻し・リンクを検証した後に一時資料を削除する。

RV17はホストから利用できるブロックと信号の追加遅延を区別するため、同じFFT処理の出力スケジュールを比較する。[事前登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reverb-block-schedule-registration.json)、[固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/plan.json)、[測定前の検証済みソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/source-reproduction.tar.gz)、[独立展開と再生成の照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv17/source-archive-audit.json)を保存した。

## 追加6群の検証記録

RV09/RV10/RV12/RV13/RV15/RV17は計100条件・1,000試行・50対応比較。各群で10ブロック、各ケース3秒以上のburn-in、ブロック間5秒を守り、登録した全条件を測定した。既存24群の再測定とは別の、新しい問いに対する比較である。

- RV09/RV10/RV12/RV13/RV15の92条件・920試行・46比較: [実行条件と統計の検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reverb-followup-audit.json)、[生値・登録・監査コードの一式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reverb-followup/reproduction.tar.gz)、[一式の独立展開と再計算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reverb-followup/package-audit.json)。
- RV17の8条件・80試行・4比較: [結果・登録照合・再現資料](Effects-Reverb-RV17-2026-11-05)。
- 音響・図表の独立再現: [RV09/RV10](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reverb-followup/acoustic-packages-rv09-rv10.json)、[RV12/RV17](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reverb-followup/acoustic-packages-rv12-rv15-rv17.json)、[RV15の最終archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/full-archive-audit.json)、[RV13](Effects-Reverb-RV13-2026-11-05)。
- 上記の展開・ビルド・再生成・照合を行うコード: [RV09/RV10](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/audit_new_reverb_packages.py)、[RV12/RV17](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/audit_reverb_final_packages.py)、[RV15の最終文書を含む監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/audit_final.py)。
- RV15の保存済み結果と最終文書を再生成する場合の[5コマンド](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv15/README-final.md.txt)。ビルド時の新しい実行ファイルと、性能測定に使った実行ファイルの指紋を区別する。

## 追加3時間の検証記録

[追加比較の索引](Effects-Extension-2026-11-06)に、RV18・DM18-R1・DX08・COMMON02・DM20・DX09の6群、計132条件・104対応比較・1,320試行をまとめた。各群は測定前に比較を登録し、各ケース3秒以上のburn-in、10ブロック、ブロック間5秒で測定した。LFOの1時間精度試験はCPU試行数と分けて記録する。
