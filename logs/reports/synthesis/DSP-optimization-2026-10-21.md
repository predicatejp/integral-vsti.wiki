# DSP改善の実装と速度測定（2026-10-21）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

改善は非正規化数対策、無音省略、発振器キャッシュ、フィルタ係数キャッシュ、Detune/正弦波テーブルの順に独立PRへ分割する。

## 条件

Linux x86_64 / Intel Core i9-14900K / CPU0固定 / governor powersave（周波数固定なし）。Rust 1.99.1、opt-level=3、panic=abort、codegen-units=16。48kHz、32音×7ユニゾン、Detune=30 cent、LP2、既定AHDSR。steadyはSaw、sineだけSine。automationは毎サンプルQを変更する。GUI・ホストキューの費用を含まない。

`benchmarks/dsp.rs`、4096ウォームアップ、20ms以上×7バッチ、3ラウンドのバッチ中央値の中央値。比較する2構成をラウンドごとに順序反転して逐次測定。`--scoped-ftz`は本体と同じMXCSR保存・復元を256操作ごとに実施。初期化・予備発音は計測外。

## 1. 非正規化数対策（PR #16）

processスコープ内（イベント・パラメーターキュー呼出しを含む）でFTZ/DAZを有効にし、終了時に元のMXCSR全体を復元する。DSP状態の極小値をゼロへ落とすため、非正規化数域の残響は一致を要求しない。Miriはレジスタ操作を行わない。通常のdebug/releaseテスト41件、Clippy、format成功。

FTZ/DAZの意味は[Intel公式資料](https://www.intel.com/content/www/us/en/docs/dpcpp-cpp-compiler/developer-guide-reference/2026-0/set-the-ftz-and-daz-flags.html)を参照。本体実装と単体テスト94行、統合テスト2行、計測・手順21行追加/2行削除。依存関係変更なし。

| ケース | 対策前 ns/sample | 対策後 ns/sample | 短縮率 |
|---|---:|---:|---:|
| synth/p32/u7/render | 2763.420 | 2762.428 | 0.04% |
| synth/p32/u7/unchanged | 2765.669 | 2765.409 | 0.01% |
| synth/p32/u7/automation | 2838.901 | 2838.955 | -0.00% |
| synth/p32/u7/idle | 760.719 | 760.785 | -0.01% |
| synth/p32/u7/released | 6963.652 | 875.645 | 87.43% |
| synth/p32/u7/sine | 4005.435 | 4006.162 | -0.02% |
| filter/LowPass2/decayed-tail | 204.467 | 15.276 | 92.53% |

小さな差は周波数変動・測定揺れを含む。Windows/MSVCと実DAWの速度は未測定。通常発音の高速化ではなく、消音後の負荷増大対策として採用する。

[生データ](DSP-optimization-2026-10-21-raw)

## 2. 無音処理の省略（PR #17）

本体9行、回帰テスト57行追加、依存変更なし。停止済み発振器と無入力・無履歴のSVFのみ省略。release完了・新規ノート・リセットを先に反映し、無音attackや第2段に残る残響を維持。releaseテスト43件、Clippy、format成功。両構成とも256操作ごとのFTZ/DAZ保存・復元あり。

| ケース | 前段 ns/sample | 今回 ns/sample | 短縮率 |
|---|---:|---:|---:|
| filter/LowPass2/modulated | 19.371 | 19.926 | -2.87% |
| filter/LowPass2/zero-state | 15.274 | 4.094 | 73.20% |
| filter/LowPass2/decayed-tail | 15.265 | 4.094 | 73.18% |
| oscillator/idle/u7 | 15.930 | 7.403 | 53.53% |
| synth/p32/u7/render | 2761.814 | 2748.139 | 0.50% |
| synth/p32/u7/unchanged | 2764.876 | 2750.903 | 0.51% |
| synth/p32/u7/automation | 2839.874 | 2823.914 | 0.56% |
| synth/p32/u7/idle | 760.712 | 279.840 | 63.21% |
| synth/p32/u7/released | 875.386 | 290.908 | 66.77% |
| synth/p32/u7/sine | 4005.694 | 3986.249 | 0.49% |

## 3. 発振器の定常計算キャッシュ（PR #18）

周波数倍率・位相増分・√ボイス数をOscillatorStateに保持し、各入力が変化したサンプルで再計算する。キャッシュを含むState全体コピーは除去した。近似計算なし。小数cent・レート・基音・ユニゾン数をサンプルごとに変更して直接計算の位相と比較。release44テスト、Clippy、format成功。依存変更なし。

| ケース | 前段 ns/sample | 今回 ns/sample | 短縮率 |
|---|---:|---:|---:|
| oscillator/Sawtooth/u7/d30 | 67.573 | 21.926 | 67.55% |
| oscillator/Sawtooth/u7/d0 | 21.211 | 16.374 | 22.80% |
| oscillator/Sine/u7/d30 | 101.067 | 57.399 | 43.21% |
| oscillator/Sine/u7/d0 | 24.331 | 19.428 | 20.15% |
| synth/p32/u7/render | 2746.223 | 1275.028 | 53.57% |
| synth/p32/u7/unchanged | 2748.344 | 1278.231 | 53.49% |
| synth/p32/u7/automation | 2823.417 | 1354.884 | 52.01% |
| synth/p32/u7/idle | 274.512 | 252.496 | 8.02% |
| synth/p32/u7/released | 290.994 | 282.792 | 2.82% |
| synth/p32/u7/sine | 3979.784 | 2598.590 | 34.71% |

## 4. SVF係数キャッシュ（PR #19）

SvfStateに入力キー・計算済み係数を保持し、2段では係数だけを共用。積分器は独立。Hz・Q・レート変更時だけ更新する。係数受渡しを3値に絞り、サンプル処理をinline化。全6応答の変調テストで直接計算と完全一致。release45テスト、Clippy、format成功。依存変更なし。定常発音・Q変調は改善するが、キャッシュ保持を伴う無音時には小幅な退行が残るため数値を併記する。

| ケース | 前段 ns/sample | 今回 ns/sample | 短縮率 |
|---|---:|---:|---:|
| filter/LowPass2 | 15.835 | 9.143 | 42.26% |
| filter/LowPass2/modulated | 19.924 | 18.781 | 5.74% |
| filter/LowPass2/zero-state | 4.093 | 3.482 | 14.93% |
| filter/LowPass2/decayed-tail | 4.095 | 3.482 | 14.97% |
| svf/one-stage | 9.301 | 7.096 | 23.71% |
| synth/p32/u7/render | 1274.811 | 987.669 | 22.52% |
| synth/p32/u7/unchanged | 1278.193 | 990.551 | 22.50% |
| synth/p32/u7/automation | 1354.423 | 1325.576 | 2.13% |
| synth/p32/u7/idle | 252.465 | 267.840 | -6.09% |
| synth/p32/u7/released | 282.733 | 297.767 | -5.32% |
| synth/p32/u7/sine | 2598.923 | 2338.880 | 10.01% |

## 5. Detuneと正弦波のテーブル（PR #20）

Detune −100〜100 centを1 cent間隔201値、正弦波1/4周期1024区間/1025値で線形補間する。f64の共有静的データ9808 bytes。正弦波の実効値補正なし。20万3点の走査で誤差上限（正弦波絶対2.95e-7、倍率相対4.18e-8）を検証。debug/release47テスト、Clippy、format成功。生成器の出力一致も確認。依存変更なし。両構成とも同じ新計測コードを使用し、detuneケースは正弦波で毎サンプル5〜79.925 centを0.075ずつ変更する。

| ケース | 前段 ns/sample | 今回 ns/sample | 短縮率 |
|---|---:|---:|---:|
| oscillator/Sine/u7/d30 | 57.393 | 46.150 | 19.59% |
| oscillator/Sine/u7/d0 | 19.386 | 18.423 | 4.97% |
| oscillator/Sine/u7/detune-changing | 91.130 | 67.751 | 25.65% |
| synth/p32/u7/render | 987.538 | 988.320 | -0.08% |
| synth/p32/u7/unchanged | 990.550 | 991.790 | -0.13% |
| synth/p32/u7/automation | 1324.268 | 1326.753 | -0.19% |
| synth/p32/u7/idle | 268.038 | 268.024 | 0.01% |
| synth/p32/u7/released | 298.550 | 298.657 | -0.04% |
| synth/p32/u7/sine | 2323.846 | 1952.559 | 15.98% |
| synth/p32/u7/detune | 3434.545 | 2757.355 | 19.72% |

### テーブルによる音声差分

`benchmarks/lookups.rs`のmake_synthと`lookup-ablation.rs`のautomation_values/audioを使用し、前段とテーブル版を同じRust最適化条件でビルドして比較。各条件8192サンプル。全出力有限。定常のDetuneは30 cent、変調は既存のDetune/Cutoff/Q同時変更。実効値補正なしで正弦波RMSは約0.499999902（目標0.5）。変調時はDetune倍率の近似による位相差が累積する。

| レート | 条件 | 最大絶対誤差 | RMS誤差 |
|---|---|---:|---:|
| 48000 | p1/u1 | 9.137183732e-08 | 6.479569558e-08 |
| 48000 | p1/u7 | 5.662106284e-08 | 3.037113258e-08 |
| 48000 | p32/u7 | 1.148068947e-06 | 3.920215039e-07 |
| 48000 | p32/u7 変調 | 3.219707719e-04 | 3.346195141e-05 |
| 96000 | p1/u1 | 9.136936346e-08 | 6.472909364e-08 |
| 96000 | p1/u7 | 5.663802738e-08 | 3.673857864e-08 |
| 96000 | p32/u7 | 9.980612479e-07 | 3.838745052e-07 |
| 96000 | p32/u7 変調 | 1.081787975e-04 | 1.652727520e-05 |

## 全改善前との最終比較

初期実装`bc84079`と最終テーブル版`b50a6c1`を、同じ最終版benchmarks/dsp.rsでビルドして比較。初期実装へ計測用float_modeモジュールだけを読み込ませ、初期側はFTZ/DAZ無効、最終側は256操作ごとの保存・復元あり。48/96kHz、各3ラウンド。数値はns/sample。両者ともPolyphony=32、Unison=7。mode=automationはSawでQだけ、mode=detuneはSineでDetuneだけを毎サンプル変更する。

| rate | case | 全改善前 | 全改善後 | 短縮率 |
|---|---|---:|---:|---:|
| 48000 | synth/p32/u7/render | 2772.550 | 988.264 | 64.36% |
| 48000 | synth/p32/u7/unchanged | 2775.245 | 991.749 | 64.26% |
| 48000 | synth/p32/u7/automation | 2849.845 | 1326.945 | 53.44% |
| 48000 | synth/p32/u7/idle | 768.077 | 268.051 | 65.10% |
| 48000 | synth/p32/u7/released | 6969.663 | 298.628 | 95.72% |
| 48000 | synth/p32/u7/sine | 4004.501 | 1928.531 | 51.84% |
| 48000 | synth/p32/u7/detune | 4093.460 | 2755.810 | 32.68% |
| 96000 | synth/p32/u7/render | 2759.604 | 988.586 | 64.18% |
| 96000 | synth/p32/u7/unchanged | 2760.599 | 991.773 | 64.07% |
| 96000 | synth/p32/u7/automation | 2835.150 | 1247.748 | 55.99% |
| 96000 | synth/p32/u7/idle | 768.823 | 268.023 | 65.14% |
| 96000 | synth/p32/u7/released | 6837.475 | 298.628 | 95.63% |
| 96000 | synth/p32/u7/sine | 3816.730 | 1802.819 | 52.77% |
| 96000 | synth/p32/u7/detune | 3895.122 | 2647.287 | 32.04% |

## 検証と変更規模

発振器キャッシュ、フィルタキャッシュをそれぞれ直前段と比較し、48/96kHz×定常3条件・Detune/Cutoff/Q同時変調1条件×8192サンプルすべてで差分0を確認した。テーブル版の差分は上記に記載。これとは別に単体・統合テストでノート切替、release、停止・再開、同時発音数変更、ホストオートメーション、位相継承、フィルタ全応答を検証している。

| PR | 本体追加/削除（コメント含む、テストと生成データ除く） | テスト追加/削除 |
|---|---:|---:|
| [#16](https://github.com/predicatejp/integral-vsti/pull/16) | +61 / −0 | +34 / −0 |
| [#17](https://github.com/predicatejp/integral-vsti/pull/17) | +9 / −0 | +57 / −0 |
| [#18](https://github.com/predicatejp/integral-vsti/pull/18) | +65 / −28 | +30 / −0 |
| [#19](https://github.com/predicatejp/integral-vsti/pull/19) | +68 / −9 | +52 / −0 |
| [#20](https://github.com/predicatejp/integral-vsti/pull/20) | +30 / −2 | +43 / −4 |

全改善前からの本体ロジック・コメントの差分は+231/−37行。別途テーブル319行、生成器41行、計測・手順を追加。依存関係・VST3 ABI・パラメーター・保存形式・GUIの変更なし。共有テーブルは9808 bytes。キャッシュは固定長のStateに保持し、音声処理中の確保はない。Windows/DAWでの速度・聴感は未測定。

### Miriの比較精度

CIのMiriで、独立に再計算したtanの末尾数bitの違いにより完全一致のassertが失敗した。Miriは精度保証のない演算へ誤差を加える（[公式READMEの説明](https://github.com/rust-lang/miri#available--zmiri-flags)）。この1テストに限りMiriで `1e-12 * (1 + |expected|)` の許容差を設定し、通常CPUでは完全一致を維持。修正後、固定nightlyで当該テストが成功。実装・音声・速度測定への変更はない。

### 最終比較の再実行

以下をリポジトリ直下でPythonとして実行する。生成物はtarget以下。CPU0を利用できない環境ではtaskset指定を変更し、条件を記録する。2構成へ同じ最終計測コードを使用する。

```python
from pathlib import Path
import subprocess

out = Path("target/dsp-replay")
out.mkdir(parents=True, exist_ok=True)
def get(rev, path):
    return subprocess.check_output(["git", "show", f"{rev}:{path}"])

final = "b50a6c1"
for name, rev in [("before", "bc84079"), ("after", final)]:
    dest = out / name
    paths = subprocess.check_output(["git", "ls-tree", "-r", "--name-only", rev, "src"]).decode().splitlines()
    for path in paths:
        p = dest / path
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_bytes(get(rev, path))
    (dest / "src/float_mode.rs").write_bytes(get(final, "src/float_mode.rs"))
    (dest / "bench.rs").write_bytes(get(final, "benchmarks/dsp.rs").replace(b"../src/", b"src/"))
    subprocess.run(["rustc", "--edition=2024", "-D", "warnings", "-C", "opt-level=3", "-C", "panic=abort", "-C", "codegen-units=16", str(dest / "bench.rs"), "-o", str(dest / "bench")], check=True)
for repeat in range(3):
    for rate in [48000, 96000]:
        for name in ["before", "after"][::1 if repeat % 2 == 0 else -1]:
            with (out / f"{name}-{rate}-{repeat}.csv").open("w") as output:
                subprocess.run(["taskset", "-c", "0", str(out / name / "bench"), str(rate), "synth/p32/u7/", "--scoped-ftz" if name == "after" else ""], stdout=output, check=True)
```
