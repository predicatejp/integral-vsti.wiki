# 全単体候補の新しい共通文脈比較

初期screen01〜07に登場した40候補と、Limiter u32、Compressor peak-flush、保守的なexp2＋peak-flushを、新しくコピー固定した単一ハーネスで比較する。初期binaryの再現とは区別する。43候補、1ブロック141実行、10ブロック、5秒休止。48 kHz、8192 stereo-frame列の反復、150 ms以上のburn-inと400 ms以上の計測。どちらも先に1周を実行してから終了条件を判定する。全試行に実burn時間と周回数を記録し、runnerが150 ms以上・1周以上を検査する。

固定、全設定の連続変更、Offの3条件に加え、Compressorの減衰ゼロ/無音省略では低入力と無音も比較する。元draftとの対応133対、第1案との19対、出力gainのみexp2へ変更した保守版との5対、計157対へ単一のHolm補正を適用する。各ブロックで同じgroup/caseのbaselineを1度だけ測り、各候補との対応差に共用する。baseline共用に伴う比較間の相関を独立とは扱わない。Holmは任意の依存でもfamily-wise errorを制御する。各ブロックの全141実行を無作為な順に並べる。

精度は通常4レート×17条件×43候補=2924行とCompressor極小Knee境界88行、計3012行を保存した。1e80の入力ストレスは通常誤差へ混ぜず、通常入力・最大10秒時定数を評価する。f32 stateとf32 moving meanは精度失格値も保持し、速度が速くても採用条件を満たすとは扱わない。最低1周と実時間の出力・検査、baseline共有と対応、Holmの実装は独立した読取りレビューに合格した。

source/は候補とFloatModeと生成したharnessの固定コピー。source-origins.jsonは取得元とSHA、manifest.jsonは全source・binary・plan・runner・精度生値のSHAを記録する。raw.jsonlは性能の全測定、statistics.json/comparisons.jsonは全統計。新旧生値を混合しない。

再実行では、公開アーカイブ内の固定した`source/harness.rs`と同階層の候補ファイルを使用する。作業中の候補取得元を再読込みする`prepare.py`は、初回生成の記録である。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 source/harness.rs -o harness
```

バイナリ再ビルド後は新しい実行物のSHAと環境を別の結果ディレクトリへ記録し、元のmanifest・生値と混同しない。計時前にCPU番号を実行環境へ合わせ、同じCPUで他の処理を並行させない。元の結果を上書きするrunner実行は拒否される。

極小Knee境界（Threshold −28.0008 dB、Ratio 20、A/R 0ms、Knee 1e−100、入力0.0398070505216571）は参照出力が0になる。候補の非0出力は相対RMSを定義できないためnullとstatusで記録し、最大絶対差を保持する。ln・lower_gain置換を含む14候補はこの境界で失格した。出力gainだけexp2へ換算する保守版とそのpeak-flush追加版は一致した。
