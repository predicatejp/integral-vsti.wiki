[エフェクト試作一覧](Effect-Prototypes-2026-11-06) / Reverb

更新した性能比較と試聴ZIPは[最適化調査（2026-11-07）](Effects-Optimization-Reverb-2026-11-07)を参照。以下は初期試作の記録。

# Reverb試作 — 8本のFDN

全Voiceの出力へ共通のステレオ残響を加える試作です。[Reverbの方式比較研究](Effects-Reverb-2026-11-05)にあるFDNを、8本の遅延線とHouseholder行列で構成しています。

- Draft PR: [#72](https://github.com/predicatejp/sample-vsti/pull/72)
- 実装: [`9d68a552eb56928dc6533c0db68ff21ca866c54d`](https://github.com/predicatejp/sample-vsti/commit/9d68a552eb56928dc6533c0db68ff21ca866c54d)
- DSP: [`src/reverb.rs`](https://github.com/predicatejp/sample-vsti/blob/9d68a552eb56928dc6533c0db68ff21ca866c54d/src/reverb.rs)

## 処理配置と方式

各VoiceのOscillator → Amp → Filter → Distortionを処理し、全VoiceのDry/Wetを合成した後、**Reverb → Master Volume**の順に通します。Reverbの左右入力は共通の8線へ注入し、異なる符号列で左右の残響を取り出します。

各線の遅延長は、48 kHz・Size 100%を基準とする
`[1493, 1747, 1999, 2287, 2591, 2927, 3301, 3917]`サンプルです。ホストレートとSizeに比例させ、整数サンプルへ丸めます。

遅延線の読出しを$d_i$、帰還LPFの状態を$l_i$、遅延長を$L_i$、サンプルレートを$f_s$とすると、帰還は次の形です。

$$
\alpha=1-e^{-2\pi f_d/f_s},\qquad
l_i\leftarrow l_i+\alpha(d_i-l_i),\qquad
v_i=10^{-3L_i/(f_sT)}l_i
$$

$$
w_i=\frac{x_L+s_i x_R}{\sqrt8}+v_i-\frac14\sum_{j=0}^{7}v_j
$$

$w_i$を遅延線へ書き込みます。$T$はDecay、$f_d$はDamping、$s_i$は右入力の符号列です。帰還の混合行列は$H=I-\frac14\mathbf1\mathbf1^T$となり、直交行列のHouseholder変換です。左右の読出しも$1/\sqrt8$を掛けた符号付き和です。

Mixを$m\in[0,1]$として、最終出力は$y=(1-m)x+m\,wet$です。Decayは遅延長別に設定する低域の設計T60であり、Dampingを含めた全帯域共通の残響時間ではありません。

## パラメータ

GUIは整数tick $t$を保持し、次の式で実単位へ変換します。VST3側はEnable以外を連続値として公開します。

| パラメータ | 範囲 | 初期値 | GUIの整数tickと換算 |
| --- | --- | --- | --- |
| Reverb Enable | Off / On | Off | 選択番号0 / 1 |
| Decay | 0.1〜10 s | 2 s | $t=0\ldots200$, $0.1\times100^{t/200}$ s |
| Damping | 500〜20,000 Hz | 6,000 Hz | $t=0\ldots300$, $500\times40^{t/300}$ Hz |
| Size | 50〜200% | 100% | $t=0\ldots150$, $50+t$ % |
| Mix | 0〜100% | 25% | $t=0\ldots100$, $t$ % |

EnableとSizeはVST3の変更点で切り替え、Decay・Damping・Mixは正規化空間で線形補間します。Size変更およびOff/On切替では尾部をリセットします。Decay・Damping・Mixの変更では履歴を継続します。初期音色と内蔵SineはOffです。

ParamIDは`0x52560000`〜`0x52560004`。追加後は39音色パラメータとProgramの計40項目を公開します。保存形式はv19・316バイトで、追加設定を実単位で保存します。

## 状態と資源

`Reverb`がデータ保持専用の`ReverbState`を所有し、サンプル処理は`process_sample`で行います。履歴はsetup時に最大Sizeの長さを確保し、各線262,144サンプル・8線合計16 MiBを上限とします。44.1〜384 kHzはこの資源上限に収まります。44.1 kHz未満・非有限値・履歴上限を超えるレートや確保不能は`setupProcessing`で拒否します。

音声処理中のパラメータ変更では再確保しません。リセットは各線の充填待ち数を戻すことで古い履歴を無効化し、大きなバッファの全消去を避けます。音声処理停止でも尾部をリセットします。ホストへ申告する既存の1サンプル遅延を維持します。

## GUI

既存の941×672 pxの操作盤の右へReverbパネルを追加し、全体を1277×672 pxに拡張しています。タイトル行にOff/On、2行のノブに4つの数値パラメータを配置します。

![Reverb試作の操作画面](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/gui/reverb.png)

## 検証

- Rustテストでステレオインパルス尾部、リセット後の無音、OffとMix=0の原音一致、Size変更時の確保領域維持を確認しました。
- 不正・過大なサンプルレートで準備を拒否し、既存の音声履歴を保持すること、384 kHzで準備できることを確認しました。
- Synthの単一サンプル生成と系列生成、Masterの適用時刻、停止後の無音を照合しました。
- 保存形式の往復、追加値の範囲外・非有限値・選択番号の端数を拒否する試験が成功しました。
- ローカルのRustテスト、Clippy、fmt、およびLinuxのSDK ABI・GUI試験が成功しました。ABI試験はfloat32/64、100インスタンス、状態保存・復元、ライフサイクルを確認し、GUI試験は追加コントロール、編集通知、再表示を確認しています。

## 試聴と測定

[Windows x86_64 ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr72-9d68a552eb56928dc6533c0db68ff21ca866c54d.zip) · [PR #72](https://github.com/predicatejp/sample-vsti/pull/72)

ビルドは`dev-9d68a552eb56928dc6533c0db68ff21ca866c54d`。ZIP内のPE x86_64、VST3バンドル配置、ライセンス、build-info.jsonとの一致を検証しました。

48 kHz・256サンプル、10ブロックの平均 ± 標本SD（ns／ステレオ1フレーム）です。

| 条件 | コンポーネント | 音源全体 |
| --- | ---: | ---: |
| Off | 1.019 ± 0.106 | 188.127 ± 0.702 |
| On・固定（系列入口） | 10.140 ± 0.055 | 198.641 ± 0.257 |
| On・固定（単一サンプル入口） | — | 233.677 ± 1.113 |
| On・オートメーション | — | 314.403 ± 3.748 |

条件・対応差・検定・全生値は[全体の測定報告](Effect-Prototypes-2026-11-06#速度比較)にまとめています。
