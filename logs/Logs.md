# 調査・実験ログ

[Integral Wiki](Home) · [技術資料](Technical-Guide)

過去の設計判断や測定値を調べるときは、以下の分類から対象の調査を選んでください。各記録の「採用」「最終」は、記載されたコミットと実験条件での判断です。

| 分類索引 | 主な調査 | 代表的な記録 |
| --- | --- | --- |
| [DSP最適化](Logs-Optimization) | 設定更新・波形生成・エフェクトの最適化、OS別の最終比較 | [11月14日の標準41ケース](Optimization-12h-2026-11-14)、[11月4日の標準演奏・追加条件](Optimization-12h-2026-11-04) |
| [CPU・AVX2/FMA](Logs-CPU) | 起動時のCPU・OS検査、命令セットによる速度と音声精度の比較 | [AVX2・FMA最適化の総括](AVX2-FMA-2026-11-14) |
| [エフェクト](Logs-Effects) | エフェクト別の方式比較、試作、スロットへの導入 | [方式の比較](Effects-2026-11-05)、[8種類の試作の性能比較](Effects-Optimization-2026-11-07) |
| [音源・波形・測定方法](Logs-Synthesis) | 発振器・位相変調、フィルタ・定位、性能測定法 | [位相変調のエイリアス抑制](Phase-modulation-antialiasing-2026-11-03)、[標準性能スイートの構成と検証](Standard-performance-suite-2026-11-13) |
| [GUI・操作](Logs-GUI) | ノブの目盛、パネル配置、描画とホスト連携 | [ノブ設定の検証](Knob-Validation-2026-11-13)、[GUI描画・操作の検証](GUI-Rendering-Validation-2026-11-15) |
| [CI・検証](Logs-Validation) | CI障害の原因と修正、リリース時の互換性確認 | [CI・GUI検証の調査](CI-Investigations-2026-11-13)、[音色・パラメーターの互換性確認](Library-Rationalization-2026-11-17) |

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
