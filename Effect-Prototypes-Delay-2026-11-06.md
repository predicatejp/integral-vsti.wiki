[試作一覧・性能比較](Effect-Prototypes-2026-11-06) / Delay

更新した性能比較と試聴ZIPは[最適化調査（2026-11-07）](Effects-Optimization-Delay-2026-11-07)を参照。以下は初期試作の記録。

# Delay試作

[PR #71](https://github.com/predicatejp/sample-vsti/pull/71) · `de8708e21f2f138f10826a200f1f60a028b159ad`

全Voiceの出力を加算した後、Master Volumeの前に共通ステレオDelayを置きます。
方式の比較資料は[Delay調査](Effects-Delay-2026-11-05)、[VST3のテンポ同期調査](Effects-Delay-Tempo-Sync-2026-11-06)を参照してください。

## 時間指定と処理

Freeはms、SyncはホストBPMと音価で時間を指定します。四分音符を1とした長さを$q$とすると、$D = F_s 60q/\mathrm{BPM}$サンプルです。
BPMは各VST3処理ブロックで受け取り、値が変わったときだけ時間を計算します。
`IProcessContextRequirements`では`kNeedTempo`を返し、`ProcessContext`の`kTempoValid`を確認します。
取得前は120 BPM、欠測・非有限値・0以下では最後の有効値を保持します。
この受渡しは[VST3の要求インターフェース](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/classSteinberg_1_1Vst_1_1IProcessContextRequirements.html)と
[ProcessContext](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/structSteinberg_1_1Vst_1_1ProcessContext.html)に従います。

リングからの読出しは隣接2サンプルの線形補間です。Wetを$r$、Feedbackを$g$、Mixを$m$とすると、
ステレオの各チャンネルで書込みは$x+gr$、出力は$(1-m)x+mr$です。Ping-pongでは書込み側の$r$だけ左右を交換します。

時間変更は50 msで、旧位置と新位置の読出しを線形クロスフェードします。途中の変更は最新の目標を保持し、
進行中のフェードが終わった後に移行します。フィードバックへ返す信号も同じ線形混合です。
遅延時間は1サンプル〜8秒へクランプします。音楽的な再生停止・シーク・ループでも履歴を継続し、
音声処理停止またはOffへの切替時に履歴を無効化します。

## パラメーター

| 項目 | 範囲・選択肢 | 初期値 | GUIの整数値・換算 | ParamID |
| --- | --- | --- | --- | --- |
| Mode | Off / Free / Sync | Off | 選択番号0〜2 | `0x444c0000` |
| Time | 1〜8000 ms | 250 ms | 0〜390、$8000^{tick/390}$ ms | `0x444c0001` |
| Beat | 1/16、1/8 T、1/8、1/8 D、1/4 T、1/4、1/4 D、1/2、1/1 | 1/8 | 選択番号0〜8。T=三連、D=付点 | `0x444c0002` |
| Feedback | 0〜95% | 35% | 0〜95、1%刻み | `0x444c0003` |
| Mix | 0〜100% | 25% | 0〜100、1%刻み | `0x444c0004` |
| Route | Stereo / Ping-pong | Stereo | 選択番号0〜1 | `0x444c0005` |

Time・Beat・Mode・RouteはVST3の変更点まで値を保持して切り替え、Feedback・Mixは連続補間します。
初期音色と内蔵SineはOffです。保存形式v18は324 bytes、音色40項目とProgramの計41項目をホストへ公開します。

## 操作画面と資源

![Delay GUI](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/gui/delay.png)

GUIは1239×672 pxで、既存パネルの右に6項目を配置します。
リングはsetup時に2の冪長で確保します。48 kHzでは524,288ステレオフレーム、8 MiBです。
上限は64 MiBで、44.1〜384 kHzで8秒分を確保できます。過大な資源要求は`setupProcessing`で拒否します。
リセットは有効履歴数を0にする処理で、音声処理中のバッファ確保・全消去を避けます。

## 検証

Rustの116テスト、fmt、Clippy、SDKヘッダによるABI検証が成功しました。
ABI検証はfloat32/64、100インスタンス、状態保存・復元、サンプル位置、ライフサイクルを確認します。
GUIでは新規ノブを含む実入力、編集通知、保存、再表示を確認しました。
Delayのインパルス位置、分数遅延、フィードバック、左右交換、急速な時間変更、履歴破棄を検証し、
VST3のBPM有効フラグ・Context欠測・再生停止中のライブ発音も確認しました。

実装: [delay.rs](https://github.com/predicatejp/sample-vsti/blob/de8708e21f2f138f10826a200f1f60a028b159ad/src/delay.rs)

## 試聴と測定

[Windows x86_64 ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr71-de8708e21f2f138f10826a200f1f60a028b159ad.zip) · [PR #71](https://github.com/predicatejp/sample-vsti/pull/71)

ビルドは`dev-de8708e21f2f138f10826a200f1f60a028b159ad`。ZIP内のPE x86_64、VST3バンドル配置、ライセンス、build-info.jsonとの一致を検証しました。

48 kHz・256サンプル、10ブロックの平均 ± 標本SD（ns／ステレオ1フレーム）です。

| 条件 | コンポーネント | 音源全体 |
| --- | ---: | ---: |
| Off | 1.351 ± 0.049 | 188.486 ± 1.891 |
| Free・固定250 ms | 3.567 ± 0.019 | 191.423 ± 0.528 |
| Sync・固定250 ms | 3.570 ± 0.027 | 192.008 ± 0.643 |
| Free・時間変更 | — | 193.915 ± 0.255 |
| Sync・BPM変更 | — | 194.776 ± 2.794 |

条件・対応差・検定・全生値は[全体の測定報告](Effect-Prototypes-2026-11-06#速度比較)にまとめています。

![Delay Free/Sync](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/delay-sync-cost.png)

Sync − Freeの対応差（ns／ステレオ1フレーム、t検定の自由度9、95%CIは多重比較補正なし）：

| 条件 | 平均差 | 95% CI | t | p | Holm p |
| --- | ---: | --- | ---: | ---: | ---: |
| 固定 | +0.585 | [+0.138, +1.033] | 2.959 | 0.01597 | 0.1597 |
| 時間・BPM変更中 | +0.860 | [-1.212, +2.933] | 0.939 | 0.3722 | 1 |

固定時は120 BPMの1/8と250 msを対応させ、変更中は80〜160 BPMに対して同じ時間をFreeへ与えました。最大絶対波形差は固定時3.36×10⁻¹³、変更中5.65×10⁻¹³です。
