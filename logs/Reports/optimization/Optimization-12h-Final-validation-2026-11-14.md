# 最終版のローカル検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

公開用コミットは`94aa1ab3cb7e8263e5b4f9422c38e535a8016528`。測定用C36 `e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80`と製品ソースのSHA-256が一致する。比較元は固定main `d937f28ad00e755a1aefd7c0c01dd967464a630a`。

## Rust・静的解析

| 検査 | 結果 | 実時間（秒） |
| --- | --- | ---: |
| [fmt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-fmt.log) | 成功 | 0.21 |
| [linux-stable-test](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-stable-test.log) | 成功 | 22.91 |
| [linux-stable-release](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-stable-release.log) | 成功 | 26.11 |
| [linux-1.95.0-test](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-1.95.0-test.log) | 成功 | 24.72 |
| [linux-1.95.0-release](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-1.95.0-release.log) | 成功 | 30.45 |
| [windows-stable-test](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-windows-stable-test.log) | 成功 | 23.46 |
| [windows-1.95.0-test](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-windows-1.95.0-test.log) | 成功 | 22.69 |
| [linux-clippy](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-clippy.log) | 成功 | 10.33 |
| [windows-clippy](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-windows-clippy.log) | 成功 | 9.40 |
| [linux-doc](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-doc.log) | 成功 | 0.47 |

Linux stable/MSRVのtest・release、Windows向けMSVC stable/MSRVのtestは各178件が成功。WindowsバイナリはWine 11上で実行した。各Cargo検証で固定ソースから本体を再コンパイルし、検査前後のソースhashを照合した。

依存関係監査はadvisories・bans・licenses・sourcesが成功。カバレッジ計測下でも178件が成功し、行カバレッジは10466/12358（84.69%）。

## 境界・数値検証

- [重点Miri検証](Optimization-12h-V63-final-miri-2026-11-14)：SSE2、単一発振器、テーブル端点、共有cutoffのメモリ安全性。
- [実VST3経路](Optimization-12h-Final-vst-c36-2026-11-14)：Program・Pitch・Note Onの同位置処理と、float32/float64の出力。
- [最終音声の集計](Optimization-12h-V66-final-audio-2026-11-14)：各条件・左右チャンネルごとの絶対誤差RMS。
- [R21の独立監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-audio-criteria-independent-review.md.txt)：大振幅丸め検査の件数、左右同値の前提、RMS判定。

## 変更量

製品ソースは+862／−285行（純増577行）。Rustテストは+555／−20行、検証スクリプト・ABI試験は+14／−5行。依存関係の追加は0。

## 検証記録

- [c36-fmt.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-fmt.log)。
- [c36-linux-1.95.0-release.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-1.95.0-release.log)。
- [c36-linux-1.95.0-test.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-1.95.0-test.log)。
- [c36-linux-clippy.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-clippy.log)。
- [c36-linux-doc.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-doc.log)。
- [c36-linux-stable-release.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-stable-release.log)。
- [c36-linux-stable-test.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-linux-stable-test.log)。
- [c36-local-checks.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-local-checks.json)。
- [c36-scope-review.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-scope-review.json)。
- [c36-scope-review.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-scope-review.md.txt)。
- [c36-windows-1.95.0-test.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-windows-1.95.0-test.log)。
- [c36-windows-clippy.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-windows-clippy.log)。
- [c36-windows-stable-test.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/c36-windows-stable-test.log)。
- [final-attempt1-interruption.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-attempt1-interruption.json)。
- [final-audio-criteria-independent-review.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-audio-criteria-independent-review.json)。
- [final-audio-criteria-independent-review.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-audio-criteria-independent-review.md.txt)。
- [final-change-size.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-change-size.json)。
- [final-coverage-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-coverage-summary.json)。
- [final-coverage.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-coverage.log)。
- [final-dependency-audit.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-dependency-audit.log)。
- [final-measurement-plan.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-measurement-plan.json)。
- [final-source-mapping.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-source-mapping.json)。
- [final-windows-over-300.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/final-windows-over-300.json)。
- [published-sha256.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/published-sha256.json)。
- [run-c36-local-checks.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final-validation/run-c36-local-checks.py)。

[Wikiのリンク・資料サイズ検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/final/final-wiki-audit.json)では、画像・資料リンク1,952件に欠落なし、最大ファイルは668,704 byteだった。
