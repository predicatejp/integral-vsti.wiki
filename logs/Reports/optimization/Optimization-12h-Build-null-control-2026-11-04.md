# 同一ソースのビルド対照試験

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題

小さなDSP変更で、直接変更していない音色の処理時間にも差が出た。比較対象を別の作業ディレクトリでCargoビルドすると、Rustのcrate metadataやコード配置が変わる可能性を切り分ける。

## 方法と結果

同じコミット0f73c89から独立した2つの作業ディレクトリを作成し、同じCargo.lock・release profile・依存バイナリでビルドした。2回目も音源crateの再コンパイルを強制し、rustcが実行されたことを確認した。

| 指標 | 作業ディレクトリA | 作業ディレクトリB |
| --- | --- | --- |
| rustc metadata | b455764c62d5cd26 | b455764c62d5cd26 |
| 出力ライブラリ | バイト単位で完全一致 | バイト単位で完全一致 |

両バイナリのSHA-256は`26b7561565d982ff5365f5fce0aa6f1e3c976b4c3fa2392bb94386faf21e4b4a`。この環境では、作業ディレクトリの違いによる比較の交絡は認めなかった。同一バイナリなので速度の再測定は行わない。小変更で生じる性能差は、実際に生成されたコードと実測の両方で引き続き評価する。

[生データ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Build-null-control/metadata.json)
