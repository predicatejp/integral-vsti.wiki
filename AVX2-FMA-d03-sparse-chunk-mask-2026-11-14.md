# 全同値chunkのbit圧縮を省く

改善すべき課題：全134値から毎回maskを作る際、同値の16値chunkにも並替え・pack・movemaskが実行される。

A04の4lane比較結果をORしてvtestし、全同値chunkでは圧縮処理を省く。追加Stateはなく、NaNは変更・±0は同値とする。

毎sample単一変更なら8chunk中7個で圧縮を省ける。分岐・ORの追加により多項目変更では費用が増える可能性があるため、実速度を測る。

比較対象は固定main `ba12d024181de0270be8b067b2f3d8b894181ebf` のAVX2/FMA有効ビルドと、同じビルド条件の単独変更。10ブロック内を無作為化し、前後の対応差を検定する計画。

Synth 21・Parameters 17・EQ 3のローカルテストが成功した。静的命令数は関数全体の合計であり、実行命令数や時間短縮を表すものではない。

[ASM集計・テスト](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d03-sparse-chunk-mask/preflight.json)、[変更差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d03-sparse-chunk-mask/after.patch)。

[調査の索引](AVX2-FMA-2026-11-14)
