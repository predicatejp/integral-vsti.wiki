# D07：設定配列の引数コピーを除く

改善すべき課題：オートメーション中に毎sample発生する、134値・1072Bの引数用コピーを除く。

8短縮・33差未検出・悪化0。統合候補。

Synthesizerの内部Rust APIを配列の値渡しから参照渡しへ変更し、製品のVST3配送と標準ハーネスの両方を同じ方法で呼ぶ。設定の所有、実差分判定、保存方法は同じ。標準ハーネスの変更は2か所の参照渡しのみで、音色・ノート・変更時刻・生成サンプル数は同一。

生成ASMではPlayback::generate_samplesの1072B memcpyが1回から0回へ減り、stackは1272Bから712Bへ縮小した。Synth 21・Parameters 17・Effects 10の48テストを通過。

固定mainのAVX2/FMA版と単独変更を標準41ケース・10ブロックで比較し、8短縮・33差未検出・悪化0。主要な平均差はauto Cutoff −6.85ns、Resonance −7.91ns、Mix −4.79ns、Width −4.90ns、Mod −7.52ns、Delay Feedback −3.69ns、Phaser −6.04ns、Compressor −5.21ns。

[検証記録](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d07-borrowed-parameters/preflight.json)、[実装差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d07-borrowed-parameters/after.patch)。

[調査の索引](AVX2-FMA-2026-11-14)
