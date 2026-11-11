# Effectsパネルの統合と2段のノブ配置

実装コミット: `a1fbe61dcf1c4411422ad298ca2a5491af9937b5`。比較元main: `3882794473072159072dd927d4a1a8f98e3de98b`。

[PR #91](https://github.com/predicatejp/sample-vsti/pull/91)

3スロットを1つのEffectsパネルへまとめ、Oscillatorと同じ描画関数で外枠と見出しを描く。スロットは同じ高さで並べ、水平の区切り線を引く。各スロットの種類選択と交換ボタンは見出し行に置く。Offのスロットでは内部コントロールを表示せず、スロット名を薄く表示する。

## 寸法と配置

| 項目 | 変更前 | 変更後 |
| --- | --- | --- |
| ウィンドウ（物理px） | 1430×740 | 1430×840 |
| 標準フォント（物理px） | 21.6 | 19.2 |
| 見出し（物理px） | 28.8 | 26.4 |
| ノブ円盤の直径（物理px） | 47.52 | 約43.3 |
| ノブ行の高さ（物理px） | 96 | 86.4 |

5個以上のノブは、前半を上段、後半を下段に分け、各行の中で均等配置する。ChorusはTime/Depth/RateとDet/Fdbk/Mix、PhaserはCenter/Depth/RateとFdbk/Mix、CompressorはThrs/Ratio/A/RとKnee/Gain/Mixとする。Distortion・Delayの内部ドロップダウンはノブと同じ行の左側に置き、タイトルは直上中央揃えで表示する。各列の下端は画面の高さに合わせる。

## 実ウィンドウの描画結果

Linux X11・MesaソフトウェアOpenGLで1430×840pxの実ウィンドウを描画した。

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
| GUI smoke | 1430×840pxのサイズ通知、全ノブ操作、種類選択、交換、Offの空白表示、オーバーレイの画面内配置、閉じる・再表示が成功 |
| Steinberg Validator | 47件成功、失敗0 |
| Windows x86_64 MSVC | リリースビルド成功 |

既存のGUI回帰テストを新しい操作位置と選択リストの行間へ合わせた。2段目のノブも同じ入力試験で検証する。
