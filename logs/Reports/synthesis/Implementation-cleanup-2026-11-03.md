# 実装の合理化（2026-11-03）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

変更後：`ce6fb5ad36ecf20392f54ced5a46ce67a4503e8b`（測定はコミット前の同一ソース）。

比較元：`c180107`（Sineプリセット修正を取り込んだmain）。

## 確認結果と変更

| 箇所 | 確認結果・変更 |
| --- | --- |
| 初期音色・Sine | 同じ34項目の固定値を二重に定義していた。共通の配列生成へまとめ、AHDSRとFilterの違いを呼び出し側で明示した。編集済み状態を参照せず固定音色を生成する。 |
| 時間ノブ | 10秒への拡張後はGUIとVST3の時間軸が同じ401区間になっていた。上限を共通定数にし、GUIの時間専用換算分岐を除去した。 |
| VST3パラメーター情報 | リスト名の取得を一度にまとめ、Unison・Polyphonyの段数を既存の整数tick上限から取得する。 |
| VST3文字列入力 | 上限128文字に対するVecを固定配列へ置き換え、一時バッファの動的確保を除去した。 |
| GUI検証・説明 | Rustのサイズ検証に残っていた784×560を941×672へ修正。文書のMod表記、物理px寸法、保存34設定の記載を揃えた。 |
| 音声処理 | Synthesizerの設定差分配送、Voiceのゲイン、発振器の周波数・テーブル選択、Filterの係数には変更時キャッシュがある。通常波形とADAAでは補間多項式・履歴が異なり、単純な共通化で置換できる重複ではない。 |
| GUIの寿命管理 | UI通知キュー、RefCellの借用解除、所有参照の保持はホスト再入に対応する役割を持つ。単なる重複処理として削除しない。 |

## 検証

- Rust 99テスト、Format、Clippy成功。
- 公式SDKヘッダによるLinux x86_64 ABI検証100インスタンスとGUI操作・再表示が成功。
- Sine全34項目の復元、float32/64の音声、オートメーション、保存・復元を既存テストで確認した。
- 文字列入力は128文字すべて非NULの場合と不正UTF-16を追加検証し、拒否時に出力値を保持することを確認した。

- SDK Validatorは47件成功。
- Windows x86_64 MSVCビルド成功。ZIP全169ファイルのCRC、PE x64、コミット・バージョン一致を確認した。

## 性能比較

標準19ケース、48 kHz・256サンプル、4秒分の生成。10ブロック、各ブロック内の変更前後38実行を無作為化。burn-inは各実行10ms以上かつ準備2秒分＋測定4秒分の演奏1周以上、ブロック間5秒。CPU 0に固定しseed=20261103で測定した。対応のある両側t検定とHolm補正を使用する。

全19ケースで音声ハッシュ・ピーク・RMSが一致した。全ケースでHolm補正後p=1.0となり有意差を検出しなかった。平均差は−0.41〜＋0.81%。有意差なしは同等性の証明とは区別する。本変更は初期化・値変換の重複除去であり、音声の計算式や履歴管理を変更せず、既存の機能検証と出力一致を併せて確認した。

単位はns/sample。差は変更後−変更前、CIは各ケースの平均対応差の95%信頼区間。標準偏差・全試行・診断値はJSONとログに記録する。

| ケース | ブロック数 | 変更前平均 | 変更後平均 | 差 | 95% CI | t | Holm p |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: |
| sine-mono | 10 | 36.932 | 36.904 | -0.028 | [-0.105, 0.049] | -0.816 | 1.000 |
| saw-bass | 10 | 61.644 | 61.690 | 0.046 | [-0.120, 0.211] | 0.627 | 1.000 |
| triangle-pluck | 10 | 113.188 | 113.531 | 0.343 | [-0.272, 0.957] | 1.262 | 1.000 |
| square-lead | 10 | 61.101 | 61.065 | -0.036 | [-0.246, 0.174] | -0.392 | 1.000 |
| saw-chords | 10 | 364.369 | 364.174 | -0.195 | [-3.974, 3.585] | -0.117 | 1.000 |
| slow-pad | 10 | 465.117 | 463.266 | -1.852 | [-4.622, 0.918] | -1.512 | 1.000 |
| three-osc-keys | 10 | 308.917 | 307.661 | -1.257 | [-7.809, 5.296] | -0.434 | 1.000 |
| phase-mod-bell | 10 | 174.482 | 174.541 | 0.059 | [-0.332, 0.450] | 0.341 | 1.000 |
| soft-bass | 10 | 86.257 | 86.237 | -0.020 | [-0.111, 0.072] | -0.490 | 1.000 |
| hard-lead | 10 | 71.900 | 72.482 | 0.582 | [-0.651, 1.816] | 1.068 | 1.000 |
| idle-pad | 10 | 140.220 | 139.943 | -0.277 | [-2.161, 1.608] | -0.332 | 1.000 |
| auto-cutoff | 10 | 378.606 | 378.416 | -0.191 | [-5.504, 5.123] | -0.081 | 1.000 |
| auto-resonance | 10 | 418.497 | 421.746 | 3.249 | [-1.899, 8.397] | 1.428 | 1.000 |
| auto-drive | 10 | 605.188 | 603.334 | -1.854 | [-6.632, 2.924] | -0.878 | 1.000 |
| auto-mix | 10 | 603.207 | 602.908 | -0.299 | [-3.050, 2.453] | -0.246 | 1.000 |
| auto-pan | 10 | 408.053 | 409.435 | 1.383 | [-2.407, 5.172] | 0.825 | 1.000 |
| auto-volume | 10 | 388.897 | 390.744 | 1.846 | [-1.895, 5.587] | 1.117 | 1.000 |
| auto-width | 10 | 402.510 | 401.996 | -0.514 | [-3.702, 2.674] | -0.365 | 1.000 |
| auto-phase-mod | 10 | 205.880 | 205.466 | -0.414 | [-1.017, 0.190] | -1.549 | 1.000 |

## 記録

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/paired.json)
- [performance.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/performance.log)
- [tests.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/tests.log)
- [clippy.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/clippy.log)
- [gui.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/gui.log)
- [validator.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/validator.log)
- [windows.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/windows.log)
- [archive.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/archive.log)
- [gui-panel.png](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/gui-panel.png)
- [gui-choices.png](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/gui-choices.png)
- [gui-overlay.png](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/gui-overlay.png)
- [gui-voices.png](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/implementation-cleanup-2026-11-03/gui-voices.png)
