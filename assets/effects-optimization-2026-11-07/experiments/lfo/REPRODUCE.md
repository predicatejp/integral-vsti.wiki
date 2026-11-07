# 比較資料の再現

このディレクトリのRustハーネスは`variants/`の固定ソースを直接読み込む。製品リポジトリへ試験コードを追加せず、候補と基準の同じ入力を比較する。

## コンポーネント音声・性能

例として第1案のChorus/Flanger比較を実行する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=1 harness-scaled.rs -o harness-scaled
taskset -c 8 python3 run_scaled.py error
taskset -c 8 python3 run_scaled.py bench
```

`run_scaled.py`は自身の`cpu.lock`を取得する。外側で同じロックを取得しない。他の計時プログラムと同時に走らせない。CPU番号は実行環境の利用可能な固定コアへ置き換える。既存の同名結果ファイルは上書きされるため、配布された結果を保管してから再実行する。

同様に`initial`、`extra`、`math`、`boundary`、`series`、`simple`、`combined`、`phaser_final`、`inline`の組を実行できる。各`run_*.py`が利用するハーネス名とcatalog JSONを参照する。`harness-initial`は`harness-initial.rs`からビルドする。初回ハーネスと拡張後のハーネスでは、後者に正規化Center換算のケースが追加されている。

## 長期LFO精度

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=1 long_first.rs -o long_first
taskset -c 8 python3 run_long_first.py
```

`long-first-results.json`が既に存在すると保存済み件数から再開する。初めから再現する場合は、先に別名へ移す。1条件につき1時間相当を生成し毎秒診断する。実行に掛かった壁時計時間は精度検証の補助情報であり、CPU比較へ流用しない。

## 集計と図

NumPy、SciPy、Matplotlibを入れた検証用Python環境で実行する。

```sh
python3 summarize.py
python3 plot_first.py
```

`t`検定はブロック内の基準・候補の対応差へ適用する。探索表のp値は多重比較補正前で、最終的な全音源の合否を表さない。CPU図のエラーバーは各平均値の95%信頼区間であり、対応差の信頼区間は集計JSONに記載している。

`variants/*.rs`と`long_variants/*.rs`は凍結した計算実装。`make_*.py`は構築経路を示す補助資料で、既に用意したハーネスの再現には実行不要である。生成器の一部は作業配置の`before/<effect>/src`を基準としている。
