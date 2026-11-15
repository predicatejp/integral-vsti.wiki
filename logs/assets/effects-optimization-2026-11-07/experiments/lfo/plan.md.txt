# Chorus / Flanger / Phaser の追加最適化

基準は各effectの既存draft実装。通常音声は参照RMS比−80 dB以下、最大絶対差も記録する。Bypass・無音・切替・履歴初期化は契約として分けて検証する。

## 候補

| ID | 対象 | 仮説 | 判定の中心 |
| --- | --- | --- | --- |
| F01 | Flanger | 仮の入力書込みを削除し、帰還込みの値だけを書けばストアと境界検査を減らせる | 最小遅延・reset・保存状態の同値性 |
| C01/F02 | Chorus/Flanger | 有効範囲内の小さな整数へキャストするとusize飽和変換の費用を減らせる | キャスト位置のasm、実サンプル処理、全設定範囲 |
| C02/F03 | Chorus/Flanger | 2つの隣接読み出しで初期化判定をまとめれば定常時の比較を減らせる | reset直後/整数境界、通常CPU |
| P01 | Phaser | 左右のラティス演算を明示し、係数更新を分離すればSIMD化やインライン化が改善する | asm・固定/時変応答・CPU |
| P02 | Phaser | 係数設計の共通逆数を利用して除算を1回へまとめる | 相対RMS/最大誤差、coef更新のCPU |
| L01 | 3種類 | Rate<=5Hz、Fs>=44.1kHzの小角sinを3次式にするとRate automation時の呼出し費用を減らせる | 1h LFO半径/位相、Rate変化、音声誤差 |
| I01 | 3種類 | process_sample等への限定したinline指定で呼出し/alias費用を減らせる | スクリーニングと最終Synth測定 |

## 実験手順

1. 独立の一時Rust harnessから変更前と候補を同じ入力で実行。固定設定・Rate/Time/Depth/Center/Feedback/Mix automation、On/Off・reset、44.1/48/96/192kHzを比較する。
2. 直接DSPスクリーニングはCPU8、10 shuffled blocks、各job 50ms以上burn-in、4秒相当以上のサンプル生成、block間3秒。seedと全順序・全測定値を保存する。これは候補選別用で、最終採否は親の統一Synth試験で行う。
3. 有望な組合せを製品側へ反映後、Rustテスト・fmt/clippyを実行。音声一致を再検証する。
4. 採否と理由を候補ごとにMarkdown/JSONへ保存する。製品へ一時harnessを含めない。

## 追加の単独候補

- Chorus左右LFO更新を読み出しループの後へまとめ、コンパイラの2要素SIMD化を促す。
- Chorus/Flangerの履歴をf32へ狭める案は、数値差と実測速度を分離して比較する。
- Phaserの周波数換算係数π/Fsを準備時に保持し、毎回の除算を省く。
- Phaser Centerの正規化換算をpowfからexp2へ置き換える。係数設計用tan/exp2の有理近似も独立に比較する。
- 符号付き32bit整数で遅延位置を保持し、fraction計算の整数→実数変換も同じ型から行う。
- Rate更新の小角sin・sqrt・逆sqrtを次数を限定した式へ置き換える。保存状態はf64を保ち、1時間の位相・半径を比較する。
- Phaserの補間端点の厳密な補正を区間先頭へ移し、各サンプル末尾の条件分岐を省く。音声に用いる係数はビット一致を確認する。
