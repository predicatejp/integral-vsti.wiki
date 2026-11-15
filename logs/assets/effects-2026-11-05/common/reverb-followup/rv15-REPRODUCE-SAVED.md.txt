# RV15: 保存済み性能結果を使う再現手順

full archiveを展開したルートから、次の5コマンドを順に実行する。

```sh
cp reverb/parametric_matrix/manifest.json manifest-rv15-measured.json
sh reverb/parametric_matrix/build.sh
python3 reverb/parametric_matrix/analyze.py
mv manifest-rv15-measured.json reverb/parametric_matrix/manifest.json
python3 reverb/parametric_matrix/report.py
```

`build.sh`は新しい実行ファイルを作り、その指紋をmanifestへ保存する。実行ファイルの指紋はビルドしたパスなどによって変わり得る。保存済みの性能JSONは実測時のbinaryを指すため、音響検証を新binaryで終えた後、実測由来のmanifestを復元してレポートを再生成する。これにより測定時の由来と、今回再ビルドした実行物を区別する。

`analyze.py`は全validationと8音声条件を再生成する。`report.py`は保存済みの10ブロック・4比較から図と表を作る。測定を再実行する場合は別の結果名と新binaryのmanifestを使い、保存済み結果を保持する。
