# Voice設定処理の分離

改善すべき課題：FXやEQのみの連続変更でも、同じ大きいsetter内のVoice専用一時値がレジスター・stackを占有している。

Voice設定部分をprivate inline(never)メソッドへ移し、公開のowned配列API、変更mask、保存処理と計算式を維持する。

setterの静的命令数1852→515、stack確保600→136B、stack参照238→49。移動したVoice専用本体は1367命令・504B。FXのみ変更時には後者を呼ばない。追加callがVoice系automationを悪化させる可能性があるため、全41条件で確認する。

比較対象は固定main `ba12d024181de0270be8b067b2f3d8b894181ebf` のAVX2/FMA有効ビルドと、同じビルド条件の単独変更。標準41ケースの入力とowned配列APIは共通とする。10ブロック内を無作為化し、前後の対応差を検定する計画。

Synth 21・Parameters 17・EQ 3のローカルテストが成功した。静的命令数は関数全体の合計であり、実行命令数や時間短縮を表すものではない。

[ASM集計・テスト](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d01-voice-setter-outline/preflight.json)、[変更差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d01-voice-setter-outline/after.patch)。

[調査の索引](AVX2-FMA-2026-11-14)
