# エフェクタの選択・非表示・交換ボタン

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-GUI) · [技術資料](Technical-Guide)

対象: [PR #90](https://github.com/predicatejp/integral-vsti/pull/90)、コミット `ef93c34b3972dc51cca6512c8d60096aff05ae65`。比較元mainは `0748dd3a163d523412c9ff78d0d659508b470b0d`。

エフェクタ一覧を **Off / Chorus / Compressor / Delay / Distortion / Phaser / Reverb** に揃えた。GUIとホストに公開するVST3パラメーターで同じ順序を使用する。DistortionのClipperは **Soft / Hard** の2択とし、バイパスはスロットのOffで行う。選択番号の変更に合わせて保存形式はv33とする。 DelayのStereo方式は **Dual / Cross / PP-L / PP-R** と表示する。Dualは左右独立の帰還を示す。

Offのスロットは種類選択と交換ボタンを残し、内部の選択欄・ノブ・ラベルを描画とヒット判定から外す。ホストの種類変更によってドラッグ中のノブが非表示になる場合は、編集を終了してカーソルを復帰する。↑／↓ボタンは各見出し行の右端に揃えた。

DistortionのClipper、DelayのStereoは内部ノブと同じ行の左側に置き、直上にタイトルを中央揃えで表示する。選択欄とノブの中心の高さを揃え、右側のノブは均等配置する。 Phase・Limiter・Clipper・Stereoのパラメータータイトルは共通の描画処理を使い、選択欄の直上へ中央揃え、18論理pxの文字、8論理pxの間隔で配置する。

## 描画結果

1430×740、Linux X11・MesaソフトウェアOpenGLで実ウィンドウを描画した操作試験の画像。

![エフェクタの選択順と右端の交換ボタン](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-effect-slots-2026-11-11/gui-effects-menu.png)

![ClipperとGain・Mixを同じ行に配置](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-effect-slots-2026-11-11/gui-distortion.png)

![StereoとTime・Feedback・Mixを同じ行に配置](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-effect-slots-2026-11-11/gui-delay.png)

![全スロットOffで内部コントロールを非表示](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-effect-slots-2026-11-11/gui-effects-off.png)

## ローカル検証

| 検証 | 結果 |
| --- | --- |
| Rust単体テスト | 152件成功 |
| rustfmt / Clippy全ターゲット | 成功 |
| VST3 ABI smoke | 100インスタンス、float32/64、保存・復元、オートメーション、ライフサイクルを検証して成功 |
| GUI smoke | 全3スロットの種類とClipper／Stereoの選択・交換、Off時の空白と旧ノブ位置のクリック、非表示時のドラッグ終了、全ノブ操作、閉じる・再表示が成功 |
| Steinberg Validator | 47件成功、失敗0 |

回帰テストは `tests/abi-smoke.cpp` と `tests/gui-smoke.h` で選択肢とOff時の描画・操作を検証する。`scripts/check-abi.py --gui` は通常画面・選択中・操作中に加え、一覧・Off状態・Distortion・DelayのPNGを保存する。
