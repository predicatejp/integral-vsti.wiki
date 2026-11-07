# ノブの縮小とOff状態の表示

対象コミットは`8cdb3902fa8de875635aca858e9252d57a18b7f6`、比較元のmainは`4ceaef86b6cfb7c3078ba069df2e60584d5da8f9`です。

[PR #79](https://github.com/predicatejp/sample-vsti/pull/79) · [Windows試聴用ZIP](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-off-2026-11-07/SampleVsti-windows-x86_64-pr79-8cdb3902fa8de875635aca858e9252d57a18b7f6.zip)

## 操作と表示

ノブの円盤・ガイド・目盛り・指針を90%へ縮小し、円盤の直径を52.8 pxから47.52 pxへ変更しました。画面は1018×672 pxです。

機能を無効にする選択肢はGUIとVST3の表示を「Off」に統一しました。対象はFilter・Distortion・EQです。Off時は選択リストを通常表示とし、グループの枠・見出し・ノブ・ラベルを不透明度50%で描画します。Offのままノブを編集でき、操作中の数値オーバーレイは通常表示です。有効な選択肢へ切り替えると元の不透明度へ戻ります。

![通常画面](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-off-2026-11-07/gui-panel.png)

[選択状態](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-off-2026-11-07/gui-choices.png) · [操作中](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-off-2026-11-07/gui-overlay.png) · [メーター](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-off-2026-11-07/gui-voices.png)

## 検証

ローカルでRust fmt・Clippy・117テスト、LinuxのVST3 ABI/GUI試験、Steinberg Validatorの47テストが成功しました。Windows x86_64（MSVC）のバンドルを生成し、PE形式、169ファイルのバンドル構成、ライセンス通知、コミットとバージョン情報を照合しました。

GUIでは3グループのOff→有効→Offを操作し、ヘッダとノブの色が変わること、選択リストの色は通常状態を保つこと、Offへ戻すと元の表示に戻ることを画素で確認しました。Off状態のグループを含む全42設定の操作、編集通知、オーバーレイ、フォーカス復帰、保存・復元、再表示を確認しました。

[検証記録・ログと成果物のSHA-256](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-off-2026-11-07/validation.json)

変更は6ファイル、75行追加・30行削除です。
