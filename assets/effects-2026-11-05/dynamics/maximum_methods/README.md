# DX08の再現

この資料は、単調dequeと配列segment treeで同じ先読みLimiterを処理する独立Rust試作と、固定済みの音声・操作数・CPU測定を保存する。音声出力はstereo/f64。実験条件は`PLAN.md`、全性能条件は`performance-plan.json`、測定時のsourceとbinaryの識別子は`registration.json`にある。

アーカイブを任意のディレクトリへ展開し、展開先を作業ディレクトリにする。RustとPython 3、NumPy、Matplotlibを使用する。統計の再計算またはCPU再測定にはSciPyも使用する。追加調査時点の環境は`common/extension-environment.json`に保存した。既存runnerが生測定へ埋め込む`common/environment.json`は初回調査時点の記録であり、追加環境記録と対応付ける。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 dynamics/maximum_methods/main.rs -o dynamics/maximum_methods/dynamics-bench
rustc --edition=2024 -C opt-level=3 --test dynamics/maximum_methods/main.rs -o dynamics/maximum_methods/tests
dynamics/maximum_methods/tests --test-threads=1
python3 dynamics/maximum_methods/analyze_audio.py
python3 dynamics/maximum_methods/report.py
```

`analyze_audio.py`は有限信号の音声と操作数を再生成する。`report.py`は保存済みの全CPU生値と全callback durationを読み、固定source・実行順・burn-in・fingerprint・callback集約値を監査して図と本文を作る。CPU再測定を行わずに結果を確認できる。

CPU再測定は次のコマンドで別ファイルへ保存する。登録はCPU0での10無作為化block、3秒以上の実時間burn-in、block間5秒、24条件・12比較。`measurement.lock`を共有するため、この資料以外の測定とも同じrootを使い、他の重い処理を停止する。測定済みファイルを上書きしない。

```sh
python3 common/run_blocks.py dynamics/maximum_methods/performance-plan.json dynamics/results/DX08-repeated-performance.json
```

保存済みの対応t検定・Holm結果だけを独立再計算する場合は、一時コピーを使う。

```sh
cp dynamics/results/DX08-performance.json dynamics/results/DX08-reanalyzed-performance.json
python3 common/run_blocks.py dynamics/maximum_methods/performance-plan.json dynamics/results/DX08-reanalyzed-performance.json --analyze-only
```

主DSP区間とcallback診断は別passである。後者の全可変時間は`measurement.callback_timing`へまとめ、音声fingerprintとの一致確認から除いている。各callbackの観測最大はWCET保証ではなく、bypass診断も差し引かない。瞬間の操作数は時計を用いない別の計数経路で記録する。

`manifest.json`は保存ファイルの相対パス・byte数・SHA256。ソースと計測条件が同じでも、異なるOS・コンパイラ・CPU・配置ではbinary SHAと実行時間は変わり得る。

Copyright (C) 2026 Yusuke Oda. AGPL-3.0-only。全文はアーカイブrootの`LICENSE`。
