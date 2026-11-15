# 追加比較の保存済み結果を再現する

各archiveは独立した作業ディレクトリへ展開し、そのルートを作業場所とする。Python 3.11で使用した解析依存は `common/extension-analysis-requirements.txt` に固定した。

```sh
python3 -m venv .venv
. .venv/bin/activate
python3 -m pip install -r common/extension-analysis-requirements.txt
```

## 全4群の統計・条件

`extension-reproduction.tar.gz`を展開後:

```sh
python3 common/audit_extension.py --metadata-only
python3 common/report_extension_diagnostics.py
```

登録された全条件、無作為順序、burn-in、cooldown、音声指紋、対応t検定・信頼区間・Holm補正を照合する。サーバ中断時の192実行は別ファイルとして保持し、再実行DM18-R1の検定へ混ぜない。

## COMMON02の実装・音声・図表

`rate-buffer/reproduction.tar.gz`を別の作業場所へ展開後、Rust 1.99.1を利用する:

```sh
python3 common/reproduce_rate_buffer.py
```

4つの独立実行ファイルを凍結ソースからビルドし、全48条件の音声指紋・状態量・遅延を保存値と比較する。56対応比較を独立に再計算し、3図・表・原稿を再生成する。再ビルド後の短い実行は音声検証だけに使い、その処理時間を新しい性能結果として採用しない。

同じ描画環境ではPNGのバイト一致を確認する。異なるフォントやMatplotlibでの図の見た目の差と、保存数値の差は区別する。測定された時間自体は元の実行記録であり、再生成するのはその記録からの統計・図表である。
