# Oscillatorセクションの統合とエフェクト列

[PR #81](https://github.com/predicatejp/sample-vsti/pull/81)。対象コミットは`3dced1312a9ce5d531b88870709124ec545d8f1a`、比較元のmainは`633b3a39ee8a72621acf45b38022ff24633a550e`です。

## 配置

Osc1〜3を共通のOscillatorセクション内へ縦にまとめ、各行見出しの右にWaveformを置きました。Amp/Filter列とMaster列の間にエフェクト列を設け、Distortionを移動しました。EQは左3列の下段を横断するパネルに置き、7ノブを横一列で均等配置しました。画面は1277×740 pxです。

| 列 | 上からの配置 |
| --- | --- |
| 1 | Oscillator内のOsc1、Osc2、Osc3 |
| 2 | Amp、カットオフAHDSRを含むFilter |
| 3 | Distortion（Type、Gain、Mix） |
| 4 | Master |
| 左3列の下段 | EQ（Low F・Low G・Mid F・Mid G・Mid Q・High F・High G） |

Distortionは操作項目に合わせた高さとし、Typeラベルと選択欄の下にGain・Mixを均等配置します。AmpとFilterのノブ行は共通の余白で配置します。Masterは右列上部に置き、Distortionと選択欄・ノブ行の位置を揃えます。

## 実ウィンドウの参照画像

![通常画面](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-eq-bottom-2026-11-08/gui-panel.png)

[選択状態](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-eq-bottom-2026-11-08/gui-choices.png) · [操作中](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-eq-bottom-2026-11-08/gui-overlay.png) · [発音中](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-eq-bottom-2026-11-08/gui-voices.png)

## 検証

ローカルでfmt、Clippy、Rust 117テスト、LinuxのVST3 ABI/GUI試験、Steinberg Validator 47テストが成功しました。GUIは全42設定の操作、編集通知、フォーカス、オーバーレイの画面内配置、保存・復元と再表示を検証しました。Filter・Distortion・EQのOff表示は、ヘッダとノブのRGB成分が通常表示と背景色の中点から±2以内となること、リストが通常表示を保つことを確認しました。

Windows x86_64 MSVCのZIPを生成し、PE形式、169ファイルのバンドル構成、ライセンス通知、コミット・バージョン情報とアーカイブのCRCを照合しました。

[検証結果・画像とローカル配布ZIPのSHA-256](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-eq-bottom-2026-11-08/validation.json)

mainからの変更は6ファイル、109行追加・107行削除です。
