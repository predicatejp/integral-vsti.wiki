[エフェクト試作一覧](Effect-Prototypes-2026-11-06) / Compressor

更新した性能比較と試聴ZIPは[最適化調査（2026-11-07）](Effects-Optimization-Compressor-2026-11-07)を参照。以下は初期試作の記録。

# Compressor の試作

[方式比較の調査記録](Effects-Compressor-2026-11-05)を基に、左右の sample peak を共有し、減衰 dB を平滑化する方式を実装した。[PR #77](https://github.com/predicatejp/sample-vsti/pull/77)、対象コミットは [`e1d334a82d1c7b6b63742efc56252a121f0580dc`](https://github.com/predicatejp/sample-vsti/commit/e1d334a82d1c7b6b63742efc56252a121f0580dc)。

## 処理配置と方式

```text
各 Voice: Oscillator → Amp → Filter → Distortion
全 Voice を加算 → Compressor → Master → ステレオ出力
```

入力を `xL[n], xR[n]`、Threshold を `T` dB、Ratio を `R`、Knee を `W` dB とする。左右で大きい振幅を検出し、共通の目標減衰量 `r[n]` を計算する。

```text
p[n] = max(abs(xL[n]), abs(xR[n]))
d[n] = 20 log10(p[n]) − T
s = 1 − 1/R

W > 0:
  d ≤ −W/2:  r = 0
  −W/2 < d < W/2:  r = s × (d + W/2)² / (2W)
  d ≥ W/2:  r = s × d
W = 0:  r = s × max(d, 0)
```

無圧縮域は線形振幅の境界で判定し、対数計算を省く。`r[n]` が現在の減衰 `e[n−1]` より大きい場合は Attack、それ以外は Release を用いる。

```text
a = exp(−1000 / (time_ms × sample_rate))    # 0 ms は a = 0
e[n] = r[n] + a × (e[n−1] − r[n])
g[n] = 10^((Makeup − e[n]) / 20)
yL,R[n] = xL,R[n] × ((1 − Mix/100) + g[n] × Mix/100)
```

Attack/Release は減衰 dB の目標差が約63.2%変化する時定数。Makeup は処理音だけへ掛け、左右に同じ gain を適用する。設定変更時に時間係数・Makeup 倍率・Knee 下端を更新し、音声処理中のメモリ確保を行わない。

初期値と内蔵 Sine は Off。Off では既存の音声と Master オートメーションの適用時刻を保ち、On/Off の切替で減衰履歴をリセットする。追加遅延は0サンプルで、Distortion を含む申告遅延は1サンプル。

## パラメーター

UI の保持値は整数 tick。時間は `tick=0 → 0 ms`、`tick=1..401 → 10^((tick−1)/100) ms` とし、1〜10000 ms を100 tickで10倍にする。

| パラメーター | 範囲 | 初期値 | UI の整数値と換算 | ParamID |
| --- | --- | --- | --- | --- |
| Compressor | Off / On | Off | 選択番号0 / 1 | `0x434f0000` |
| Threshold | −60〜0 dB | −18 dB | 0〜600、`tick/10 − 60` | `0x434f0001` |
| Ratio | 1〜20 | 4 | 0〜190、`1 + tick/10` | `0x434f0002` |
| Attack | 0〜10000 ms | 10 ms | 0〜401、上記時間軸 | `0x434f0003` |
| Release | 0〜10000 ms | 100 ms | 0〜401、上記時間軸 | `0x434f0004` |
| Knee | 0〜24 dB | 6 dB | 0〜240、`tick/10` | `0x434f0005` |
| Makeup | 0〜24 dB | 0 dB | 0〜240、`tick/10` | `0x434f0006` |
| Mix | 0〜100% | 100% | 0〜100、1%刻み | `0x434f0007` |

VST3では Off/On を変更点で切り替え、他の追加パラメーターは正規化値を変更点間で線形補間する。音色設定42個と Program を公開し、保存形式 v24 は340 bytes。

## 操作画面と検証

既存の941×672部分の配置を保ち、右側へ専用パネルを追加した。全体は1354×672ピクセル。

![Compressor の操作画面](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/gui/compressor.png)

ローカル検証は Rust 115テスト、fmt、Clippy、2種類の standalone benchmark のコンパイルが成功。公式 SDK を使う ABI 試験では float32/64・100インスタンス・ノート・オートメーション・保存復元・ライフサイクルを検証した。GUI は全42設定の実マウス操作、編集通知、再表示と復元を確認した。

追加 DSP 試験は静特性、soft knee、時間定数、左右連動、Mix、リセット、全 Voice 加算後・Master 前への接続、および44.1/48/96 kHzでのサンプル単位と可変ブロックの一致を検証する。保存試験は追加8設定の境界外・非有限値と非現行バージョンの拒否を確認する。

実装: [Compressor](https://github.com/predicatejp/sample-vsti/blob/e1d334a82d1c7b6b63742efc56252a121f0580dc/src/compressor.rs)、[パラメーター](https://github.com/predicatejp/sample-vsti/blob/e1d334a82d1c7b6b63742efc56252a121f0580dc/src/parameters.rs)。追加依存は0。mainとの差分は14ファイル、525行追加・75行削除。

## 試聴と測定

[Windows x86_64 ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr77-e1d334a82d1c7b6b63742efc56252a121f0580dc.zip) · [PR #77](https://github.com/predicatejp/sample-vsti/pull/77)

ビルドは`dev-e1d334a82d1c7b6b63742efc56252a121f0580dc`。ZIP内のPE x86_64、VST3バンドル配置、ライセンス、build-info.jsonとの一致を検証しました。

48 kHz・256サンプル、10ブロックの平均 ± 標本SD（ns／ステレオ1フレーム）です。

| 条件 | コンポーネント | 音源全体 |
| --- | ---: | ---: |
| Off | 0.431 ± 0.038 | 187.468 ± 0.326 |
| On・固定（系列入口） | 15.776 ± 0.077 | 203.850 ± 0.446 |
| On・固定（単一サンプル入口） | — | 246.945 ± 2.101 |
| On・オートメーション | — | 278.538 ± 0.856 |

条件・対応差・検定・全生値は[全体の測定報告](Effect-Prototypes-2026-11-06#速度比較)にまとめています。
