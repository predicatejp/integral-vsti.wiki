# AmpとFilter Amountのベロシティ感度

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

実装コミット: `866e96ce4a574e96bf29e1f85cfa6a99a2562501`。比較元main: `2590ddad45f366b7ed0bba7a0cbb002f265dfe18`。

[PR #92](https://github.com/predicatejp/integral-vsti/pull/92)

## 動作

感度S（0〜1）とNote OnのベロシティV（0〜1）から、倍率 `1 − S × (1 − V)` を求める。AmpとFilterで感度を独立させる。

| Sens | V=0 | V=0.25 | V=1 |
| --- | --- | --- | --- |
| 0% | 1 | 1 | 1 |
| 50% | 0.5 | 0.625 | 1 |
| 100% | 0 | 0.25 | 1 |

Ampは音量AHDSRの目標実効振幅0.5へ、Filterは符号を保ったCutoff Amountへ乗じる。初期値はAmp=100%、Filter=0%。内蔵Sineも同じ感度とする。ベロシティ0のNote Onも受理する。

Voiceがノートのベロシティをrelease中も保持し、ノート・感度・Amountの更新時に適用値を計算する。単サンプル生成と系列生成は同じ適用値を読み、サンプルごとには感度計算を追加しない。感度変更はエンベロープの時刻をリセットしない。再Note Onは現在の振幅から新しい目標へattack時間全体で移行する。

## UIと保存

Ampのタイトルは他のパネルと同じ左上位置に固定し、Sensはタイトル行の右上に置く。その直下にA/H/D/S/Rを横一列で置き、上下・行間の余白は9.6物理px、パネル高は182.4物理pxとする。Filterは上段にF/Res/Amt/Sens、下段にAHDSRを配置する。感度ノブは1%刻みの整数tickとし、0/25/50/75/100%に目盛りを置く。ウィンドウは1172×728物理px。

![AmpとFilterに追加したSens](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/velocity-sensitivity-2026-11-12/gui-panel.png)

VST3のParamIDはAmp=`0x4153454e`、Filter Amount=`0x4653454e`。ホストには連続値として公開し、変更点の間を正規化空間で線形補間する。保存形式v34は1060バイトで、132設定を保存する。Program選択を加えたホスト公開数は133。

## 検証

Linux x86_64、Rust 1.99.1、X11/Xvfb・MesaソフトウェアOpenGLで検証した。

| 検証 | 結果 |
| --- | --- |
| Rust単体テスト | 155件成功 |
| fmt / Clippy全ターゲット | 成功 |
| VST3 ABI smoke | 100インスタンス、float32/64、保存復元、Sine選択、オートメーション、ライフサイクル成功 |
| GUI smoke | 全ノブの入力、整数tick、選択欄、交換、Off表示、オーバーレイ、閉じる・再表示が成功 |
| Steinberg Validator | 47件成功、失敗0 |
| Windows x86_64 MSVC | リリースビルドとZIP生成成功。PE x64、バージョン・コミット一致、CRC確認 |

音声の回帰試験は44.1/48/96 kHz、ベロシティ0/0.25/1、両感度0/50/100%、Amount±2400 cent、位相変調なし／ありを組み合わせた。感度を既定値とし、ベロシティとAmountを期待倍率で置き換えた音声を参照して、単サンプル・65サンプル系列の両経路を比較した。最大許容絶対差は1e-12。ノートオフとreleaseも照合し、Amp感度100%・ベロシティ0では厳密な無音を確認した。

別の試験で、感度変更後もattackの時計が継続すること、再発音が現在振幅から始まること、release中もフィルタ倍率が維持されること、Polyphony増加時に休止していたVoiceへ設定が配送されることを検証した。VST3側ではパラメーターの百分率・文字列の往復と、感度37.25%/83.5%を含む保存復元、プリセット再選択を検証した。
