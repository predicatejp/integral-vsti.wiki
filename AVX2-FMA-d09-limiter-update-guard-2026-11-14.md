# D09：Limiter Enableの同値更新を省く

改善すべき課題：Limiter以外のオートメーションでも、Enableの数値比較と同じboolの書込みが毎sample発生している。

単独比較で効果を判定する。効果未検出ならguardは追加しない。

既存の数値変更maskでLimiter Enableを確認し、その値が変更されたときだけset_enabledを呼ぶ。本体の差分はguard2行（+3/−1行）。初期値はfalseでGUI初期値と一致し、prepare/resetはenabledを保持する。新しい状態は追加しない。

D08の既知候補mask版に対し、同じハーネス・AVX2/FMA設定で標準41ケース・10ブロックを比較する。既存のSynth/Limiterテストでレート変更、リセット、無関係設定変更、Limiter切替と遅延を検証した。

[検証記録](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d09-limiter-update-guard/preflight.json)、[実装差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d09-limiter-update-guard/after.patch)。

[調査の索引](AVX2-FMA-2026-11-14)
