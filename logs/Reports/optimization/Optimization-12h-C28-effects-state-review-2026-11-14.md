# C28のエフェクト系差分レビュー

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

対象: main `d937f28ad00e755a1aefd7c0c01dd967464a630a` → C28 `b319cb33ac01d3a31433c54d992a447fed8cef0d`。

## 配送・初期化・履歴

- Effectsの30項目×3スロットについて、変更maskの区間が実際の連続ID群と一致する。Delay Stereoのみ分離したIDを個別に判定している。`|`は全スロット・全設定群の評価を省略しない。
- 単項目setterへ分岐する条件は、Reverb Mix、Chorus Depth、Phaser Center、Compressor Threshold、Distortion Mix、Delay Feedbackの各値だけが数値上変わった場合に限定される。同群の他項目も変わった場合は従来の全設定換算へ戻る。
- Chorus Depthの76、Phaser Centerの93、Compressor Thresholdの109は、各スロット共通の対応する単位種別。Mix/Delay Feedbackは元の変換でも正規化値そのものを保持する。
- Off中の設定更新、実際の種類変更、処理開始前の有効スロット更新では、従来どおり同じ順序で設定を渡してからresetする。ADAAのClipper切替状態とDry履歴は元の条件で進む。
- Delayの通常setterを無関係な設定変更から除いても、音価・Stereo・Mix変更、Feedbackのみの変更、tempo配送の経路が各々残る。新規prepareは現行値から全スロットを一括準備し、確保失敗時は元の各Stateを保持する。同じrateの再prepareは元どおりresetする。
- 固定遅延の再集計は種類の正規化値が変わった場合だけに限られる。遅延段数は種類だけで決まる。数値上の種類変更が同じ離散値へ丸められる場合は旧実装と同じ段数となり、履歴を不要に消去しない。
- 系列遅延は長さがpaddingより小さい場合に従来のsample処理へ戻る。それ以上では入力末尾の履歴を保存してからcopy_withinで右へずらし、先頭へ以前の履歴を古い順で挿入する。長さ0〜3、一般ブロック、種類切替の履歴を追加単体テストが覆う。

## 演算と数値

- Chorus Depthの係数は同じcenterを参照し、掛け算順とminの上限が従来式と一致する。未prepareの係数を変更しないguardも保持される。
- Delay/Chorusのu32化は飽和変換を維持している。準備成功時のリング容量はそれぞれ2^22/2^20 frame以下で、通常入力範囲の整数部と分数部はusize版と一致する。unsafe変換への置換ではない。
- DistortionはWet×Mixを元と同じ順序で計算し、遷移中だけ従来のfadeを乗じる。遷移完了時の×1を省く。
- CompressorのThreshold直接更新は同じ式でlower_gainを再計算する。全設定更新はState.parametersを更新後に同じ式を呼ぶ。Windowsのexp置換以外の検出・Knee・平滑化・混合式は維持する。Windows expの広域741条件ではf64最大差8.8818e−16、f32一致だった。その後の[2段CompressorのKnee境界検証](Optimization-12h-E73-compressor-chain-boundary-2026-11-14)で最大差0.039805の反例を確認したため、E60のexp置換は撤回する。
- EQ本体の追加はCopyのparameters getterのみ。Synth側は周波数・Gain・Qの変更値だけを換算し、Enableの切替は既存set_parametersへ渡して積分器resetを保持する。

![sample rateごとの音声照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C28-effects-state-review/c28-effects-review-audio.svg)

## 検証

設定・状態遷移の静的レビューで修正が必要な問題は見つからなかった。追加の数値境界検証では上記のE60撤回を要する所見が得られた。全90項目の単独変更、複数同時変更、各種類・隣接交換、tempo・reset・prepare成功/失敗、sample/block切替を組み合わせ、Linuxの44.1/48/96kHzの計748,509 frameでmainとf64 bit一致した。出力peakは5.8041813508、peak/RMS差はいずれも0。コンパイラ・ソース・実行バイナリ・検証コードのSHAは results/c28-effects-review-audio.json に記録した。プローブは review-c28-effects-driver.rs、実行手順は review-c28-effects.py。

## 再現資料

- [状態遷移の検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C28-effects-state-review/measurements.json)。
- [c28-review-all-src.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C28-effects-state-review/c28-review-all-src.patch)。
- [review-c28-effects-driver.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C28-effects-state-review/review-c28-effects-driver.rs)。
- [review-c28-effects.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C28-effects-state-review/review-c28-effects.py)。
- [prepare-c28-effects-review-report.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C28-effects-state-review/prepare-c28-effects-review-report.py)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/C28-effects-state-review/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
