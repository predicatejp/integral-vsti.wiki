# 12時間最適化実験の再現資料

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

固定基準は `27ecc45e105abaab7497e26146ca5a6d0c68dce4`。作業ディレクトリの直下に、このコミットのcheckoutを `baseline/`、この資料を `tools/`、比較するcheckoutを `candidate/` として置く。

1. Rust 1.99.1、Python 3、NumPy、SciPy、Matplotlibを用意する。音源のビルド環境はリポジトリREADMEに従う。
2. 各実験のbefore.patch/after.patchは、特記がなければ固定基準のsrcへ適用する。別コミットからの候補パッチはbases資料で基点を復元してから適用する。
3. `python tools/bench_prebuilt.py --before baseline --after candidate --harness tools/block-standard.rs --output result.json --blocks 20 --seed 12345 --cpu 0 --build-cpu 2`。標準の単発ハーネスはbaseline/benchmarks/standard.rs。系列処理の比較ではblock-standard.rsを使う。参照側に系列入口がなければ同じ順序の単発呼出しへ戻る。
4. NoiseやRandom位相の再現では `--deterministic` を付ける。コピーした測定ソースの乱数初期化だけを固定し、出力ごと同じ初期seedへ戻す。実際に測定したパッチ・ハーネスはbench-cacheへ保存される。
5. `python tools/plot_paired.py result.json figures` で処理時間比・対応差の区間・全統計表を生成する。
6. `python tools/audio_compare.py --before baseline --after candidate --harness tools/block-standard.rs --output audio` で44.1/48/96 kHzの全サンプルを比較する。`--stress --main-source tools/polyphony-stress-main.rs` は固定seedによる急変試験。音声比較に時間・ゲイン合わせは使わない。完全一致は特記がなければ数値の一致であり、±0の符号を区別しない。新しい比較JSONにはbit_identicalとsigned_zero_differencesも保存する。f32欄はf64 DSP出力をf32へ丸めた差であり、実VST3のSAMPLE32検証とは区別する。

測定CPUとそのSMT siblingで他の作業を走らせず、コンパイル・図の生成は別CPUで行う。計測は同じロックで直列化する。環境やCPUが変われば数値そのものは変わる。判定は変更前後の対応比較で行う。

Linuxで実VST3を呼び出す試験は、`harness/src`をbaseline/srcへリンクし、`harness/benchmarks/standard.rs`へplugin-linux64.rsまたはplugin-linux32.rsをコピーして、次のようにビルドする。

```sh
rustc --edition=2024 -A warnings -C opt-level=3 -C panic=abort -C codegen-units=16 harness/benchmarks/standard.rs -o harness/standard
python tools/bench_plugin.py --before baseline.so --after candidate.so --binary harness/standard --harness harness/benchmarks/standard.rs --sample-precision 64 --output vst.json --blocks 20 --seed 12345
```

先頭変更点はplugin-startpoint.rs、複数キュー・同時点・Programの精度試験はplugin-multiqueue.rsを使う。Windows用はplugin-windows64.rs／plugin-windows32.rsをWindows MSVC targetでビルドする。DLL本体はリポジトリのbuild-vst3.pyで生成する。Wineによる比較はbench_plugin_windows.py、音声比較はaudio_compare_windows.pyを用いる。Wine・prefix・MSVC SDK・LLVMの場所は引数または環境変数で指定する。詳細は同梱windows-README.mdと各--helpを参照する。

`python tools/final_sensitivity.py result.json sensitivity.json` は、対応差の符号入替による補助検定を行う。主判定の対応t検定を置き換えず、差の正規性に対する感度を確認する。

最終検証用の18ケースと計画はfinal-validation-*に固定した。元の14holdoutはPGO実験後には観測済みのケースとして扱う。追加18ケースは初回の候補固定前に定義し、初回評価後も同じ定義を保持した。R61採用後の最終確認は同じ18ケースを新しい無作為順序で再測定するため、未観測の新規ケースとは扱わない。

## ダウンロード

- [checksums.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/checksums.json)
- [final-execution-plan.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/final-execution-plan.json)
- [final-frozen-source-before-r61.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/final-frozen-source-before-r61.json)
- [final-frozen-source.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/final-frozen-source.json)
- [final-validation-manifest.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/final-validation-manifest.json)
- [final-validation-plan.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/final-validation-plan.json)
- [final2-execution-plan.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/final2-execution-plan.json)
- [measured-sources-manifest.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/measured-sources-manifest.json)
- [measured-sources.tar.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/measured-sources.tar.gz)
- [reproduction-bases.tar.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/reproduction-bases.tar.gz)
- [reproduction-tools.tar.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/reproduction/reproduction-tools.tar.gz)

## 測定と最終検証の区別

measured-sources.tar.gzには性能測定時のcache keyに対応する実際のsrc patchと、固定乱数を挿入したharnessを保持する。各結果JSONのcache_keyから照合できる。

候補探索では多くの比較を行っているため、探索中のp値を最終的な性能保証とは扱わない。最終候補は固定基準との新しいブロック測定、および事前に固定した追加18ケースで確認する。t検定の診断量と全ブロックを保存し、差未検出を同等性とは解釈しない。

対応を保持する置換検定は [SciPy permutation_test](https://docs.scipy.org/doc/scipy/reference/generated/scipy.stats.permutation_test.html) のsamples方式を使用する。
