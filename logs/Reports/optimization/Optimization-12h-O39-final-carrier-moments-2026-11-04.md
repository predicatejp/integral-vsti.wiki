# O39: 最終統合版へのSineキャリア近似の移植

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 対象と準備した差分

`4b310e3ee7d1452d22c0a61b43b7230290a0f8f2`を基点に、O15の7次局所モーメント近似を最終キャリアOsc1のSineだけへ適用する実験用差分を準備した。移植後の精度を473条件で比較したところ、float64の最大絶対差は8.72×10⁻⁶だったが、大振幅でfloat32への丸め先が変わり、絶対差0.001の目標を超える条件が残った。

通常の1サンプル経路と、Osc3→Osc2→Osc1を区間単位に生成するPM系列経路の両方で、Osc1だけに近似を許可する。既存のprepared入口へ`const MOMENTS`を渡し、Osc2/3と無出力処理は従来の差商を使う。帯域波形のhelperは現在のsignatureを保ち、近似を無効にして共用する。通常Sine・Noise・非Sineの波形式は従来どおりである。

近似を使う条件は、ソート済みの3位相をx≤y≤zとして、`z−x≤0.15`周期かつ`|x|≤16`。条件外は既存のSine差商へ戻る。新しいState・定常入力フィールド・テーブル・依存関係はない。

```mermaid
flowchart LR
    A[Osc3: 従来式] --> B[Osc2: 従来式]
    B --> C{Osc1: Sineかつ局所条件内}
    C -->|はい| D[既存F2セルの微分＋7次モーメント]
    C -->|いいえ| E[従来式]
    D --> F[音量・Amp・Filter・Distortion]
    E --> F
```

## 実装量

| ファイル | 製品コード 追加／削除 | 回帰テスト 追加／削除 |
|---|---:|---:|
| oscillator.rs | +15 / −10 | 0 / 0 |
| oscillator/adaa.rs | +41 / 0 | +26 / −1 |
| voice.rs | +17 / −5 | 0 / 0 |
| 合計 | **+73 / −15（純増58行）** | **+26 / −1（純増25行）** |

既存のADAA履歴更新は共通のまま、読出しだけを選ぶ。MOMENTSの定数選択は実行時の状態を増やさない。一方、特殊化された関数とVoice側の分岐は生成コードの大きさや配置へ影響し得るため、演算の削減だけから速度改善とは判断しない。

近似本体21行は旧O15と文字列まで同一で、SHA256は`34a431793381f8deaa4dad866d35095ff3e46fa463399695e45fa49894714004`。F2データと係数定義もO15と同じGit blobである。`rustfmt`の構文解析と`git apply --check`が成功し、基点の作業ツリーはcleanのまま保持した。

## 必要演算の静的比較

下表はSineの`Table::second`と近似本体の数式を、両オペランドが定数の式だけ畳み込んで数えたもの。機械命令数ではない。ソート、選択条件、Bankの混合・gain、整数アドレス計算、履歴更新、音量処理は表の対象外とする。1倍・0加算や共通部分式は削除せず、FMAへの変換も仮定しない。

| 経路 | 加減算 | 乗算 | 可変数除算 | 定数除算 | floor | float→int | int→float | 係数セル読出し |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 従来: 3点差商（近接分岐へ入らない場合） | 30 | 22 | 3 | 0 | 3 | 3 | 3 | 3 |
| 従来: 3点が同一セル内 | 17 | 18 | 0 | 0 | 1 | 1 | 1 | 1 |
| 7次局所モーメント | 23 | 29 | 0 | 3 | 1 | 1 | 1 | 1 |

近似にはさらに符号反転2個と、適用条件の減算1個・比較2個・絶対値1個がある。旧式の`h2*T6/20160`などをそのまま保持するため、定数除算3個は残る。「除算なし」の案ではない。

通常の3点差商では、floor・整数変換・係数セルの読出しがそれぞれ3回から1回になる。近接した3点がセル境界を跨ぐ従来の7点積分では、試行用を含むfloorが8回、係数セル読出しが7回であり、ここも1回ずつへ減る。一方、3点が同一セルに収まる経路では元々読出しが1回で、近似の算術量は増える。実際に各経路へ入る割合と、最終Voiceコードの構成を含む測定が必要になる。

## 旧O15から持ち越す精度・速度の制約

近似式は、3位相を頂点とした三角形上の波形平均を、重心の波形値と微分、7次までのモーメントから求める。理想Sineの打切り誤差上界は幅0.15周期で約6.12×10⁻⁹。実際の比較にはF2テーブルの微分誤差と従来差商の丸め誤差も含まれる。

旧基点`696e505`のキャリア限定版では、標準57条件の最大差はf64で6.66×10⁻⁸、f32で7.45×10⁻⁸。12ストレス条件はf64で6.89×10⁻⁶、f32で3.05×10⁻⁵だった。非Sineキャリアへ近似誤差を変調として渡す経路を除くことで、全段近似が失敗した8条件は全サンプルの数値が一致した。

32同位相・3発振器とMaster各+12 dB・強い2段共振を含む96条件では、キャリア限定でもf64最大3.98×10⁻⁶に対してf32最大0.0078125となり、26条件・2604サンプルが絶対差0.001を超えた。基準ピーク約105462ではfloat32の1 ULPが0.0078125であり、小さなf64差でも隣り合うfloat32へ丸められる場合がある。したがって、全許容設定・両精度の絶対差0.001という目標を保証する候補ではなく、速度と適用条件を併記する補助候補とする。

旧キャリア限定版の20ブロック測定はPMベル3.22%、Mod自動化2.13%短縮したが、通常Sine12.0%および他18ケース1.34〜4.89%の有意悪化があった。今回の基点にはprepared処理とPM系列処理が加わっているため、この結果を新しい移植版の速度として流用しない。補助候補の比較元は最終統合版4b310e3とし、旧結果と区別する。

[実験差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/sine-carrier-final.patch)・[ソースと同一性の証明](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/sine-carrier-final-static.json)・[演算数JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/sine-carrier-operations.json)・[演算数の再集計スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/sine-carrier-operation-count.py)・[旧O15の精度・全速度結果](Optimization-12h-O15-sine-moments-2026-11-04)

## 最終製品ソース上の補足比較の準備

5548de0を基点にした独立した実験用cloneへ同じ候補を適用し、標準23ケースと精度fixtureの変更前後をCPU4でビルドした。最終製品ソース側には近似を適用していない。準備済みバイナリで音声の精度走査を実施する。

精度fixtureには標準23ケース、通常のstress、旧O15の強い同位相共振、極小Detuneの一致ユニゾン、10秒持続音、低音共振、急峻な非Sineキャリア、フィルタ・ユニゾン追加条件を揃えた。乱数の初期seedは両側へ同じ決定的な置換を適用し、位相・ノイズの生成式は維持する。

[5548上の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/candidate.patch) / [準備済みバイナリのhashとfixture一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/prepared.json) / [標準23ケース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/standard.rs) / [精度ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/accuracy.rs)

最終headが4f5df63へ進んだ後も、製品DSPは5548と同一である。補足実験には、5548から準備した実バイナリとそのhashを用い、基点の対応をmetadataへ残す。

## 最終統合版での精度比較

DSPを473条件、左右合計239,914,800サンプルで比較した。位相・時間合わせ、倍率合わせ、出力クリップを行わず、float64出力の絶対差と、その出力をfloat32へ変換した後の絶対差を別に計算した。乱数初期seedは両側で一致させている。

float64の最大絶対差は8.72213×10⁻⁶で、全条件が0.001未満だった。float32では30条件・2662サンプルが0.001を超え、最大差は0.015625となった。標準設定と急変条件では両精度とも目標内に収まるが、全許容設定の絶対誤差条件を満たす改善としては採用できない。

| 条件群 | 条件数 | 最大絶対差 f64 | 最大絶対差 f32 | f32超過条件／サンプル |
|---|---:|---:|---:|---:|
| 標準設定 | 69 | 6.66132e-08 | 7.45058e-08 | 0 / 0 |
| 急変・過負荷・Noise | 12 | 6.89215e-06 | 3.05176e-05 | 0 / 0 |
| 32同位相・高ゲイン・共振 | 96 | 3.98213e-06 | 0.0078125 | 26 / 2604 |
| 極小Detuneの一致ユニゾン | 8 | 0 | 0 | 0 / 0 |
| 10秒持続音 | 18 | 8.72213e-06 | 0.000976562 | 0 / 0 |
| 低音・同位相・共振 | 108 | 8.87371e-09 | 0.000488281 | 0 / 0 |
| 急峻な非Sineキャリア | 72 | 0 | 0 | 0 / 0 |
| 非Sine＋Filter | 24 | 0 | 0 | 0 / 0 |
| 非Sine＋Filter＋Unison | 48 | 0 | 0 | 0 / 0 |
| Pan両端 | 18 | 4.45454e-06 | 0.015625 | 4 / 58 |

[[logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/accuracy-error-by-family.png|alt=条件群ごとの最大絶対誤差]]

標準は23ケース×44.1/48/96 kHz×6秒、急変は4ケース×同3レート×6秒。持続音は6ケース×同3レート×10秒。他の境界条件は44.1/96 kHzで3秒ずつ、Pan両端は各3レートで3秒ずつとした。条件名・実単位設定は保存したハーネスで再現できる。近似を使わない非Sineキャリア152条件は、左右全サンプルの数値が一致した。

### 大振幅でのfloat32の丸め

最大のfloat32差はPan=−100%、32同位相、Unison=7、Detune=25 cent、LP2・Q=10・Cutoff=0 cent、全Volume=+12 dB、MIDI96、Mod両段=0.000001%、44.1 kHzの条件で生じた。基準波形のピークは227947.108で、frame 48520（0始まり）の左サンプルは次の値になった。

| 精度 | 従来 | 近似 | 差 |
|---|---:|---:|---:|
| float64 | 185523.83594022057 | 185523.8359372497 | −0.00000297086080536 |
| float32 | 185523.84375 | 185523.828125 | −0.015625 |

両値がfloat32の丸め境界185523.8359375の反対側にあるため、約2.97×10⁻⁶の差が1 ULPの差となる。相対最大差は約6.85×10⁻⁸だが、今回の絶対誤差基準では超過となる。元信号を正規化して判定を変更せず、この制約を結果へ残した。

[[logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/accuracy-worst-f32.png|alt=最大float32差の近傍]]

[全条件の集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/accuracy-summary.json) / [455条件の全サンプル比較結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/audio/audio.json) / [Pan両端18条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/side-audio/audio.json) / [Pan用ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/side-accuracy.rs) / [Pan用ビルド証明](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/side-prepared.json) / [比較スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/compare-accuracy.py) / [描画スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/plot-accuracy.py)

一時的な全波形ファイルは各レートの比較後に削除し、統計量・最大差の位置・最悪箇所の短い波形窓を保存した。

## R61前の統合版からの追加性能比較

準備した同一バイナリを用い、標準23ケースを20ブロックで比較した。比較元は5548de0で固定した製品DSP、比較先はそのソースへSineキャリア限定近似を加えた版である。比較元の製品コードは4f5版と同一であり、この節の値はR61採用前の統合版へ近似を追加した場合の増減を表す。mainから最終版までの改善率とは区別する。

各ブロックで23ケース×変更前後の46実行をシャッフルし、seed=703639、ブロック間3秒、各実行のburn-inは10 ms以上、48 kHz・256 frame・4秒分生成に固定した。測定はCPU0、準備と集計はCPU4。対応のある両側t検定を行い、23ケースを1比較族としてHolm補正した。測定後の除外・追加試行は行っていない。

PMベルは9.913%、Mod自動化は7.068%短縮した。一方、通常Sineは8.148%悪化した。他20ケースは有意差を検出しなかった。

| ケース | 従来 ns/frame | 近似 ns/frame | 平均時間の変化 | Holm p |
|---|---:|---:|---:|---:|
| phase-mod-bell | 82.5354 | 74.3536 | -9.913% | 1.471e-29 |
| auto-phase-mod | 150.5464 | 139.9053 | -7.068% | 1.77e-17 |
| sine-mono | 13.4590 | 14.5555 | +8.148% | 6.235e-16 |

[[logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/performance.png|alt=追加性能の比較]]

右図の95%信頼区間はケース単体、色の判定はHolm補正後である。3つの有意差が出たケースは、全20ブロックで平均差と同じ方向だった。全ケースの標準偏差、中央値、最小・最大、ペア差、t・自由度・p、Shapiro検定、lag-1相関をJSONへ保存した。

[全ケースの統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/statistics.md.txt) / [全ブロック・試行順・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/paired.json) / [要約JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/performance-summary.json) / [事前固定条件・バイナリhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/timing-plan.json) / [描画スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/plot-performance.py) / [実測前ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/before-measured-source.patch) / [実測後ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-final-supplement/after-measured-source.patch)

通常Sineの有意悪化と、大振幅でのfloat32絶対誤差超過があるため、この候補は採用しない。PM限定の計算時間短縮は確認できたが、新しい定数特殊化の追加によって通常経路にも影響が出た。通常Sineの悪化原因を演算数だけから断定せず、得られた利益と制約を研究結果として残す。

## campaign削除後の再現

[再現資料のREADME](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-reproduction/README.md.txt)に、元worktree・bench-cacheへ依存しない手順をまとめた。固定mainの小さいソース、前後の完全差分、9fixtureと片側fixtureの実ソース、seed置換、ビルド・実行・統計・描画コードを相対構成で保持する。共有の静的2表は同じリポジトリの固定commitから取得し、バイト数・SHA256・Git blob IDを照合する。

6ビルド構成それぞれについて、差分適用とseed置換後の全29テキストファイルが当時の構成とバイト単位で一致した。10個のfixture元ファイルも測定前のhashと一致する。[構成manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-reproduction/manifest.json)と[軽量監査結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-reproduction/text-source-audit.json)に根拠を保存した。

[可搬再現archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O39-final-carrier-moments/o39-reproduction.tar.gz)は418,215 bytes、SHA256 `fb2268e0abd792c9e98e690435585f5e99b6df0c0cc493d579fd2df37102aa06`。固定mainから共有表を取得する`--no-compile`監査を実行し、6構成すべての全source SHA256が実測時metadataと一致した。最終採用版4aaには後続のR61が入るため、O39の比較値はR61前の版に対する補足結果として保持する。
