# C31: エフェクト系統合差分のレビュー

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

固定main `d937f28ad00e755a1aefd7c0c01dd967464a630a` と統合候補C31 `81fa44a76d28d7f69b9796e844ba49a004308cc9` のEffects・Limiter・Chorus・Delay・Reverb・Distortion・EQ・Phaser・Compressorを確認した。設定・履歴・丸め順に関する修正所見はなく、Windowsの状態遷移比較748,509 frameがmainとf64 bit一致した。

![Windowsの状態遷移比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C31-effects-state-review/c31-effects-review-windows.svg)

## 状態・安全性・設定更新

[C28のレビュー](Optimization-12h-C28-effects-state-review-2026-11-14)で確認した変更maskの30項目×3スロット対応、単項目setterの条件、Off中更新、処理開始前reset、独立したtempo配送を再照合した。C28からC31のこの範囲の差分は[E73の反例](Optimization-12h-E73-compressor-chain-boundary-2026-11-14)を受けたWindows Compressor exp置換の撤回だけである。検出・Knee・平滑化・gain復元は両OSで元の式を維持する。

Limiterは元の1 sample処理を同じコンポーネント内のprivateメソッドに置き、系列ループだけへ展開する変更である。Off時も音声遅延・最大値queue・release包絡・平均窓を更新する。On/Offで履歴を消去せず、sample番号の周回差、queue位置、範囲検査、設定失敗時の元State保持は同じ。演算や添字の順序を変更していない。

ChorusとDelayのu32変換は、準備時に制限する2^20/2^22 frame以下の整数部を同じ値で表す。飽和変換とsafeな配列アクセスを維持している。ReverbのMix単独更新は係数・遅延長・tailを動かさず、EQ getterは値をCopyで返す。DistortionのADAA本体はmainと同一で、Effects側の遷移完了時×1省略はWet×Mixの順序を保持する。

固定遅延の系列化では、padding 0〜3と短いブロックの履歴順を確認した。入力末尾を先に保存してからcopy_withinし、前ブロックの履歴を古い順で先頭へ置く。Kind切替時のreset条件と常時3 sampleの遅延を維持する。リアルタイム経路への確保・解放・新しいStateは追加していない。担当8変更ファイルはテスト込みで+329/−80行。

## Windowsでの追加確認

Windows x86_64 MSVC・静的CRTをWine 11で実行し、FTZ/DAZを有効化した。44.1/48/96kHzそれぞれ249,503 frame、合計748,509 frameでpeak/RMS差はいずれも0、全f64 bitが一致した。出力peakは5.8041813508。

全90項目の単独変更と複数同時変更、7種類・隣接交換、tempo有効値/不正値、reset、prepare成功/失敗、sampleと長さ0/1/2/3/17/64/65/256のblock処理を混在させた。[LinuxのC28確認](Optimization-12h-C28-effects-state-review-2026-11-14)と同じ入力列を使用している。

最終候補の通常Rustテストと静的解析、およびこの比較を確認根拠とする。関連する既存テストはEffectsの設定・種類・Clipper・短ブロック履歴、Limiterの5ms遅延・On/Off・sample番号周回・可変ブロック、各コンポーネントの直接setterと全設定の照合である。

## 再現資料

- [Windows状態遷移の検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C31-effects-state-review/measurements.json)。
- [c31-review-all-src.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C31-effects-state-review/c31-review-all-src.patch)。
- [review-c28-effects-driver.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C31-effects-state-review/review-c28-effects-driver.rs)。
- [review-c31-effects-windows.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C31-effects-state-review/review-c31-effects-windows.py)。
- [prepare-c31-effects-review-report.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C31-effects-state-review/prepare-c31-effects-review-report.py)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C31-effects-state-review/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
