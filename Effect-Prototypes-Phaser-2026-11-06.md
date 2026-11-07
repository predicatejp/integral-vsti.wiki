[エフェクター試作](Effect-Prototypes-2026-11-06) / Phaser

更新した性能比較と試聴ZIPは[最適化調査（2026-11-07）](Effects-Optimization-Phaser-2026-11-07)を参照。以下は初期試作の記録。

# Phaser試作

[PR #76](https://github.com/predicatejp/sample-vsti/pull/76) · コミット [`840a805`](https://github.com/predicatejp/sample-vsti/commit/840a80525bc63f3fd16a4462b43c2f11601d0a81) · 基点 `main d63b2b5`
比較資料: [Phaserの方式調査](Effects-Phaser-2026-11-05)

6段同係数の正規化ラティス型allpassを追加した。処理音と原音の位相干渉で周波数特性に谷を作り、直前の処理音をフィードバックする。

全Voiceの出力を合成し、DistortionのDry/Wet混合後、Master Volumeの前へ接続する。初期設定と内蔵SineはOff。Off時は既存のMasterと1サンプルDry遅延の適用時刻を保つ。

GUIは1239×672 pxとし、既存パネルの右に専用グループを配置する。選択状態・ノブ位置は整数で保持し、VST3へは正規化値を渡す。On/Offは変更点で切り替え、連続パラメーターはホストの変更点間を正規化空間で線形補間する。On/Off・処理停止・サンプルレート変更で履歴を初期化し、ノート終了後は残った尾部を処理する。

![Phaserの操作画面](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/gui/phaser.png)

## パラメーター

`k`はUIが保持する整数tick。FeedbackとMixは百分率を100で割ってDSPへ渡す。

| パラメーター | 範囲 | 初期値 | 整数tickからの換算 | ParamID |
| --- | --- | --- | --- | --- |
| Phaser | Off / On | Off | 0 / 1 | `0x50480000` |
| Center | 100〜4000 Hz | 1000 Hz | `k=0..400`、`100×40^(k/400)` Hz | `0x50480001` |
| Depth | 0〜2400 cent | 1200 cent | `k=0..240`、`10k` cent | `0x50480002` |
| Rate | 0.05〜5 Hz | 0.5 Hz | `k=0..495`、`0.05+k/100` Hz | `0x50480003` |
| Feedback | −95〜95% | 50% | `k=0..190`、`k−95` % | `0x50480004` |
| Mix | 0〜100% | 50% | `k=0..100`、`k` % | `0x50480005` |

## 処理

Centerは各段の位相が−90°になる周波数。左右共通LFOを`u[n]`として `f[n] = Center × 2^(Depth × u[n] / 1200)` で動かす。設定範囲内の設計周波数は25〜16000 Hzとなる。

```text
t = tan(π f / Fs)
a = (t−1)/(t+1),  b = 2√t/(t+1)
各段: y = a x + b s,  s' = b x − a s
```

`s`は各段・左右独立の状態。固定係数の伝達関数は `(a+z⁻¹)/(1+a z⁻¹)` である。Feedback=`g`なら先頭段へ `x[n]+g w[n−1]` を入力し、6段目の出力`w[n]`と原音を `(1−m)x[n]+m w[n]` で混合する。固定係数・Feedback=0・Mix=50%では3つのノッチができる。

64 samplesごとに現在のCenter・Depth・LFOから目標係数を設計し、その後64 samplesで`(a,b)`を線形補間する。端点の`a²+b²=1`に対し補間区間は`a²+b²≤1`となり、係数変更そのものによるラティス状態のエネルギー増加を抑える。Center・Depthの変更は次の係数更新から反映され、64 samplesかけてその目標へ移る。

LFOはf64のmodified coupled form（MCF）。各LFO周波数を`f_LFO`として `e = 2 sin(π f_LFO / Fs)`、`u' = u + e v`、`v' = v − e u'` の順で更新する。状態は `u=sin φ`、`v=cos φ √(1−(e/2)²)−sin φ (e/2)` に対応する。Rate変更時は新しい係数の座標へ変換して位相を維持する。 位相0から開始する。音声履歴は左右6段と帰還用の固定長状態で保持し、処理中の動的確保はない。

## 検証

- Rust 117テスト、fmt、clippyが成功。固定係数のインパルスエネルギー、6段の解析的な周波数応答、左右独立性、Rate変更時の位相継続を照合した。
- 44.1 / 48 / 96 / 192 kHzでインパルス応答を確認。Center・Feedbackの急変と最大Depth・Rateで係数二乗和の上限、出力の有限性、無音尾部の減衰を確認した。
- LinuxのSDK ABI試験は100インスタンス、float32/64、40設定の保存・復元を通過。GUIの33ノブと新しいOn/Offを実入力で操作し、表示・再表示・編集通知を確認した。
- 保存形式はv22、324バイト。新設定の範囲外・非有限値・不正バージョン・途中切れを拒否する試験が成功した。独立したコードレビューでもラティス更新・係数補間・MCFの式を照合した。

## 試聴と測定

[Windows x86_64 ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr76-840a80525bc63f3fd16a4462b43c2f11601d0a81.zip) · [PR #76](https://github.com/predicatejp/sample-vsti/pull/76)

ビルドは`dev-840a80525bc63f3fd16a4462b43c2f11601d0a81`。ZIP内のPE x86_64、VST3バンドル配置、ライセンス、build-info.jsonとの一致を検証しました。

48 kHz・256サンプル、10ブロックの平均 ± 標本SD（ns／ステレオ1フレーム）です。

| 条件 | コンポーネント | 音源全体 |
| --- | ---: | ---: |
| Off | 1.088 ± 0.076 | 190.245 ± 0.482 |
| On・固定（系列入口） | 10.237 ± 0.037 | 200.511 ± 1.134 |
| On・固定（単一サンプル入口） | — | 228.219 ± 0.885 |
| On・オートメーション | — | 242.781 ± 0.544 |

条件・対応差・検定・全生値は[全体の測定報告](Effect-Prototypes-2026-11-06#速度比較)にまとめています。
