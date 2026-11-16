# 調査・実験ログ

[Integral Wiki](Home) · [技術資料](Technical-Guide)

比較実験、試作、測定値、再現コード、障害調査を保存しています。各記録の対象コミット・環境・条件を確認してください。途中案、未採用案、過去の「現行」設定を含みます。

| 分類 | 内容 |
| --- | --- |
| [CPU・AVX2/FMA](Logs-CPU) | CPU命令、起動検証、精度、最適化の比較 |
| [DSP最適化](Logs-Optimization) | 個別候補、組合せ、最終比較、統計レビュー |
| [エフェクト](Logs-Effects) | 方式調査、試作、スロット採用、音響特性、性能 |
| [音源・波形・測定方法](Logs-Synthesis) | 発振器、ADAA、フィルタ、定位、測定規約 |
| [GUI・操作](Logs-GUI) | 配置、ノブ設計、描画、入力と資源管理 |
| [CI・検証](Logs-Validation) | ビルド、CI障害、待機条件、実行時間 |

## 保存場所

```text
docs/                     現行の技術資料
docs/assets/              技術資料用の図・画面・設定表
logs/Reports/<分類>/       過去の調査ページ
logs/assets/<実験名>/      測定値・図・実行ログ・再現コード
```

Wikiのページへのリンクはページ名を使います。添付ファイルへのリンクは`https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/`に保存パスを続け、Wikiのページ検索を経由せず取得します。添付用Markdownは`.md.txt`として保存し、同名のREADMEやstatisticsがWikiページ名と衝突しないようにしています。

調査ページは`logs/Reports/`に置き、添付データの`logs/assets/`より先に列挙される構成にしています。GitHub Wikiには[全ファイル合計5,000件のソフト上限](https://docs.github.com/en/communities/documenting-your-project-with-wikis/about-wikis)があり、超過すると一部のページを表示できなくなります。ページの追加・移動後は、Gitへの保存だけでなくGitHub上で本文が表示されることを確認してください。

## 再現と原記録

数値・条件・比較コミットを保持して分類を整理しました。旧リポジトリURLは現在のURLへ統一し、個人のホームディレクトリは`<home>`へ置き換えています。過去のハッシュ目録は作成当時の内容を検証するものです。表記を整理した添付ファイルは[移動・表記変更の記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/organization-2026-11-15.json)で識別できます。

旧パスを前提とする再現・目録照合コードを使う場合は、整理前のWikiリビジョン `afbe22ed410716eb595f4566f66f97c01c72b312` を別の作業ディレクトリへチェックアウトします。そのコードが指定する音源側のコミットと依存関係も合わせて使用してください。測定結果と、資料の配置・公開操作を行うコードは区別します。

参照先が失効した過去の配布物は、存在するファイルとして案内しません。残っている条件・図・測定値を各記録から辿れます。
