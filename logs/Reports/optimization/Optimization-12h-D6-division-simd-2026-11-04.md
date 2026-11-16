# Distortion: 除算回数とSIMDの比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

Soft ADAA2の一般差商は3回の除算を持つ。一方、Hardでは区間を省く分岐がSIMD化を妨げる。計算式を同値に保ったまま除算を減らす案と、左右を一括計算する案を比較した。

[[logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/timing.png|alt=Soft通分とHard SIMDの性能]]

基準は`27ecc45`。CPU0、48kHz、10ブロック、各測定前10ms以上のburn-in、ブロック間5秒cooldown、ブロック内のケース・前後順を無作為化した。対応のある両側t検定、Holm補正α=0.05。図は個別の対応差の95%区間であり、多重比較補正後の区間ではない。Softは実シンセサイザー4秒分、HardはDistortion単体8秒分を生成した。

## Soft: 3つの分母を通分する

ソート後の入力を`a≤b≤c`、2階原始関数を`ga,gb,gc`、`L=b−a, R=c−b, S=c−a`とすると、

`2·[(gc−gb)/R − (gb−ga)/L]/S`

は、

`2·[(gc−gb)·L − (gb−ga)·R]/(L·R·S)`

と同値である。L,Rがともに0.001以上、`|b|<16`、`S<1e90`の場合だけ後者を使用し、近接点・巨大値では既存の補助式を維持する。変更は5行追加で、Stateを追加しない。

| ケース | 変更前 ns/sample | 変更後 ns/sample | 時間差 | Holm p |
|---|---:|---:|---:|---:|
| soft-bass | 86.3872 | 84.3558 | -2.352% | 3.341e-09 |
| hard-lead | 71.9882 | 71.8970 | -0.127% | 0.1687 |
| auto-drive | 604.0053 | 596.3039 | -1.275% | 0.0004925 |
| auto-mix | 602.7954 | 597.3447 | -0.904% | 0.0004925 |

Softの3ケースで0.90〜2.35%短縮し、Hard対照では差を検出しなかった。500万入力の走査で最大差2.37e-12、12条件のstress音声で9.22e-12、既存3テストは成功した。表構成と組み合わせる候補として残す。

最初の通分案には`|b|<16`の条件がなく、同符号の大きい入力が隣接するとF2の差の丸めが増幅された。例えば`a=0, b=1e15, c=b+0.125`では約0.25の誤差になった。元のsecantは漸近領域を一次式で直接計算するため安定しており、この経路を残す条件を加えた。通常の音声だけでなく、同符号の巨大な近接入力も数値試験へ含めた。

## Hard: 分岐を除き左右を自動SIMD化する

正規化した生存関数の式を左右2要素の安全なRustループで計算した。ゼロ区間の分母を最小のnormal値で扱い、正規化座標を0〜1へ制限し、使わない区間の`0×∞`を防いだ。実際の測定バイナリの`generate_samples`を逆アセンブルし、[3個の`DIVPD`](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/hard-vector-divpd.log)と2レーンの算術命令を確認した。

| ケース | 変更前 ns/sample | 変更後 ns/sample | 時間差 | Holm p |
|---|---:|---:|---:|---:|
| hard-linear | 6.7017 | 8.0558 | +20.206% | 4.343e-12 |
| hard-mono | 7.3435 | 8.0746 | +9.954% | 9.296e-08 |
| hard-stereo | 7.2095 | 8.0669 | +11.893% | 3.778e-09 |
| hard-fast-drive | 9.2564 | 8.0687 | -12.830% | 5.936e-10 |

360万組（FTZ有効、1e−310〜1e154）の最大差は1.22e-15だった。しかし、通常の線形区間や飽和区間まで全式を評価するため、3条件で9.95〜20.21%増加した。高Gainだけは12.83%短縮したが、分岐を残す[正規化積分](Optimization-12h-D5-hard-integral-2026-11-04)の27.87%短縮より小さい。SIMD案は採用しない。計算を省く分岐は、命令を並列化するためだけに取り除くと逆効果になる。

## 再現資料

- Soft: [安全条件付き差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-rational-bounded.patch)、[全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-rational-bounded-paired.json)、[stress音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-rational-bounded-stress.json)、[500万組の結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-rational-bounded-accuracy.log)
- 中間の通分案: [差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-rational-unbounded.patch)、[測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-rational-paired.json)、[巨大値の誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-rational-extreme.log)、[条件追加後](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-rational-bounded-extreme.log)
- Hard SIMD: [差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/hard-vector.patch)、[全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/hard-vector-component-paired.json)、[数値走査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/hard-vector-accuracy.rs)、[FloatMode](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/float_mode.rs)、[結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/hard-vector-accuracy.log)。2ファイルを同じ場所へ置き`rustc --edition=2024 -O hard-vector-accuracy.rs -o accuracy`でビルドする。

Softの数値比較は[再現スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/reproduce-accuracy.py)と[Rust走査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-accuracy.rs)を同じ場所へ保存し、`python3 reproduce-accuracy.py BEFORE AFTER`で実行する。巨大値の試験は[別ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D6-division-simd/assets/distortion-division/soft-extreme.rs)を保存して末尾引数に`soft-extreme.rs`を指定する。
