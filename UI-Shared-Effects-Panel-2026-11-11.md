# Effectsパネルの統合と2段のノブ配置

実装コミット: `ad85472b471c028a88ada85489c700a38a88cf43`。比較元main: `3882794473072159072dd927d4a1a8f98e3de98b`。

[PR #91](https://github.com/predicatejp/sample-vsti/pull/91)

3スロットを1つのEffectsパネルへまとめ、Oscillatorと同じ描画関数で外枠と見出しを描く。スロットは同じ高さで並べ、水平の区切り線を引く。各スロットの種類選択と交換ボタンは見出し行に置く。Offのスロットでは内部コントロールを表示せず、スロット名を薄く表示する。

## 寸法と配置

| 項目 | 変更前 | 変更後 |
| --- | --- | --- |
| ウィンドウ（物理px） | 1430×740 | 1172×728 |
| 標準フォント（物理px） | 21.6 | 19.2 |
| 見出し（物理px） | 28.8 | 26.4 |
| ノブ円盤の直径（物理px） | 47.52 | 約43.3 |
| ノブ行の高さ（物理px） | 96 | 76.8 |
| Effects列の幅（物理px） | 480 | 326.4 |
| Master列の幅（物理px） | 172.8 | 153.6 |
| タイトルバーの範囲 | 全列 | 左2列 |

5個以上のノブは、前半を上段、後半を下段に分け、各行の中で均等配置する。ChorusはTime/Depth/RateとDet/Fdbk/Mix、PhaserはCenter/Depth/RateとFdbk/Mix、CompressorはThrs/Ratio/A/RとKnee/Gain/Mixとする。Distortion・Delayの内部ドロップダウンはノブと同じ行の左側に置き、タイトルは直上中央揃えで表示する。タイトルと発音数・ピークメーターを左2列の幅に収める。その下のOscillator・Amp・Filterは余白を縦に詰め、下段にEQを置く。EffectsとMasterは画面上端から配置し、全列の下端を揃える。Effects列は最大4ノブの行幅に合わせ、内部ドロップダウンは108px幅とする。通常のノブ列の間隔も縮め、ノブ下のラベルを7.2px近づける。外周・パネル間・枠内左右の余白は9.6pxで統一する。

## 実ウィンドウの描画結果

Linux X11・MesaソフトウェアOpenGLで1172×728pxの実ウィンドウを描画した。

![Compressorの4＋3個配置](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-shared-effects-2026-11-11/gui-compressor.png)

![Chorusの3＋3個配置](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-shared-effects-2026-11-11/gui-chorus.png)

![Phaserの3＋2個配置](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-shared-effects-2026-11-11/gui-phaser.png)

![Delayの選択欄とノブ](https://github.com/predicatejp/sample-vsti/wiki/assets/ui-shared-effects-2026-11-11/gui-delay.png)

## ローカル検証

| 検証 | 結果 |
| --- | --- |
| Rust単体テスト | 152件成功 |
| rustfmt / Clippy全ターゲット | 成功 |
| VST3 ABI smoke | 100インスタンス、float32/64、保存・復元、オートメーション、ライフサイクルが成功 |
| GUI smoke | 1172×728pxのサイズ通知、全ノブ操作、種類選択、交換、Offの空白表示、オーバーレイの画面内配置、閉じる・再表示が成功 |
| Steinberg Validator | 47件成功、失敗0 |
| Windows x86_64 MSVC | リリースビルド成功 |

既存のGUI回帰テストを新しい操作位置と選択リストの行間へ合わせた。2段目のノブも同じ入力試験で検証する。

## 余白の再調整

2段配置へ変更した直後は、横6ノブ分の列幅が残っていたため、横方向の余白が過大だった。`a1fbe61`の1430×840pxから1172×780pxへ詰め、表示面積を約23.9%削減した。主要グループの配置と2段のノブ配置を維持し、全コントロールを実入力で検証した。

`ad85472`ではタイトルバーを左2列へ収め、左2列のパネル内の縦方向の余白を52px分圧縮した。EffectsとMasterを上端へ移し、ウィンドウを1172×728pxへ縮小した。タイトルバーの高さは43.2px、幅は652.8px。
