# D12：変更maskの参照渡し

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

判定：対象の配送コードが変わらず、静的に棄却。

改善すべき課題：設定適用時の24B maskコピーを、内部関数の参照受けで除けるか確認する。

D10からprivate apply_parametersのmaskだけを参照受けに変更した。7行の型・借用を変更し、Stateは追加しない。49テストを通過した。対象callerの命令数・stack・mask配送列は元のままで、狙ったコピー削減は起きなかった。全.textのハッシュは異なるため、バイナリ全体の同一性を主張するものではない。性能測定は行わず、目的を達成できない案として棄却する。

[静的検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d12-confirmed-borrowed-mask/preflight.json)、[変更差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d12-confirmed-borrowed-mask/after.patch)。

[調査の索引](AVX2-FMA-2026-11-14)
