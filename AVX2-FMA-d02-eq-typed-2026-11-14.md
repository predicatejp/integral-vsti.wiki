# EQ設定の既知index換算

改善すべき課題：EQの各パラメーターが既知でも、index配列のループから汎用のcontrol_kind/control_to_plain呼出しが残る。

各fieldの本来のindexをplain_for<const INDEX>へ渡す。周波数・Gain・Qの数式と演算順序を維持し、他のcontrol範囲へ依存しない。

setter内のcontrol_kind call位置6→0、control_to_plain call位置47→40、静的命令1852→1836、stack参照238→220。Gain換算では呼出しを消し、周波数/Qでは既存powfを保つ。

比較対象は固定main `ba12d024181de0270be8b067b2f3d8b894181ebf` のAVX2/FMA有効ビルドと、同じビルド条件の単独変更。標準41ケースの入力とowned配列APIは共通とする。10ブロック内を無作為化し、前後の対応差を検定する計画。

Synth 21・Parameters 17・EQ 3のローカルテストが成功した。静的命令数は関数全体の合計であり、実行命令数や時間短縮を表すものではない。

[ASM集計・テスト](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d02-eq-typed/preflight.json)、[変更差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d02-eq-typed/after.patch)。

[調査の索引](AVX2-FMA-2026-11-14)
