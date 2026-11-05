# Dynamics: 3秒burn-inによる確認測定

[調査索引](https://github.com/predicatejp/sample-vsti/wiki/Effects-2026-11-05) / [Compressor](https://github.com/predicatejp/sample-vsti/wiki/Effects-Compressor-2026-11-05) / [Limiter](https://github.com/predicatejp/sample-vsti/wiki/Effects-Limiter-2026-11-05)

初回探索の10ms以上のburn-inを、実時間3秒以上へ延ばした別の確認実験で比較した。方式・入力・設定・比較組・実行ファイルを固定し、順序だけ新しいseedで無作為化した。初回と確認を混ぜて平均せず、各実験の対応差と検定を別々に保存する。

## 事前登録

DynamicsではDX01/03/04/05/06/07の6族を、結果を見て追加・除外しない方針で登録した。DX02のInput Gainの異なる条件は、設定を揃えたDX07へ置き換えている。全体の[固定登録](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/confirmation/registration.json)と[共通規約](Effects-Protocol-2026-11-05)に条件を保存した。

各族10block、block間5秒、CPU0、準備2秒＋測定4秒分、caseごとのburn-in3秒以上かつ1周以上。全caseをblock内でshuffleし、block対応の両側t検定と、登録比較族内のHolm補正を使う。

現在掲載する完了族: DX01。

## 初回との対応

[[assets/effects-2026-11-05/dynamics/results/confirmation/effect-replication.png|alt=比較効果量の対応]]

各点は同じ族の1つの登録比較で、横軸は初回、縦軸は3秒確認のcandidate/reference平均比。対角線に近いほど観測した効果量が近い。これは異なる実験の要約値を図示したもので、初回と確認の各試行を新たなペアとして検定した図ではない。

| 族 | 条件数 | 比較数 | seed | 初回Holm有意 | 確認Holm有意 | 判定が変化 | 平均差の符号が変化 |
|---|---:|---:|---:|---:|---:|---:|---:|
| DX01 | 39 | 42 | 202611056118 | 42 | 42 | 0 | 0 |

「有意」は短縮・増加の両方を含む。判定の変化がなくても効果量が完全に一致するという意味ではない。差を検出しないことも同等性の証明とはしない。

## 変化した比較

| 族・比較 | 初回差 ns/frame | 確認差 ns/frame | 確認差95%CI | 初回Holm p | 確認Holm p |
|---|---:|---:|---|---:|---:|
| 掲載した比較では判定・平均差符号の変化なし | — | — | — | — | — |

## 再現資料

[初回・確認の全統計を対応付けたJSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/dynamics/results/confirmation/comparison-summary.json)、[図と本文の生成](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/dynamics/confirmation_summary.py)、[完了後監査コード](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/audit_confirmations.py)。

- DX01: [3秒確認の全試行](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/confirmation/DX01-performance.json)、[事前plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/common/confirmation/DX01-plan.json)、[初回結果](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/dynamics/results/DX01-performance.json)
