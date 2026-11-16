# Effectsパネルの統合と2段のノブ配置

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-GUI) · [技術資料](Technical-Guide)

実装コミット: `2c3f9545dd3db4284b9ccefb43123accc4624853`。比較元main: `3882794473072159072dd927d4a1a8f98e3de98b`。

[PR #91](https://github.com/predicatejp/integral-vsti/pull/91)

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

全種類のMixを右端中央に固定し、他のコントロールとの間にパネル枠と同じ色・太さの縦ディバイダを表示する。縦線の両側とコントロール領域の間に9.6物理pxずつの余白を確保する。他のノブは残りの左側領域へ最大3列・2段で配置し、各行の個数に応じて均等割りする。DelayはTime・Fdbkを縦列、Phaserは2×2とする。Reverbは左側のSize・Dec・Dampの中心間隔を73.6物理pxに揃え、Mixとの間を縦線で区切る。

| 種類 | 左側の1段目 | 左側の2段目 | 右端中央 |
| --- | --- | --- | --- |
| Chorus | Time / Depth / Fdbk | Rate / Det | Mix |
| Compressor | Thrs / Ratio / Knee | A / R / Gain | Mix |
| Delay | Time（Stereo選択は左側中央） | Fdbk | Mix |
| Distortion | Clipper選択 / Gain（中央の1段） | — | Mix |
| Phaser | Center / Depth | Rate / Fdbk | Mix |
| Reverb | Size / Dec / Damp（中央の1段） | — | Mix |

Chorusは遅延回路の設定とLFO設定、Compressorは圧縮カーブと時間応答・補正ゲインを分ける。Phaserは基準周波数・変調幅と変調速度・帰還を上下段へ分ける。Reverbは空間のSizeから残響時間Dec・高域減衰Dampの順に並べる。内部ドロップダウンのタイトルは直上中央に置く。

タイトルと発音数・ピークメーターを左2列の幅に収める。その下のOscillator・Amp・Filterは余白を縦に詰め、下段にEQを置く。EffectsとMasterは画面上端から配置し、全列の下端を揃える。外周・パネル間・枠内左右の余白は9.6pxで統一する。

## 実ウィンドウの描画結果

Linux X11・MesaソフトウェアOpenGLで1172×728pxの実ウィンドウを描画した。

![Compressorの3列×2段と共通Mix](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-shared-effects-2026-11-11/gui-compressor.png)

![Chorusの遅延設定・LFO設定と共通Mix](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-shared-effects-2026-11-11/gui-chorus.png)

![Phaserの2×2配置と共通Mix](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-shared-effects-2026-11-11/gui-phaser.png)

![Delayの選択欄とTime・Fdbkの縦列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-shared-effects-2026-11-11/gui-delay.png)

![Distortionの選択欄とGain・Mix](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-shared-effects-2026-11-11/gui-distortion.png)

![ReverbのSize・Dec・Dampと共通Mix](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-shared-effects-2026-11-11/gui-reverb.png)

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

`b7662e7`では個数で半分に折り返す配置をやめ、共通のMixを固定位置へ分離した。上下段の列位置を揃え、設定の役割に基づいて並び順を定めた。

`b1fdf79`ではDelayのTime・Fdbkを縦列へ移し、Stereo選択は縦方向の中央に維持した。PhaserはCenter・Depth／Rate・Fdbkの2×2、Chorusは各行で均等割りへ変更した。ReverbのSize・Dec・Damp・Mixは中心間隔80物理pxへ揃えた。Mixの位置は全6種類・全3スロットで維持している。

Mixの位置確認として、`b7662e7`と`b1fdf79`のGUI smoke画像を比較した。6種類×3スロットの各Mix周辺59×73pxは全18領域で画素が完全一致した。全ノブへの実マウス入力・整数tick・オーバーレイ・再表示の試験も成功した。

`cae9e7a`ではMixの左側へ縦ディバイダを追加した。共通の描画処理5行で全種類へ適用し、Offのスロットには表示しない。6種類×3スロットのMix周辺の描画は直前の版と全18領域で一致し、区切り線とコントロールが重ならないことを確認した。

`2c3f954`では縦線を置くための余白を左右に確保した。線の両側とコントロール領域の間をそれぞれ9.6物理pxとし、左側は残りの領域を均等割りする。線のX座標は912物理px、Mixの中心は955.2物理px。ReverbのSize・Dec・Dampは中心間隔73.6物理pxとなる。全エフェクト・全スロットで同じ計算を使用し、ReverbだけをMixの中心間隔に合わせる個別調整を削除した。
