# ノブの縮小とOff状態の表示

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-GUI) · [技術資料](Technical-Guide)

対象コミットは`98f1f8b5094696c69a8a3e806f871dd201e4dbdf`、比較元のmainは`4ceaef86b6cfb7c3078ba069df2e60584d5da8f9`です。

[PR #79](https://github.com/predicatejp/integral-vsti/pull/79)

## 操作と表示

ノブの円盤・ガイド・目盛り・指針を90%へ縮小し、円盤の直径を52.8 pxから47.52 pxへ変更しました。画面は1018×672 pxです。

機能を無効にする選択肢はGUIとVST3の表示を「Off」に統一しました。対象はFilter・Distortion・EQです。Off時は選択リストを通常表示とし、グループの枠・見出し・ノブ・ラベルを通常描画してから、一様な画面背景色を50%で重ねて合成します。Offのままノブを編集でき、操作中の数値オーバーレイは通常表示です。有効な選択肢へ切り替えると元の不透明度へ戻ります。

![通常画面](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-alpha-2026-11-08/gui-panel.png)

[選択状態](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-alpha-2026-11-08/gui-choices.png) · [操作中](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-alpha-2026-11-08/gui-overlay.png) · [メーター](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-alpha-2026-11-08/gui-voices.png)

## 検証

ローカルでRust fmt・Clippy・117テスト、LinuxのVST3 ABI/GUI試験、Steinberg Validatorの47テストが成功しました。Windows x86_64（MSVC）のバンドルを生成し、PE形式、169ファイルのバンドル構成、ライセンス通知、コミットとバージョン情報を照合しました。

GUIでは3グループのOff→有効→Offを操作し、ヘッダとノブの各RGB成分が通常表示と画面背景の中間値から±2以内になること、選択リストの色は通常状態を保つこと、Offへ戻すと元の表示に戻ることを画素で確認しました。Off状態のグループを含む全42設定の操作、編集通知、オーバーレイ、フォーカス復帰、保存・復元、再表示を確認しました。

[検証結果と成果物のSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-alpha-2026-11-08/validation.json)

mainからの変更は6ファイル、99行追加・43行削除です。

## 半透明合成の修正（2026-11-08）

旧版`8cdb3902fa8de875635aca858e9252d57a18b7f6`では、eguiの`multiply_opacity(0.5)`を各図形へ適用していました。白い円盤の下の灰色の影や、ガイドと値の円弧も個別に透過するため、通常は隠れる下層が透けました。

修正後はグループを通常描画した後で、一様な背景色を一度だけ50%で重ねます。完成したグループの画素をC、背景をBとすると、結果は`0.5*C + 0.5*B`です。選択リストは合成後に描画します。

EQ Low Frequencyの円盤中央を実ウィンドウ画像で照合しました。通常の白い円盤はRGB=(255,255,255)、画面背景は(232,237,231)です。

| 状態 | RGB |
| --- | --- |
| 50%合成の計算値（整数丸め） | (244,246,243) |
| 修正前 | (224,228,224) |
| 修正後 | (243,246,243) |

修正後は最大1の丸め差です。恒久GUI試験も、単なる色の変化から、通常表示と背景色のRGB中点（±2）を検証する方式へ変更しました。
