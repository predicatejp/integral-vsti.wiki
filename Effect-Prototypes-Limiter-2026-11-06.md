[エフェクト試作一覧](Effect-Prototypes-2026-11-06) / Limiter

更新した性能比較と試聴ZIPは[最適化調査（2026-11-07）](Effects-Optimization-Limiter-2026-11-07)を参照。以下は初期試作の記録。

# Limiter の試作

[方式比較の調査記録](Effects-Limiter-2026-11-05)を基に、左右 sample peak の最大値窓と矩形平均を使う固定先読み方式を実装した。[PR #78](https://github.com/predicatejp/sample-vsti/pull/78)、対象コミットは [`a02d90f915f5b49727f3bbea951e4c0aa2376495`](https://github.com/predicatejp/sample-vsti/commit/a02d90f915f5b49727f3bbea951e4c0aa2376495)。

## 処理配置と方式

```text
各 Voice: Oscillator → Amp → Filter → Distortion
全 Voice を加算 → Limiter → Master → ステレオ出力
```

先読みを `D=240` サンプル、窓長を `D+1=241` とする。Input Gain を入力時点で掛け、左右の大きい sample peak を減少順 queue に保持して最大値を取り出す。

```text
uL,R[n] = xL,R[n] × 10^(InputGain[n]/20)
p[n] = max(abs(uL[n]), abs(uR[n]))
M[n] = max(p[n−D], …, p[n])
a = exp(−1000 / (Release_ms × sample_rate))    # 0 ms は a = 0
E[n] = max(M[n], M[n] + a × (E[n−1] − M[n]))
A[n] = (E[n−D] + … + E[n]) / (D+1)
C[n] = 10^(Ceiling[n]/20)
g[n] = C[n]/A[n]  if A[n] > C[n], otherwise 1
yL,R[n] = uL,R[n−D] × g[n]
```

検出包絡は即時上昇・Releaseによる下降を行い、その後に矩形平均を掛ける。出力時刻のピークは平均に使う全最大値窓に含まれるため、平均包絡 `A[n]` は `p[n−D]` 以上となり、左右共通の gain で上限を制御できる。**Ceiling は Master 前の sample peak 上限**であり、最終出力にはその後の Master 倍率が掛かる。

Release は検出包絡の目標差が約63.2%戻る時定数で、矩形平均を含む全体の復帰時間とは区別する。最大値 queue・音声遅延・平均履歴は固定配列とし、音声処理中のメモリ確保を行わない。

先読みはサンプル数固定で、48 kHzでは5 ms、44.1 kHzでは約5.44 ms、96 kHzでは2.5 ms。Distortion の1サンプルと合わせ、**On/Off とも241サンプルをVST3へ申告する**。

初期値と内蔵 Sine は Off。Off の出力は既存の Master 適用時刻を含む原音を240サンプル遅らせた信号であり、Input Gain・検出 gain は掛けない。Off 中も処理音の遅延、ピーク検出、Release、矩形平均を進めるため、Onへ切り替えた時点で対応する履歴が揃う。処理停止時は音声・検出履歴を消去する。

## パラメーター

UI の保持値は整数 tick。Release は `tick=0 → 0 ms`、`tick=1..401 → 10^((tick−1)/100) ms` とし、1〜10000 ms を100 tickで10倍にする。

| パラメーター | 範囲 | 初期値 | UI の整数値と換算 | ParamID |
| --- | --- | --- | --- | --- |
| Limiter | Off / On | Off | 選択番号0 / 1 | `0x4c490000` |
| Ceiling | −24〜0 dBFS | −1 dBFS | 0〜240、`tick/10 − 24` | `0x4c490001` |
| Release | 0〜10000 ms | 100 ms | 0〜401、上記時間軸 | `0x4c490002` |
| Input Gain | 0〜24 dB | 0 dB | 0〜240、`tick/10` | `0x4c490003` |

VST3では Off/On を変更点で切り替え、他の追加パラメーターは正規化値を変更点間で線形補間する。音色設定38個と Program を公開し、保存形式 v25 は308 bytes。

## 操作画面と検証

既存の941×672部分の配置を保ち、右側へ専用パネルを追加した。全体は1238×672ピクセル。

![Limiter の操作画面](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/gui/limiter.png)

ローカル検証は Rust 115テスト、fmt、Clippy、2種類の standalone benchmark のコンパイルが成功。公式 SDK を使う ABI 試験では float32/64・100インスタンス・ノート・オートメーション・保存復元・ライフサイクルを検証し、既存音声の参照にも申告遅延を反映した。GUI は全38設定の実マウス操作、編集通知、再表示と復元を確認した。

追加 DSP 試験は44.1/48/96 kHzでの起動直後・急なCeiling/Input Gain/Release変更時の sample peak 上限、左右連動、Offの純遅延、切替時の信号継続、停止時の履歴消去、サンプル単位と可変ブロックの一致を検証する。保存試験は追加4設定の境界外・非有限値と非現行バージョンの拒否を確認する。

実装: [Limiter](https://github.com/predicatejp/sample-vsti/blob/a02d90f915f5b49727f3bbea951e4c0aa2376495/src/limiter.rs)、[パラメーター](https://github.com/predicatejp/sample-vsti/blob/a02d90f915f5b49727f3bbea951e4c0aa2376495/src/parameters.rs)。追加依存は0。mainとの差分は17ファイル、580行追加・118行削除。

## 試聴と測定

[Windows x86_64 ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr78-a02d90f915f5b49727f3bbea951e4c0aa2376495.zip) · [PR #78](https://github.com/predicatejp/sample-vsti/pull/78)

ビルドは`dev-a02d90f915f5b49727f3bbea951e4c0aa2376495`。ZIP内のPE x86_64、VST3バンドル配置、ライセンス、build-info.jsonとの一致を検証しました。

48 kHz・256サンプル、10ブロックの平均 ± 標本SD（ns／ステレオ1フレーム）です。

| 条件 | コンポーネント | 音源全体 |
| --- | ---: | ---: |
| Off | 7.445 ± 0.043 | 195.079 ± 0.226 |
| On・固定（系列入口） | 7.849 ± 0.124 | 196.130 ± 0.874 |
| On・固定（単一サンプル入口） | — | 229.812 ± 0.315 |
| On・オートメーション | — | 257.695 ± 0.636 |

条件・対応差・検定・全生値は[全体の測定報告](Effect-Prototypes-2026-11-06#速度比較)にまとめています。

固定Onの速度測定設定はCeiling=−1 dB、Release=100 ms、Input Gain=+6 dBです。
