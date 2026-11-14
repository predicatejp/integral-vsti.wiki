# 開始済みFXの同じ末尾設定を省く

改善すべき課題：開始済みのReverb/Chorus等の設定だけを変えた場合にも、末尾で同じkind/DistortionParametersを渡して再代入・初期化判定している。

kind変更、Distortion設定変更、または開始前の場合だけ既存の末尾setterを呼ぶ。開始前のresetと種類変更時の初期化を維持し、各FX設定の更新順序も保つ。差分は+4/−1行、追加Stateなし。

比較対象は固定main `ba12d024181de0270be8b067b2f3d8b894181ebf` のAVX2/FMA有効ビルドと、同じビルド条件の単独変更。標準41ケース、10ブロック、ケース・前後の順序を無作為化して測る。

Effects 10・Synth 21のローカルテストを通過。独立履歴、3サンプル遅延、0/短いブロック、スロット交換、種類・Clipper・テンポ・Mixの変更を検証する。

[ASM集計・テスト](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d05-slot-update-guard/preflight.json)、[変更差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d05-slot-update-guard/after.patch)。

生成ASMでは、開始済みでkind/Distortion設定が不変の場合、Gain・Mix・Clipper・padding・kindの6個のstoreとkind再比較を飛ばす。関数全体の静的命令は1633→1641、分岐168→174、stack200→216Bであり、経路の削減と追加guard費を実測で比較する。

[調査の索引](AVX2-FMA-2026-11-14)
