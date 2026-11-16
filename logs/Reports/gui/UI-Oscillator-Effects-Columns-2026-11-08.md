# Oscillatorセクションの統合とエフェクト列

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-GUI) · [技術資料](Technical-Guide)

[PR #81](https://github.com/predicatejp/integral-vsti/pull/81)。対象コミットは`1469bb579d5bd4126442221673f38751d4d1b359`、比較元のmainは`633b3a39ee8a72621acf45b38022ff24633a550e`です。

## 配置

Osc1〜3を共通のOscillatorセクション内へ縦にまとめ、各行見出しの右にWaveformを置きました。Amp/Filter列とMaster列の間にエフェクト列を設け、Distortionを移動しました。EQは左2列の下段を横断するパネルに置き、7ノブを横一列で均等配置しました。画面は1200×740 pxです。

| 列 | 上からの配置 |
| --- | --- |
| 1 | Oscillator内のOsc1、Osc2、Osc3 |
| 2 | Amp、カットオフAHDSRを含むFilter |
| 3 | 同じ高さの3枠：Distortion、Effect 2、Effect 3 |
| 4 | 列全体を使うMaster：Phase、Vol、Pan、Poly |
| 左2列の下段 | EQ（Low F・Low G・Mid F・Mid G・Mid Q・High F・High G） |

エフェクタ列は列全体を3等分し、Distortionの下にEffect 2・Effect 3のプレースホルダを配置します。空き枠の中央にはEmptyを表示します。Masterは右端列全体を使う172.8 px幅のパネルとし、Phaseラベルと選択欄を上下に並べ、その下にVol・Pan・Polyを上から順に配置します。EQ・エフェクタ列・Masterの下端を揃えます。AmpとFilterのノブ行は共通の余白で配置します。

Osc1/2/3の間には行間中央の水平線を、EQのLow/Mid/Highの間にはセル境界の垂直線を置きます。区切り線はパネルの枠線と同じ色・太さです。EQがOffのときは線もグループと一緒に50%で背景へ合成します。

## 実ウィンドウの参照画像

![通常画面](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-dividers-2026-11-09/gui-panel.png)

[選択状態](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-dividers-2026-11-09/gui-choices.png) · [操作中](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-dividers-2026-11-09/gui-overlay.png) · [発音中](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-dividers-2026-11-09/gui-voices.png)

## 検証

ローカルでfmt、Clippy、Rust 117テスト、LinuxのVST3 ABI/GUI試験、Steinberg Validator 47テストが成功しました。GUIは全42設定の操作、編集通知、フォーカス、オーバーレイの画面内配置、保存・復元と再表示を検証しました。Filter・Distortion・EQのOff表示は、ヘッダとノブのRGB成分が通常表示と背景色の中点から±2以内となること、リストが通常表示を保つことを確認しました。

Windows x86_64 MSVCのZIPを生成し、PE形式、169ファイルのバンドル構成、ライセンス通知、コミット・バージョン情報とアーカイブのCRCを照合しました。

[検証結果・画像とローカル配布ZIPのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-dividers-2026-11-09/validation.json)

mainからの変更は6ファイル、158行追加・106行削除です。
