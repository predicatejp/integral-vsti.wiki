# Compressor / Limiter: 再現資料と監査

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](https://github.com/predicatejp/integral-vsti/wiki/Effects-2026-11-05) / [Compressor](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-2026-11-05) / [Limiter](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-2026-11-05)

独立したディレクトリへ展開した資料から、7つのRust binaryをビルドした。6組・計27単体テスト、90条件の全音声と最終State照合、19条件の元binaryとの音声/gain byte比較が成功した。保存済みJSONから9つの図表・解析スクリプトも実行できた。

## 資料

- [再現archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/dynamics-reproduction.tar.gz)
- [展開後の手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/README.md.txt)
- [ファイルごとの容量・SHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/manifest.json)
- [archive容量・SHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/package-result.json)
- [全音声NPZの取得先・容量・SHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/audio-data-index.json)
- [ビルド・テスト・音声照合の結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/extraction-validation.json)
- [図表スクリプト9本の結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/extraction-plots.json)
- [3秒確認結果の独立展開・監査・図表再生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/confirmation-extraction.json)
- [6族の確認結果を独立展開して監査するコード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/audit_confirmation_package.py)
- [定常波の評価範囲・CPU説明の整理と数値不変の照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/documentation-refresh-validation.json)
- [展開後の検証コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/build_and_verify.py)
- [梱包コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/reproduction/package.py)

archiveはsource・固定条件・集約数値・図・共通統計runnerを保持する。音声NPZは各比較ページおよび一覧から取得でき、入力生成コードから再生成できる。公開一次文献は書誌とURLを記録した。

## 比較条件の監査で修正した点

| 項目 | 確認した内容 | 対応 |
|---|---|---|
| RMS窓とtone周波数 | 20ms窓の零点へ1kHz/19kHzのpower周期が一致 | 21の非同期周波数を追加し、元の図・本文へ同期条件を明記 |
| True-peak CPU試験のGain | DX02はsample+6dB、TP側0dB | 元の条件を明記して保持し、DX07で両側+6dBへ統一。新JSONへ実効設定を記録 |
| f32移動和 | 短い試験では小さい差でも10分で上限超過が蓄積 | 和だけf64の対照を追加し、全1秒指標・最悪時刻・波形窓を保存 |
| 出力再利用 | 速度試験では最後のblockだけを観測 | 別の観測付き試験で音声全列と最終Stateを90条件照合 |
| 大きいCPU観測値 | DX05の1条件に大きい1試行 | 事前固定した10試行を全て保存し、平均・区間・個別時系列を併記 |
| 周波数特性の意味 | 19kHzのNyquist内THDだけでは非基本波を評価できない | 全帯域非基本波残差を別指標として保存。純粋なalias量とは区別 |

## 条件を分けて読む

同じattack/release値でも、平滑化する量と構造が異なれば時間応答は変わる。1kHzで減衰量を校正した比較も、全入力での同一効果を意味しない。サンプル値の上限と、有限FIRで推定するサンプル間peakも別々の評価である。

性能は事前固定したケースをブロック内で無作為化し、対応t検定・Holm補正を用いる。出力領域や数値型の変更、音響方式の変更を同じ意味の高速化として扱わない。原始測定・図・再現sourceを同じ条件IDから追跡できるよう保存した。
