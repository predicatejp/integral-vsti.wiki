# フィルタのクランプ後の係数再利用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

比較元: `c71b51ffa7f0d40a9a299081c94076ff159e3dac`。改善実装: `ce17f342ce8214e78bc1f6fb4c07086fcff5d30d`。改善側の標準測定JSONはコミット前の同じソースで採取したため、`dirty=true`となっている。

## 変更

カットオフの要求値が変わっても、20〜20,000 Hzへのクランプ後の値・Q・サンプルレートが同じなら係数全体を再利用する。Qだけ異なる場合はプリワープ係数を再利用し、減衰係数と分母だけ更新する。

要求値自体が同じ場合の既存の高速経路を保つ。再利用後も最新要求値をキャッシュキーへ記録する。変更は`src/filter.rs`の12行追加・3行削除で、上下限をまたぐ既存回帰テストの拡充を含む。

## 標準21ケース

Intel Core i9-14900K、Linux x86_64、Rust 1.99.1、CPU 0固定。48 kHz・256サンプル、2秒のウォームアップ、4秒の演奏×5回。`opt-level=3`、`panic=abort`、`codegen-units=16`。条件とケースは[標準スイート](Standard-performance-suite-2026-11-01)に従う。

ステレオ1サンプルあたりの中央値。変化率は負の値が高速化。全ケースの出力ハッシュ・ピーク・RMSは一致した。

| ケース | 変更前 ns | 変更後 ns | 処理時間の変化 |
| --- | ---: | ---: | ---: |
| `sine-mono` | 39.9 | 40.5 | +1.7% |
| `saw-bass` | 56.2 | 56.5 | +0.6% |
| `triangle-pluck` | 102.4 | 101.6 | -0.8% |
| `square-lead` | 51.0 | 50.4 | -1.2% |
| `saw-chords` | 293.2 | 287.7 | -1.9% |
| `slow-pad` | 344.7 | 342.5 | -0.6% |
| `three-osc-keys` | 222.3 | 220.6 | -0.8% |
| `phase-mod-bell` | 136.8 | 135.1 | -1.3% |
| `soft-x1-off` | 86.4 | 87.2 | +0.8% |
| `soft-x2-first` | 152.8 | 152.7 | -0.0% |
| `soft-x4-second` | 234.9 | 235.4 | +0.2% |
| `hard-x2-second` | 119.7 | 118.4 | -1.1% |
| `idle-pad` | 120.4 | 120.2 | -0.1% |
| `auto-cutoff` | 304.7 | 301.0 | -1.2% |
| `auto-resonance` | 337.0 | 339.2 | +0.7% |
| `auto-drive` | 1007.6 | 1009.1 | +0.1% |
| `auto-mix` | 999.1 | 1001.9 | +0.3% |
| `auto-pan` | 335.1 | 332.8 | -0.7% |
| `auto-volume` | 323.0 | 319.3 | -1.1% |
| `auto-width` | 330.3 | 327.3 | -0.9% |
| `auto-phase-mod` | 165.5 | 164.2 | -0.8% |

変化は−1.9〜＋1.7%で、標準ケースではほぼ同等だった。標準スイートの10%性能低下しきい値を通過した。

## 上限をまたぐカットオフ変調

標準`slow-pad`のCutoffを+7200 cent、Cutoff Amountを+2400 centへ変更した追加実験。4音コード、Polyphony 8、Unison 5、Detune 12 cent、Width 80%、LP2、Q=1。Cutoff AHDSRはA=600 ms、H=0、D=500 ms、S=0.7、R=100 ms。その他の音色・演奏・測定条件は標準`slow-pad`と同じ。標準ケース定義は固定したまま、追加実験を一時ディレクトリで実施した。

| 測定順 | 変更前 ns | 変更後 ns | 短縮 |
| --- | ---: | ---: | ---: |
| 変更前→変更後 | 357.942 | 317.886 | 11.2% |
| 変更後→変更前 | 358.244 | 318.328 | 11.1% |

全反復・両実装で出力がビット一致した。上限付近のAHDSR変調では約11.1%短縮した。通常ケース全体が11.1%速くなるという結果ではなく、同一のクランプ値へ収束する要求の再計算を省ける条件での改善となる。

コンポーネント別ベンチマークも実行。範囲内のLP2カットオフ変調は19.806→19.844 ns、定常LP2は10.780→10.801 nsで、ほぼ同等だった。

## 検証

- `cargo test --locked --lib`: 88件成功。
- Rust 1.95の`rustc -O --test src/filter.rs`: 10件成功。
- クランプ境界の内外、Q変更、サンプルレート変更を含む直接計算との比較を拡充し、全6フィルタタイプでサンプル一致。
- Clippy（全target、警告をエラー扱い）、rustfmt、差分検査が成功。

## 測定データ

- [after-components.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/filter-clamp-reuse-2026-11-01/after-components.csv)
- [after-pad-0.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/filter-clamp-reuse-2026-11-01/after-pad-0.csv)
- [after-pad-1.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/filter-clamp-reuse-2026-11-01/after-pad-1.csv)
- [before-components.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/filter-clamp-reuse-2026-11-01/before-components.csv)
- [before-pad-0.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/filter-clamp-reuse-2026-11-01/before-pad-0.csv)
- [before-pad-1.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/filter-clamp-reuse-2026-11-01/before-pad-1.csv)
- [standard-after.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/filter-clamp-reuse-2026-11-01/standard-after.json)
- [standard-before.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/filter-clamp-reuse-2026-11-01/standard-before.json)
