# 記録中のパス表記

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

[調査の索引](AVX2-FMA-2026-11-14)

公開した測定記録と再現用ソースでは、実行環境の絶対パスを次の表記へ置換した。再現時は選んだ作業ディレクトリー・取得した公開ツールの配置へ読み替える。

| 表記 | 対応する場所 |
| --- | --- |
| `<experiment>` | 実験用作業ディレクトリー。固定checkout、ハーネス、結果、検証用ツールを配置する。 |
| `<repository>` | Integralのcheckout。対象commitは各metadataに記録する。 |
| `<toolchain>` | LLVM、xwin、X11等の検証用ツール・SDKを配置するディレクトリー。 |
| `<vst3-sdk>` | 公開VST3 SDKのcheckout。 |
| `<rustup>` / `<cargo-home>` / `<cargo-cache>` | Rust toolchainとCargoの取得・ビルドcache。 |
| `<python-venv>` | NumPy/SciPyを含む検証用Python環境。 |
| `<home>` | ツール出力に含まれるホームディレクトリー。 |

SHA256は置換前の実物を識別する値のまま保持した。source/binary/probeのhashを、パス表記だけを書き換えた公開JSONやソース断片のhashと取り違えない。測定値、時刻、compile flags、commit、検定結果は変更していない。

再現用Python等の`Path('<experiment>')`やコマンド引数のplaceholderを実際の配置へ置換して実行する。製品のビルド・検証方法は[開発資料](Development)を参照する。
