# 独立展開後の再現

アーカイブのeffects-dynamics以下を任意の作業ディレクトリへ展開する。dynamicsとcommonの隣接関係を保つ。Rust source、Python解析、固定plan、集約JSON、図、測定規約を同梱する。全音声NPZはWikiの各ページから取得でき、同じsourceから生成し直せる。

```sh
cd effects-dynamics
python3 -m venv .venv
.venv/bin/pip install numpy==2.4.6 scipy==1.17.1 matplotlib==3.11.2
.venv/bin/python dynamics/reproduction/build_and_verify.py
```

この確認は7つのRust binary、6組の単体テスト、90条件の全音声/最終State一致を実行する。元の研究ディレクトリが手元にあれば`--reference <dynamicsのパス>`で19音声条件のbyte比較も行える。

音響データの生成はdynamics/README.mdと各分析ページの再現手順を使う。研究時の固定値は結果JSONに保存される。CPUを再測定する際は現在の環境を記録し、元結果と異なる出力ファイルを指定する。

```sh
.venv/bin/python dynamics/reproduction/refresh_environment.py
.venv/bin/python common/run_blocks.py dynamics/performance-precision-buffer-plan.json dynamics/results/repeated-DX06.json
```

新しい測定は10ブロック/5秒間隔で全条件を無作為化する。計測CPUとそのSMT兄弟を空け、他のコンパイル・解析を止める。必要ならplanのcpuを測定機に合わせ、変更した条件を別のplanとして保存する。共通runnerは既存結果を上書きしない。

測定当時のenvironment.jsonはアーカイブ内の各performance.jsonにも保存されている。音声データの取得先とSHA-256はaudio-data-index.json、アーカイブ内の全ファイルはmanifest.jsonで照合できる。

3秒burn-in確認の記録は`common/confirmation`に初回と分けて保存する。Dynamicsの全6確認族を集計し、固定順序・記録済みhash・音声指紋を監査する例は次のとおり。全24族の一括監査では、共通資料にある各族の初回と確認結果も同じ相対位置へ配置する。

```sh
.venv/bin/python dynamics/confirmation_summary.py
.venv/bin/python common/audit_confirmations.py --metadata-only \
  --family DX01 --family DX03 --family DX04 --family DX05 --family DX06 --family DX07 \
  --output dynamics/results/reproduced-confirmation-audit.json
```

`--metadata-only`は測定記録内の実行ファイルhashを比較する。省略時は現在配置されている実行ファイルもhash化するため、測定時と同一の実行ファイルが必要となる。

ダウンロードしたarchiveを独立した一時ディレクトリへ展開し、全source hash、6族の実行記録、確認図・集計JSON・本文の再生成一致をまとめて調べる場合は、同梱の`dynamics/reproduction/audit_confirmation_package.py --archive <archiveのパス> --output <証拠JSONのパス>`を使う。この監査は新しい性能測定を行わない。
