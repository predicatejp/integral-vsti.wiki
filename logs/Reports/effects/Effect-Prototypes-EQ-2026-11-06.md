[エフェクト試作一覧](Effect-Prototypes-2026-11-06) / EQ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

性能比較は[最適化調査（2026-11-07）](Effects-Optimization-EQ-2026-11-07)を参照。操作画面とビルド情報は2026-11-07のUI更新を反映しています。

# EQ試作 — 3帯域のTPT SVF

[現行EQの位相周波数特性（帯域別・3段合成の図）](Effects-EQ-Phase-2026-11-07)

全Voiceの合成音をLow shelf・Peak・High shelfの3帯域で調整する試作です。[EQの方式比較研究](Effects-EQ-2026-11-05)を踏まえ、係数変更時にも台形積分器の状態を保持するTPT SVFを使います。

- Draft PR: [#73](https://github.com/predicatejp/integral-vsti/pull/73)
- 実装: [`71f2eb5079f2e47916f276203165e8ab17d5bc4b`](https://github.com/predicatejp/integral-vsti/commit/71f2eb5079f2e47916f276203165e8ab17d5bc4b)
- DSP: [`src/eq.rs`](https://github.com/predicatejp/integral-vsti/blob/5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d/src/eq.rs)

## 処理配置と方式

各VoiceのOscillator → Amp → Filter → Distortionを処理し、全VoiceのDry/Wetを合成した後、**Low shelf → Peak → High shelf → Master Volume**の順に通します。各帯域は左右共通の係数と左右独立の積分器状態を持ちます。

各帯域で$A=10^{Gain/40}$、$g_0=\tan(\pi f/f_s)$とし、次の係数で出力を混合します。棚型の傾斜は固定です。

| 帯域 | $g$ | $k$ | $m_0$ | $m_1$ | $m_2$ |
| --- | --- | --- | --- | --- | --- |
| Low shelf | $g_0/\sqrt A$ | $\sqrt2$ | $1$ | $\sqrt2(A-1)$ | $A^2-1$ |
| Peak | $g_0$ | $1/(QA)$ | $1$ | $k(A^2-1)$ | $0$ |
| High shelf | $g_0\sqrt A$ | $\sqrt2$ | $A^2$ | $\sqrt2(1-A)A$ | $1-A^2$ |

$$
a_1=\frac1{1+g(g+k)},\qquad a_2=ga_1,\qquad a_3=g^2a_1
$$

2つの状態を$s_1,s_2$として、1サンプルを次の式で処理します。

$$
v_3=x-s_2,\quad v_1=a_1s_1+a_2v_3,\quad v_2=s_2+a_2s_1+a_3v_3
$$

$$
y=m_0x+m_1v_1+m_2v_2,\qquad
s_1\leftarrow2v_1-s_1,\qquad s_2\leftarrow2v_2-s_2
$$

Gain=0 dBでは$(m_0,m_1,m_2)=(1,0,0)$となり、各段の出力は原音と一致します。パラメータ変更では該当帯域だけ係数を更新し、積分器の履歴を維持します。

## パラメータ

GUIは整数tick $t$を保持します。Frequencyは$20\times1000^{t/300}$ Hz、Gainは$-18+0.1t$ dB、Mid Qは$0.1\times100^{t/200}$へ換算します。

| パラメータ | 範囲 | 初期値 | GUIの整数tick |
| --- | --- | --- | --- |
| EQ Enable | Off / On | Off | 選択番号0 / 1 |
| Low Frequency | 20〜20,000 Hz | 250 Hz | 0〜300、対数軸 |
| Low Gain | −18〜+18 dB | 0 dB | 0〜360、0.1 dB刻み |
| Mid Frequency | 20〜20,000 Hz | 1,000 Hz | 0〜300、対数軸 |
| Mid Gain | −18〜+18 dB | 0 dB | 0〜360、0.1 dB刻み |
| Mid Q | 0.1〜10 | 1 | 0〜200、対数軸 |
| High Frequency | 20〜20,000 Hz | 4,000 Hz | 0〜300、対数軸 |
| High Gain | −18〜+18 dB | 0 dB | 0〜360、0.1 dB刻み |

Gainは−12・−6・0・+6・+12 dBに吸着します。吸着区間は80物理pxで、低い値側から入ると内部位置0、高い値側から入ると80、吸着点から操作を開始すると40になります。進行方向の端から隣のtickへ抜けるため、進入した方向へ戻す操作もできます。端点の±18 dBは通常操作です。吸着位置は6 dB刻みの目盛りと一致します。Mid帯域のQは「Mid Q」と表示します。

EnableはVST3の変更点で切り替え、他の追加値は正規化空間で線形補間します。Off/On切替と音声処理停止では履歴をリセットします。初期音色と内蔵SineはOffです。

ParamIDは`0x45510000`〜`0x45510007`。追加後は42音色パラメータとProgramの計43項目を公開します。保存形式はv23・340バイトで、追加設定を実単位で保存します。

## 状態と資源

`Eq`がデータ保持専用の`EqState`を所有し、サンプル処理は`process_sample`で行います。3帯域×左右×2個の積分器状態と帯域別の係数は固定サイズで、音声処理中のメモリ確保を行いません。ホストへ申告する既存の1サンプル遅延を維持します。

## GUI

操作盤は1018×672 pxです。右列の上段にEQ、下段にMasterを配置し、幅を249.6 pxに揃えています。EQのタイトル行にOff/On、Low・Mid・Highの3行に対応するFrequency・Gain・Qを配置します。MasterはPhaseラベルと選択欄を横並びにし、その下へPoly・Vol・Panを均等配置します。外周とグループ間隔は9.6 pxで、各列の下端を揃えています。

![EQ試作の操作画面](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-detents-2026-11-07/gui-panel.png)

## 検証

- Rustテストで全Gain=0 dBとOffの原音一致、リセット後の無音を確認しました。
- 44.1/48/96 kHzでPeakの中心利得と設定値の差が0.001 dB未満であること、Low shelfの直流利得が設定値と一致することを確認しました。
- Frequency・Gain・Qを7サンプルごとに範囲の両端へ変更し、有限出力を維持することを確認しました。
- Synthの単一サンプル生成と系列生成、Masterの適用時刻、停止後の無音を照合しました。
- 保存形式の往復、追加値の範囲外・非有限値・選択番号の端数を拒否する試験が成功しました。
- ローカルのRustテスト、Clippy、fmt、およびLinuxのSDK ABI・GUI試験が成功しました。ABI試験はfloat32/64、100インスタンス、状態保存・復元、ライフサイクルを確認し、GUI試験は追加コントロール、編集通知、再表示を確認しています。

[通常画面](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-detents-2026-11-07/gui-panel.png) · [選択状態](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-detents-2026-11-07/gui-choices.png) · [操作中](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-detents-2026-11-07/gui-overlay.png) · [メーター](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-detents-2026-11-07/gui-voices.png) · [UI更新の検証・SHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-detents-2026-11-07/validation.json)

## 試聴と測定

[PR #73](https://github.com/predicatejp/integral-vsti/pull/73)

ビルドは`dev-71f2eb5079f2e47916f276203165e8ab17d5bc4b`。ZIP内のPE x86_64、VST3バンドル配置、ライセンス、build-info.jsonとの一致を検証しました。

以下の測定対象はDSP実装`5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d`です。48 kHz・256サンプル、10ブロックの平均 ± 標本SD（ns／ステレオ1フレーム）です。

| 条件 | コンポーネント | 音源全体 |
| --- | ---: | ---: |
| Off | 0.988 ± 0.096 | 187.411 ± 0.434 |
| On・固定（系列入口） | 8.764 ± 0.023 | 196.783 ± 0.592 |
| On・固定（単一サンプル入口） | — | 234.757 ± 2.190 |
| On・オートメーション | — | 289.621 ± 1.469 |

条件・対応差・検定・全生値は[全体の測定報告](Effect-Prototypes-2026-11-06#速度比較)にまとめています。

固定Onの速度測定設定はLow=120 Hz/+3 dB、Mid=1,000 Hz/−4 dB/Q=1、High=6,000 Hz/+2 dBです。
