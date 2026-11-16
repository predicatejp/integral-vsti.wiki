# D06：基準Cutoff倍率の重複計算を確認

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

判定：静的調査で棄却。Linux・Windowsともコンパイラが既に倍率換算をループ外へ移動していた。

改善すべき課題：同じCutoff設定を各Voiceへ配る際、倍率換算がVoice数だけ繰り返されるかを調べる。

静的調査で棄却。Linux・Windowsともコンパイラが既に倍率換算をループ外へ移動していた。

ソースではVoice::set_filterがcentから倍率へ変換するが、最適化後は同じ倍率を設定配送ループに入る前に1回だけ計算する。Linuxではexp2呼出し0x2f731db、Voiceループ0x2f73220、Windowsではexp2呼出し0x140003516がループ前にある。したがって、この責務を親へ移すだけでは実行時の重複計算は減らない。追加APIを作らず、比較測定も行わない。

[検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d06-cutoff-ratio/preflight.json)。

[調査の索引](AVX2-FMA-2026-11-14)
