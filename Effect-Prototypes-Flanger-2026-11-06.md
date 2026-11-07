[エフェクター試作](Effect-Prototypes-2026-11-06) / Flanger

更新した性能比較と試聴ZIPは[最適化調査（2026-11-07）](Effects-Optimization-Flanger-2026-11-07)を参照。以下は初期試作の記録。

# Flanger試作

[PR #75](https://github.com/predicatejp/sample-vsti/pull/75) · コミット [`a4aa3ea`](https://github.com/predicatejp/sample-vsti/commit/a4aa3ead8f1e095fea73a246b6d4e909153adea6) · 基点 `main d63b2b5`
比較資料: [Flangerの方式調査](Effects-Flanger-2026-11-05)

短い可変遅延と、遅延出力を入力へ戻すフィードバックを追加した。左右は独立した音声履歴と共通のLFOを持つ。

全Voiceの出力を合成し、DistortionのDry/Wet混合後、Master Volumeの前へ接続する。初期設定と内蔵SineはOff。Off時は既存のMasterと1サンプルDry遅延の適用時刻を保つ。

GUIは1239×672 pxとし、既存パネルの右に専用グループを配置する。選択状態・ノブ位置は整数で保持し、VST3へは正規化値を渡す。On/Offは変更点で切り替え、連続パラメーターはホストの変更点間を正規化空間で線形補間する。On/Off・処理停止・サンプルレート変更で履歴を初期化し、ノート終了後は残った尾部を処理する。

![Flangerの操作画面](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/gui/flanger.png)

## パラメーター

`k`はUIが保持する整数tick。FeedbackとMixは百分率を100で割ってDSPへ渡す。

| パラメーター | 範囲 | 初期値 | 整数tickからの換算 | ParamID |
| --- | --- | --- | --- | --- |
| Flanger | Off / On | Off | 0 / 1 | `0x464c0000` |
| Time | 1〜10 ms | 2.5 ms | `k=0..90`、`1+k/10` ms | `0x464c0001` |
| Depth | 0〜0.95 ms | 0.5 ms | `k=0..95`、`k/100` ms | `0x464c0002` |
| Rate | 0.05〜5 Hz | 0.25 Hz | `k=0..495`、`0.05+k/100` Hz | `0x464c0003` |
| Feedback | −95〜95% | 50% | `k=0..190`、`k−95` % | `0x464c0004` |
| Mix | 0〜100% | 50% | `k=0..100`、`k` % | `0x464c0005` |

## 処理

入力を`x`、履歴へ書く値を`v`、Feedbackを`g`、Mixを`m`とする。遅延長は `D[n] = Fs × (Time + Depth × u[n]) / 1000` samples。`j=floor(D)`、`r=D−j` として各チャンネルを次の順で処理する。

```text
w[n] = (1−r) v[n−j] + r v[n−j−1]
v[n] = x[n] + g w[n]
y[n] = (1−m) x[n] + m w[n]
```

最小遅延は0.05 msで、44.1 kHz以上では2 samplesより長い。現在の書込み値を同時刻の帰還として読み出さない。正負のFeedbackで帰還の極性を変え、Timeの変更では読出し位置と音高が動く。

LFOはf64のmodified coupled form（MCF）。各LFO周波数を`f_LFO`として `e = 2 sin(π f_LFO / Fs)`、`u' = u + e v`、`v' = v − e u'` の順で更新する。状態は `u=sin φ`、`v=cos φ √(1−(e/2)²)−sin φ (e/2)` に対応する。Rate変更時は新しい係数の座標へ変換して位相を維持する。 左右共通の正弦LFOを位相0から開始する。

履歴はsetup時に確保する。`ceil(Fs×0.01095)+2`を次の2の累乗へ切り上げ、最大1,048,576 stereo f64 frames（16 MiB）までとする。上限超過・確保失敗は`setupProcessing`で拒否する。処理中は確保せず、初期化時は有効履歴長を0へ戻す。

## 検証

- Rust 117テスト、fmt、clippyが成功。正負のFeedbackについてインパルスの反復時刻・振幅・極性、左右独立性、Rate変更時の位相継続、履歴初期化を検証した。
- 44.1 / 48 / 96 / 192 kHzで遅延とFeedbackを動かして有限性を確認し、処理中のバッファ再確保がないこと、単一サンプル処理と系列処理の一致を確認した。
- LinuxのSDK ABI試験は100インスタンス、float32/64、40設定の保存・復元を通過。GUIの33ノブと新しいOn/Offを実入力で操作し、表示・再表示・編集通知を確認した。
- 保存形式はv21、324バイト。新設定の範囲外・非有限値・不正バージョン・途中切れを拒否する試験が成功した。

## 試聴と測定

[Windows x86_64 ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr75-a4aa3ead8f1e095fea73a246b6d4e909153adea6.zip) · [PR #75](https://github.com/predicatejp/sample-vsti/pull/75)

ビルドは`dev-a4aa3ead8f1e095fea73a246b6d4e909153adea6`。ZIP内のPE x86_64、VST3バンドル配置、ライセンス、build-info.jsonとの一致を検証しました。

48 kHz・256サンプル、10ブロックの平均 ± 標本SD（ns／ステレオ1フレーム）です。

| 条件 | コンポーネント | 音源全体 |
| --- | ---: | ---: |
| Off | 1.285 ± 0.047 | 187.722 ± 0.128 |
| On・固定（系列入口） | 4.122 ± 0.045 | 191.868 ± 1.519 |
| On・固定（単一サンプル入口） | — | 225.354 ± 0.656 |
| On・オートメーション | — | 238.221 ± 0.466 |

条件・対応差・検定・全生値は[全体の測定報告](Effect-Prototypes-2026-11-06#速度比較)にまとめています。
