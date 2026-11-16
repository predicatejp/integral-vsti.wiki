# 小さい見出しへの統一とDSPリセット

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-GUI) · [技術資料](Technical-Guide)

実装コミット: `6a4c797b9e06555b44a983387692304a8ef7dae5`。比較元main: `7e2f82d3e76e22440a173a912a84a1ccb076b7de`。

[PR #93](https://github.com/predicatejp/integral-vsti/pull/93)（base: main）。

## UI

Amp・Filter・EQ・MasterはOsc1/2/3・Eff 1/2/3と同じ19.2物理pxの薄字に揃えた。セクション見出し専用の共通色RGB(108, 123, 113)を使用する。Oscillator・Effectsの大見出しを削除し、各グループは同じ高さの3区画へ分ける。小見出しは区画の左上へ置く。

Offのエフェクトスロットは、枠・区切り線・見出し・背景を画面背景と50%合成する。種類選択リストと交換ボタンは合成後に描画し、通常表示を保つ。内部の選択欄・ノブ・ラベルは非表示とする。Filter・EQも同じ50%合成処理を使用する。

上部バーを全幅へ広げ、全列をバーの下から配置する。1172×728物理px。ピークメーター左側にResetボタンを置く。

![UI全体](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/ui-dsp-reset-2026-11-12/gui-panel.png)

## Resetの処理

1. GUIがインスタンス所有のatomicフラグへ要求を書き込む。
2. 次のVST3 processの先頭で、音声側が要求を1回消費する。0サンプルのパラメーターフラッシュも対象とする。
3. ノート・両AHDSR・Voiceフィルタ・発振器位相・ADAA履歴・乱数列を初期化する。全エフェクト、EQ、Limiterの履歴も初期化し、次のVoice割当を0へ戻す。
4. 音色設定・サンプルレート・テンポを保ち、同じブロックの後続Note Onから発音を受け付ける。

乱数は作成時の状態語を保持して巻き戻す。ディレイ・リバーブ等は既存の有効長管理によって履歴を無効化する。初期化時にメモリ確保・解放、ロック、ファイルI/O、再シードを行わない。通常ブロックには要求フラグの読出しを1回追加し、要求があるときだけswapで消費する。

## 検証

見出し・Off表示の調整後（`6a4c797`）にfmt・GUIを含むABI smoke・Windowsビルドを実施。以下のDSP単体テスト・Clippy・Validatorは`fe294b8`での結果。

Linux x86_64、Rust 1.99.1、X11/Xvfb・MesaソフトウェアOpenGLで確認。

| 検証 | 結果 |
| --- | --- |
| Rust単体テスト | 156件成功 |
| fmt / Clippy全ターゲット | 成功 |
| VST3 ABI smoke | 100インスタンス、float32/64、保存復元・オートメーション・ライフサイクル成功 |
| GUI操作・描画 | Resetのクリック、消音、保存値の保持、再発音、全コントロール、閉じる・再表示が成功。Filter・EQと3スロットのOff表示をOn表示と画面背景の50%合成値へ画素単位で照合 |
| Steinberg Validator | 47件成功、失敗0 |
| Windows x86_64 MSVC | ビルド・バンドルZIP生成、PE形式・バージョン・CRCを確認 |

DSPの比較は、3スロットをOff／Chorus／Compressor／Delay／Distortion／Phaser／Reverbへ切り替え、Keep／Zero／Randomを組み合わせた21条件。44.1／48／96kHz、Polyphony=4、Unison=7、Detune=25 cent、位相変調・Voiceフィルタ・EQ・Limiterを有効にして履歴を充填した。Reset後は現在の設定・レイテンシーが保たれ、発音数と次の割当が0となることを照合した。

KeepはReset直後、Zero／Randomは16,384サンプルの無音区間を挟んで再発音する。全出力が厳密な0となることと、同じ初期乱数状態・設定の音源との再発音後4,096サンプルの最大絶対差が10⁻⁴未満であることを確認した。リセット連打も同じ初期状態となる。VST3の処理中・停止中それぞれの0サンプル呼出しで要求が消費されることも検証した。

Windows配布ZIP: `SampleVsti-windows-x86_64-pr93-6a4c797b9e06555b44a983387692304a8ef7dae5.zip`（27,034,828 bytes）。SHA-256: `738cf0ae1c5f453a9ea05363cfddc682191dc23b87d39414f572c33ad23e39e0`。
