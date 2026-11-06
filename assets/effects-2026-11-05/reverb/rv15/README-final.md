# RV15: 最終文書の再現

DenseとButterflyを直接比較した波形の最大差と、各方式内でブロック分割を変更した場合のbit一致は、別の検証結果である。24設定×7ブロック長のbit一致は後者を指す。

測定時のREADME.md、report.py、package.py、manifest.jsonを保持し、report_final.pyが元の図表生成後に、この比較対象を明記した本文へ更新する。DSP・plan・測定時binary・性能生値の指紋を維持する。

保存済み結果を再現する場合は、展開したルートで次を実行する。

```sh
cp reverb/parametric_matrix/manifest.json manifest-rv15-measured.json
sh reverb/parametric_matrix/build.sh
python3 reverb/parametric_matrix/analyze.py
mv manifest-rv15-measured.json reverb/parametric_matrix/manifest.json
python3 reverb/parametric_matrix/report_final.py
```

前半4コマンドはREPRODUCE-SAVED.mdと同じで、最後だけ最終文書の生成器を使う。ビルドした実行物と実測時の由来を区別するため、音響再現後に測定時manifestを戻す。

新しい性能測定を行う場合は別の結果名と新binaryのmanifestを使用する。
