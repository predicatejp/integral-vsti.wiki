# 最適化前後の波形・スペクトル・パラメータ急変の検証

## 結論

Detune倍率テーブルが波形差の発生源であることは確認した。ただし、**波形差の大きさを、そのまま音色差の大きさとは扱えない**。微小な周波数差と位相の累積を含むため、振幅スペクトルでの差はかなり小さくなる。今回の検証だけでは、実ホストで報告された「以前より明瞭な音色差・段差感」の原因を確定できない。

- フィルタ係数キャッシュ、発振器キャッシュ、無音省略は、調べた範囲で直前の段階と数値的に同一。非正規化数のゼロ化のみ、極小のインパルス応答に最大約`1.05e-307`の差がある。
- Saw・Unison=7・Detune=25 cent・Polyphony=32の203条件では、Detuneテーブルを除いた版は全波形が最適化前と数値的に一致した。正弦波テーブルはSawに影響しない。
- 同じ疎なVST3変更点を与えた24条件でも、適用パラメータ列は最適化前後で完全一致。Detuneテーブルを除くと出力波形も一致した。
- Cutoffは従来から1201値の離散パラメータであり、変更点の間を保持する。Qは連続パラメータで線形補間する。ただしQもブロック先頭の1点しか届かない入力ではブロックごとの段差になり、未提供の未来値を復元することはできない。

本体の変更・最適化の撤回・スムージング追加は行っていない。Detuneテーブルを外した試験版は原因分離のための比較対照であり、聴感改善を確定した修正ではない。

## 比較対象と環境

| 段階 | コミット |
| --- | --- |
| 最適化前 | `bc8407912f2cbb92dabec3d660bd07e1940adcec` |
| FTZ/DAZ | `c6caf3b1a1e025fff61223daabec4260c29c0f23` |
| 無音省略 | `971e47b4e820469605b7b0fac17d2261cacb6731` |
| 発振器キャッシュ | `a5411d6d5e5a715ce21f1a17954e4d9e12b6d8b8` |
| フィルタ係数キャッシュ | `7bdde8356053ea30b9f075d3e559b0bc65d23224` |
| 正弦波・Detuneテーブル | `94c42212983eb9cd8654850eee1fd8ac129c3378` |

Linux x86_64、Intel Core i9-14900K、Rust 1.99.1/LLVM 23.1.1。同一コンパイラ・`opt-level=3`・`panic=abort`・`codegen-units=16`。本体と同じf64計算を使い、波形にクリップ・正規化を加えない。最適化前はFTZ/DAZを追加せず、以後は有効化。これは速度計測ではない。

一般走査は4,468条件・各版18,345,984サンプル。フィルタ単体は32/44.1/48/96kHz、全タイプ、要求周波数1/20/440/5000/20000/100000Hz、Q=0.5、1/√2、2、10、インパルス・複合波・矩形入力。音源全体は44.1/48/96kHz、4波形、Cutoffの下端・既定・上端、Qの下端・既定・上端を走査する。カットオフ・Q・タイプ・レート・ユニゾン・Detune・ノート・全設定の急変、無入力残響、高音の10秒連続発音も含む。全条件で非有限出力なし。

追加の指定条件は203条件・各版12,768,000サンプル。48kHz、Saw、Unison=7、Detune=25 cent、Polyphony=32。1ノート（MIDI 48）と32ノート（48〜79）を分け、Cutoff=−2400/0/1200/9600 cent、Q=0.5/1/√2/10、Noneを含む全フィルタを比較した。音高・Cutoff・Qの具体値が未指定だったため、この値を検証用に選択している。基本はvelocity=1、Attack/Hold/Decay=0、Sustain=1、Release=2ms。同じノート列・同じ初期位相を前後へ与える。実演奏の再現ではない。

## 波形の差と、その限界

差分RMSの比は `RMS(after − before) / RMS(before)`。位相合わせをしていないため、周波数がわずかに異なるだけでも時間とともに大きくなり得る。特に帯域制限していないSaw・矩形波は、エッジを跨ぐサンプルが1つずれるだけで大きな瞬時差になる。

指定条件の32ノート、Cutoff=+1200 cent、Q=1/√2、1秒間の比較:

| タイプ | 差分RMS/元のRMS |
| --- | ---: |
| None | 0.6044% |
| LowPass1 | 0.1446% |
| LowPass2 | 0.1457% |
| HighPass1 | 1.0063% |
| HighPass2 | 1.2411% |
| BandPass1 | 0.2151% |
| BandPass2 | 0.2033% |

![固定設定の前後波形と差](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/fixed-waveform.png)

Cutoffを−2400/+9600 centへ64サンプルごとに切り替え、Q=10とした1秒の比較では、差分RMS比はLowPass2=3.986%、HighPass2=3.964%、BandPass2=4.011%。変更時刻・値は前後で同じだが、異なる入力波形がフィルタ履歴へ影響する。この数値だけで音質劣化や可聴性は判定しない。

![急変時の前後波形と差](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/cutoff-step.png)

## 振幅スペクトルと帯域パワー

Hann窓・50%重複のWelch PSDを使用。長時間の定常発音は先頭1秒を除いた1〜10秒、FFT32,768点（約1.465Hz/bin）。1秒の定常発音は先頭100msを除き、FFT8,192点（約5.859Hz/bin）。急変は先頭を含む全区間をFFT8,192点で比較する。DC除去・個別ゲイン補正は行わない。

「振幅スペクトル差」は `||sqrt(PSD_after) − sqrt(PSD_before)||₂ / ||sqrt(PSD_before)||₂`。これは平均パワーの平方根から計算する位相非依存の距離であり、波形差RMSとも知覚指標とも異なる。周波数ビンの移動や窓の影響まで除去する指標ではない。

| 指定条件の比較 | 波形差RMS比（同じ解析区間） | 振幅スペクトル差 | 総パワー差 |
| --- | ---: | ---: | ---: |
| 定常HP2、Q=10、1〜10秒 | 0.3625% | **0.0450%** | +0.00013 dB |
| 定常HP2、Q=1/√2、0.1〜1秒 | 1.3472% | **0.2906%** | −0.00024 dB |
| Cutoff急変、BP2、Q=10 | 4.0110% | **0.8766%** | +0.00650 dB |
| 疎なCutoff段差、LP2、Q=10 | 4.4987% | **1.2039%** | +0.01890 dB |

全6フィルタの定常Q=10では振幅スペクトル差は約0.042〜0.127%。定常Q=1/√2では約0.035〜0.291%。主なスペクトル形状は重なるが、弱い成分や局所的な成分差は残る。最大bin差だけを強調すると、弱い成分の比を過大評価するため、帯域積分も併記する。

![平均パワースペクトルとbin差](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/spectra.png)

| 帯域 | 定常HP2 Q=10 | Cutoff急変 BP2 Q=10 | 疎なCutoff段差 LP2 Q=10 |
| --- | ---: | ---: | ---: |
| 0〜200Hz | −0.00102 dB | +0.00646 dB | +0.01862 dB |
| 200〜1000Hz | +0.00013 dB | +0.00759 dB | +0.02540 dB |
| 1〜5kHz | +0.00014 dB | +0.00428 dB | +0.03738 dB |
| 5〜10kHz | +0.00097 dB | +0.00383 dB | +0.02862 dB |
| 10〜20kHz | −0.00081 dB | +0.00406 dB | +0.00697 dB |
| 20〜24kHz | −0.00514 dB | −0.00217 dB | +0.00511 dB |

512点Hann窓・32サンプルhopのスペクトログラムでも、全体形状はよく似ている一方、エッジ位置が変わる周辺に局所的な差が現れる。下段は前後の局所PSD比で、±3dBを越える値は表示上飽和させ、双方で共通最大値の−80dB以上の領域だけを表示する。これも聴感や新たな独立周波数成分の存在を単独で証明するものではない。

![急変時の時間周波数比較](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/spectrogram.png)

一般走査の高音サイン波（MIDI 108、Unison=7、Detune=37.5）も対照にした。LP2では1〜10秒の波形差RMS比が0.495%であるのに対し、振幅スペクトル差は0.00786%。微小周波数差の累積が波形差を膨らませる例になっている。

## 疎な変更キューと段差

試験用IParameterChanges/IParamValueQueueを本体のParameterPointsへ渡した。1/16/64/256サンプル間隔、Cutoff/Qの2種類、ランプ末尾点・先頭1点・明示的段差の3種類、合計24条件・各49,152サンプル。最適化前後で適用値のCSVは完全一致した。

現在の公開設定はCutoff `stepCount=1200`（−2400〜9600 cent、10 cent刻み）、Q `stepCount=0`。Cutoffは前値を保持し、Qはキューで定義された線形区間を補間する。VST3は離散パラメータと連続パラメータを区別し、連続キューの点間を線形区間として定義する。[公式のパラメータ説明](https://steinbergmedia.github.io/vst3_dev_portal/pages/Technical%2BDocumentation/Parameters%2BAutomation/Index.html)、[IParamValueQueue仕様](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/classSteinberg_1_1Vst_1_1IParamValueQueue.html)。

256サンプルごとにランプ終点だけを与えた最初の4096サンプルでは、Cutoffは750 centの段差を16回生じ、Qは4096個の値へ補間する。先頭1点しか与えないケースではQも16個の値になる。正しく隣接2点で指定した段差は平滑化せず、その位置で切り替わる。

![CutoffとQのサンプル別適用値](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/parameter-steps.png)

UIの整数保持と、ホストオートメーションの離散/連続指定は別の問題。Cutoffの連続化を検討する場合は、10 cent刻みの仕様、既存オートメーションとの対応、表示・保存値を含めて扱う必要がある。今回この仕様は変更していない。

FL Studioが実際に送ったsampleOffset・値・ブロック長を採取した検証ではない。従って「ホストが粗い点を送ったことが原因」「最適化で段差が増えた」とは確定できない。また、実際に比較したビルドIDが未確定のため、ここでの前後コミットと同じ比較だったかも未確認。

## 再現と資料

検証コードはリポジトリの `benchmarks/run-waveform-audit.py`、`waveform-audit.rs`、`automation-audit.rs`、`analyze-waveform-spectrum.py`。実行手順は `benchmarks/README.md`。音声生成はRust/Python標準機能のみ。スペクトル図は解析専用環境のNumPy 2.4.6・Matplotlib 3.11.2を使用し、本体・CIには依存を追加しない。

```sh
python3 benchmarks/run-waveform-audit.py
python3 benchmarks/run-waveform-audit.py --user-case
python3 benchmarks/run-waveform-audit.py --automation
python3 benchmarks/analyze-waveform-spectrum.py
```

- [全条件の波形差CSV・メタデータ・パラメータ列](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/measurements.zip)
- [スペクトル比較CSV](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/spectrum-summary.csv)
- [帯域パワーCSV](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/spectrum-bands.csv)
- 急変BP2の音声：[最適化前](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/cutoff-step-before.wav) / [最適化後](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/cutoff-step-after.wav)
- 固定HP2の音声：[最適化前](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/fixed-highpass-before.wav) / [最適化後](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/waveform-audit-2026-10-21/fixed-highpass-after.wav)

音声ファイルのみ、前後の共通ピークに対して同じゲインを掛け、32-bit float mono WAVにした。個別の音量合わせはしていない。CSV・グラフは元の未正規化出力。

次の切り分けには、同じ保存状態・同じノート列・同じオートメーションによる実ホストのA/Bが必要。Detune直接計算版との比較は波形差を切り分けられるが、それを聴感上の原因確定や仕様変更の代用にはしない。
