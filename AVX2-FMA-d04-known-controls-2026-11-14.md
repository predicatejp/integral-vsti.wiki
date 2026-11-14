# Synthの既知パラメーター換算を特殊化する

改善すべき課題：Master Volume/Cutoff Amount/Resonance/Pitch等のindexが既知でも、汎用の換算関数へのcallが残る。

固定index27箇所を既存plain_for<const INDEX>へ置換する。非定数indexのループは従来の換算を維持する。各fieldの本来のindexを使い、数式と演算順を保つ。

D02のEQ配列ループとは独立の案で、重複はMid Qの1行だけ。State、公開API、標準41ケースのハーネスは共通。

比較対象は固定main `ba12d024181de0270be8b067b2f3d8b894181ebf` のAVX2/FMA有効ビルドと、同じビルド条件の単独変更。10ブロック内を無作為化し、前後の対応差を検定する計画。

Synth 21・Parameters 17・EQ 3のローカルテストが成功した。静的命令数は関数全体の合計であり、実行命令数や時間短縮を表すものではない。

[ASM集計・テスト](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d04-known-controls/preflight.json)、[変更差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d04-known-controls/after.patch)。

[調査の索引](AVX2-FMA-2026-11-14)
