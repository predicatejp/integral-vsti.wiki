# パラメーター配列を借用する内部setter

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

連続オートメーションで134個のf64配列をsetterへ値渡しするときのコピーを減らす。

## 比較

C23の公開set_parametersを小さいinline(always) wrapperにし、実体を配列参照を受けるprivate関数へ分離した。標準スイートの呼出し方法は維持した。

![生成コードの比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R9-borrowed-setter/borrowed-setter-static.svg)

生成されたsetterは両方とも1,869命令で、呼出し元の1,072 byteコピーとsetter末尾の1,072 byte保存もそれぞれ残った。標準ハーネスのblack_boxが受け取る所有配列と同じコピーが見える。呼出し先名以外に対象の処理削減はなく、採用しない。Synth20テストは成功した。

Rust 1.99.1、Linux x86_64、opt-level=3、codegen-units=16、panic=abortで静的に比較した。命令数は実行時間ではなく、ここではコピー削減が実際に起きたかだけを確認した。

[候補の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R9-borrowed-setter/candidate.patch)はC23へ適用する。

## 再現資料

- [全ブロック・順序・統計量・コンパイラ情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R9-borrowed-setter/measurements.json)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R9-borrowed-setter/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。

実行用Pythonから参照する `baseline/scripts/bench-standard.py` は固定main `d937f28`のものを用いる。
