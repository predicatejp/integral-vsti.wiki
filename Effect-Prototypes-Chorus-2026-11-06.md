[エフェクター試作](Effect-Prototypes-2026-11-06) / Chorus

更新した性能比較と試聴ZIPは[最適化調査（2026-11-07）](Effects-Optimization-Chorus-2026-11-07)を参照。以下は初期試作の記録。

# Chorus試作

[PR #74](https://github.com/predicatejp/sample-vsti/pull/74) · コミット [`4d41f27`](https://github.com/predicatejp/sample-vsti/commit/4d41f278ac8f74e954b87c836ba86e47e8cc7ed5) · 基点 `main d63b2b5`
比較資料: [Chorusの方式調査](Effects-Chorus-2026-11-05)

左右1tapの可変遅延を追加した。線形補間と独立LFOで左右の遅延時間を動かす構成である。

全Voiceの出力を合成し、DistortionのDry/Wet混合後、Master Volumeの前へ接続する。初期設定と内蔵SineはOff。Off時は既存のMasterと1サンプルDry遅延の適用時刻を保つ。

GUIは1239×672 pxとし、既存パネルの右に専用グループを配置する。選択状態・ノブ位置は整数で保持し、VST3へは正規化値を渡す。On/Offは変更点で切り替え、連続パラメーターはホストの変更点間を正規化空間で線形補間する。On/Off・処理停止・サンプルレート変更で履歴を初期化し、ノート終了後は残った尾部を処理する。

![Chorusの操作画面](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/gui/chorus.png)

## パラメーター

`k`はUIが保持する整数tick。MixのDSP値は百分率を100で割った`m`とする。

| パラメーター | 範囲 | 初期値 | 整数tickからの換算 | ParamID |
| --- | --- | --- | --- | --- |
| Chorus | Off / On | Off | 0 / 1 | `0x43480000` |
| Time | 5〜40 ms | 20 ms | `k=0..350`、`5+k/10` ms | `0x43480001` |
| Depth | 0〜5 ms | 2 ms | `k=0..50`、`k/10` ms | `0x43480002` |
| Rate | 0.05〜5 Hz | 0.7 Hz | `k=0..495`、`0.05+k/100` Hz | `0x43480003` |
| Mix | 0〜100% | 50% | `k=0..100`、`k` % | `0x43480004` |

## 処理

サンプルレートを`Fs`、Timeを`T` ms、Depthを`A` ms、各チャンネルのLFOを`u_c[n]`とすると、遅延長は `D_c[n] = Fs × (T + A u_c[n]) / 1000` samples。

`j=floor(D_c)`、`r=D_c−j` として、遅延出力と最終出力は次の通り。

```text
w_c[n] = (1−r) x_c[n−j] + r x_c[n−j−1]
y_c[n] = (1−m) x_c[n] + m w_c[n]
```

LFOはf64のmodified coupled form（MCF）。各LFO周波数を`f_LFO`として `e = 2 sin(π f_LFO / Fs)`、`u' = u + e v`、`v' = v − e u'` の順で更新する。状態は `u=sin φ`、`v=cos φ √(1−(e/2)²)−sin φ (e/2)` に対応する。Rate変更時は新しい係数の座標へ変換して位相を維持する。 左はRate、右はRate×0.83で進め、初期位相は左0、右πとする。Timeを動かすと読出し位置が移動し、移動中の音高も変化する。

履歴はsetup時に確保する。`ceil(Fs×0.045)+2`を次の2の累乗へ切り上げ、最大1,048,576 stereo f64 frames（16 MiB）までとする。上限超過・確保失敗は`setupProcessing`で拒否する。処理中の確保や全領域の消去は行わず、有効履歴長で初期化前の内容を無効にする。

## 検証

- Rust 118テスト、fmt、clippyが成功。分数遅延のインパルス時刻・左右独立性・LFOの位相継続・履歴初期化・資源制限を検証した。
- 44.1 / 48 / 96 / 192 kHzと設定端点で有限な出力を確認し、単一サンプル処理と系列処理を照合した。
- LinuxのSDK ABI試験は100インスタンス、float32/64、39設定の保存・復元を通過。GUIの32ノブと新しいOn/Offを実入力で操作し、表示・再表示・編集通知を確認した。
- 保存形式はv20、316バイト。新設定の範囲外・非有限値・不正バージョン・途中切れを拒否する試験が成功した。

## 試聴と測定

[Windows x86_64 ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr74-4d41f278ac8f74e954b87c836ba86e47e8cc7ed5.zip) · [PR #74](https://github.com/predicatejp/sample-vsti/pull/74)

ビルドは`dev-4d41f278ac8f74e954b87c836ba86e47e8cc7ed5`。ZIP内のPE x86_64、VST3バンドル配置、ライセンス、build-info.jsonとの一致を検証しました。

48 kHz・256サンプル、10ブロックの平均 ± 標本SD（ns／ステレオ1フレーム）です。

| 条件 | コンポーネント | 音源全体 |
| --- | ---: | ---: |
| Off | 1.116 ± 0.018 | 188.751 ± 2.354 |
| On・固定（系列入口） | 6.593 ± 0.094 | 193.487 ± 0.410 |
| On・固定（単一サンプル入口） | — | 229.913 ± 1.329 |
| On・オートメーション | — | 245.184 ± 3.287 |

条件・対応差・検定・全生値は[全体の測定報告](Effect-Prototypes-2026-11-06#速度比較)にまとめています。
