# Wiki公開資料の監査

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

最適化候補 `4736ce6233de8d27d269f9c83d611aadffd61627` の資料を、2026-11-14T07:54:42.912326+00:00 に検査した。

| 検査 | 対象数・結果 |
|---|---:|
| AVX関連ページと開発・音源資料 | 168ページ |
| Wiki内リンク・画像参照 | 1197件、参照先は全て存在 |
| SVGのXML構文 | 154件、全て正常 |
| 個別assets | 1107件、最大358,938byte |
| 1MiBを超えるファイル | 0 |
| 個人・一時環境の絶対パス | 0 |
| 音声・archive・実行binary・.bin | 0 |

Unixの個人・一時ディレクトリに加え、WindowsとWineのドライブ表記・ユーザーディレクトリを確認した。性能ページ36件の判定と解説を最新の実験記録へ同期し、15件の実測ページを生成した。数値表・図・精度比較・再現用のソースとハッシュを対応付け、複合精度ページの説明を保持した。

[検査条件・件数・修正一覧・ハッシュ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/wiki-audit/metadata.json)、[再現用監査スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/wiki-audit/audit.py)。Wikiのcheckoutを対象として実行する。

```sh
python3 audit.py ./wiki ./audit-result.json
```

[最終比較結果](AVX2-FMA-Final-Results-2026-11-14)・[調査索引](AVX2-FMA-2026-11-14)
