# Distortion系列化後の履歴保持とinline境界

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

系列処理を導入した`459fa1c`に対し、履歴をローカルに保持する案とSoftの差商を強制inlineにする案を独立に比較した。どちらも標準19条件で有意な速度改善を検出せず、前者はMixオートメーションで0.24%悪化した。採用候補は`459fa1c`のままとする。

[[logs/assets/optimization-12h-2026-11-04/D14-series-followups/assets/distortion-series-followups/performance.png|alt=性能]]

## 履歴をローカルに保持する

系列ループの前に入力・原始関数の2配列をローカルDistortionへコピーし、同じ計算本体で処理してからStateへ1回書き戻した。新しいState、Clone/Default実装、unsafeを追加せず、8行追加・1行削除の差分とした。

Hardではループ内のStateメモリー参照がなくなり、区間の前に4load、末尾に4storeだけとなった。しかし処理時間はHard leadで0.31%、Soft bassで0.57%の短縮に留まり、Holm補正後の有意差はなかった。Mixオートメーションでは0.24%の有意な増加があった。演算・他のレジスター退避が支配的なため、この変更を採用しない。

9,598,425ステレオサンプルの単体/系列比較はbit一致し、最適化したDSP95テストも成功した。入力範囲・Gain・分割数は系列処理の採用候補と同じ。

## Softの第2差商を強制inlineにする

`soft::second`の属性だけを`inline(always)`へ変え、Softの系列ループから実行経路の関数呼出しを除いた。ループの静的命令数は279から1457へ増えた。数式と順序は同じで、約960万サンプルのbit一致を確認した。

標準19条件の全てで有意差を検出しなかった。Soft bassは平均0.12%短縮、Gainオートメーションは0.25%増加だった。命令数の増加に対する改善が得られず、コンパイラーの通常のinline判断を維持する。

## 測定条件

CPU0、48kHz、1回4秒分、10ブロック。各実行10ms以上burn-in、ブロック間5秒cooldown。各ブロックで前後・ケースを無作為化し、対応のある両側t検定と候補ごとの19条件のHolm補正を行った。極端な測定値も削除せず全値を保持した。差を検出しなかった結果を同等性の証明として扱わない。

| 候補 | ケース | 前 ns/sample | 後 ns/sample | 時間差 | Holm p |
|---|---|---:|---:|---:|---:|
| local | soft-bass | 43.1457 | 42.8996 | -0.570% | 0.2234 |
| local | hard-lead | 35.9003 | 35.7901 | -0.307% | 0.4845 |
| local | auto-drive | 482.6159 | 483.8987 | +0.266% | 0.3271 |
| local | auto-mix | 481.1589 | 482.3248 | +0.242% | 0.04845 |
| inline | soft-bass | 43.3262 | 43.2754 | -0.117% | 1 |
| inline | hard-lead | 35.9013 | 35.9676 | +0.185% | 1 |
| inline | auto-drive | 483.1296 | 484.3197 | +0.246% | 0.3877 |
| inline | auto-mix | 482.5834 | 482.5894 | +0.001% | 1 |

## 再現資料

[ローカル履歴の全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D14-series-followups/assets/distortion-series-followups/local-performance.json)、[inlineの全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D14-series-followups/assets/distortion-series-followups/inline-performance.json)。各JSONにブロック値、平均・標準偏差・中央値・最小・最大、対応差、t値・p値・信頼区間、ソース/バイナリSHAを保存した。

[ローカル履歴の単独差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D14-series-followups/assets/distortion-series-followups/local-candidate.patch)、[inlineの単独差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D14-series-followups/assets/distortion-series-followups/inline-candidate.patch)は`459fa1c`へ適用する。`*-from-27ecc45.patch`は実測前後の固定ソース全体を再現する差分。同じディレクトリに機械語と単体比較ログを保存した。機械語も性能測定に使用した固定バイナリから取得した。
