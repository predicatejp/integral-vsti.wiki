# EQ / Phaser 実験の再現

Rust 1.99.1、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1、Matplotlib 3.11.2で実施した。Rust試作の依存は標準ライブラリのみ。アーカイブは`eq_phaser/`と共通runnerの`common/`を同じ親へ展開する。

## ビルドと音響

```sh
cd eq_phaser
bash code/build.sh
local-sources/tests
local-sources/test-second
local-sources/test-fir
local-sources/test-bench symmetric_fir_matches_direct_convolution
python code/analyze.py eq-static
python code/analyze.py eq-transient
python code/analyze.py phaser-static
python code/analyze_phaser_ltv.py
python code/analyze_precision.py
python code/analyze_control.py
python code/analyze_nyquist.py
python code/analyze_feedback_second.py
python code/analyze_ftz.py
python code/analyze_eq_stability.py
python code/analyze_dry_tap.py
python code/analyze_minimum_phase.py
python code/summarize_benchmark.py
python code/summarize_benchmark_v2.py
python code/summarize_benchmark_fir.py
```

Pythonには上記のNumPy/SciPy/Matplotlibが必要。`MPLCONFIGDIR`はスクリプトが作業ディレクトリ内へ設定する。個人の絶対パスや製品リポジトリへの参照は不要。入力・出力の一時rawファイルは各レンダリング完了時に削除する。恒久保存するデータは`data/`、図は`figures/`。

`eq-static.npz`内のFIR係数と、性能用の`data/tone-fir{257,1025,4097}.f64`は同じ配列である。後者はlittle-endian f64。性能測定の初回ソースと係数は`snapshots/eqph01/`へ固定し、`manifest.json`でhashを照合できる。

## 性能

共通規約は`common/PROTOCOL.md`。録音時間4秒は、4秒間のwall-clockを測るという意味ではなく、192000 stereo frameの処理時間を測る。係数設計の単発コストは除外し、連続更新の係数設計は含む。

```sh
cd ..
python eq_phaser/code/capture_environment.py
python common/run_blocks.py eq_phaser/EQPH01-plan.json eq_phaser/data/EQPH01-reproduction.json
```

runnerの引数に`eq_phaser/EQPH01-plan.json`と別の結果ファイルを指定する。測定CPUを独占し、その兄弟CPUを空け、コンパイルや音響分析と同時実行しない。planには10ブロック・5秒cooldown・固定seed・36ジョブ・35比較を事前登録済み。過去の結果ファイルへ上書きしない。

`data/EQPH01-performance.json`に全観測値・実行順・環境・binary/runner/統計コードのhashがある。`data/bench-functional-smoke.json`はCPU18での機能確認であり、性能結果として使用しない。

独立試作コードのライセンスはAGPL-3.0-only、著作権者はYusuke Oda。許諾文は`LICENSE`に収録する。一次文献の本文は各出典から参照する。

EQPH02は33条件・23比較・seed511052、EQPH03は15条件・14比較・seed511053。同じrunnerへ対応するplanと別の結果ファイルを渡す。性能用ソースは各`snapshots/eqph02/`・`snapshots/eqph03/`へ固定しており、後から追加した試作と混同しない。
