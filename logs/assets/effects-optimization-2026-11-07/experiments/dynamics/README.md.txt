# Dynamics 最適化候補比較（2026-11-07）

対象は Compressor / Limiter の独立した試作実装。通常出力の参照 RMS に対する差分 RMS ≤ 1e−4（−80 dB）を条件とし、最大絶対誤差も記録する。Off、無音、固定遅延、左右連動と Limiter の sample-peak 上限を保つ。

[初期診断値と後続再測定の区別](INITIAL-DIAGNOSTIC-NOTICE.md)を参照。screen01〜07の性能値を最終採否の根拠として扱わない。

## 比較候補

- Compressor: 出力の `powf(10, −dB/20)` を `exp` / `exp2` に変更。Ratio/Knee/Mixの定数cache、正の正規化数の log2 近似を個別・組合せで比較。
- Compressor: 設定変更時の dB 倍率と時定数も `exp2` に変更する小案を比較。
- Limiter: 検出窓241サンプルはそのままに、queueのみ256スロットへ拡張して剰余をmaskへ変更。音声・平均履歴の位置を単純な境界折返しへ変更。
- Limiter: sum/241を逆数乗算またはsum単位のCeiling比較へ変更。ageをu8へ縮小する案、head/lengthをhead/tailへ変更する案を比較。
- Limiter: sumが同じ間の gain 商cacheを比較。ピーク窓の最大値が一定でもReleaseと平均によってsumは変わるため、sumそのものを照合する。

## スクリーニング条件

`generate*.py` は保存した基準ソースから各候補を生成し、`build.py` が `harness-template.rs` から静的に単体候補を呼ぶプログラムを作る。Rust edition2024 / opt-level3 / panic=abort / codegen-units16。FTZ/DAZは各プロセス内で有効化し、終了時に元へ戻す。

正確性は44.1/48/96/192 kHz、各ケース1秒。screen01〜03は10ケース、screen04は16ケース、screen05は14ケース、screen06/07は16ケースを使う。固定音、閾値以下、hard knee・即時時定数、最大圧縮、全設定の連続変更、Off、noise、無音、音から無音への遷移、段差と途中resetを含む。追加ケースは降下/上昇ramp、DC、241/256サンプル間隔のimpulse。case14の振幅1e80は数値ストレスとして別集計する。状態f32候補は通常の失格値も保存し、さらに10000ms時定数と120秒連続処理を別検証する。固定seedで作った左右比0.37の入力を使い、同じ入力・設定列を基準と候補へ渡す。無音/Offはbit一致も要求する。Limiter の上限超過を候補ごとに記録し、数値丸め許容1e−9内であることを要求する。

速度は48 kHz相当、8192 stereo framesの入力列を反復する。入力生成は計時外、入出力と状態はblack_boxを通す。各ジョブ150 ms burn-in、400 ms測定。固定/全設定の連続変更/Offの3条件をブロック内で無作為順に実行する。screen07では閾値以下の入力と無音も加える。CPU6へ固定。

`screen01` は初期参考測定（3ブロック）で、共通ロック導入前に開始したもの。`screen02`〜07は5ブロックの初期診断である。保存metadataのある04〜07はブロック間2秒休止だった。01〜03の同一binaryと独立metadataは保持していない。最終採否の性能判定には共通の正式試験を用いる。

`errors-*.json` はケースごとの参照RMS比・最大絶対誤差・異なるサンプル数・Limiter上限超過、`performance-*.json` は各試行の経過ns・フレーム数・ns/frameを保持する。原始ログは`screen*.log`。

## 第2段階の静的比較

`compare-enabled.py` はLimiterのgain計算をenabled分岐の内側へ移す案と現候補の `process_sample` をopt3/CGU1でassembly出力する。`enabled-assembly/result.json` に同一性を記録し、panic位置を表す匿名定数名の差だけを正規化する。LLVMが現候補でもenabled確認を比較・除算より先に配置しており、命令列は一致した。追加の性能測定や製品変更は必要ないと判断した。
