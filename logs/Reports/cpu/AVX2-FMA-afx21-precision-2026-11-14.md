# AFX21: Chorusの有効tap判定集約の検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：履歴が有効な通常のChorus処理でtap別判定を省く。

左右2tapずつについてwhole+1<validを先にまとめて調べる。有効な場合だけtapごとの未初期化判定を省き、その他は元の読み出しへ戻る。valid==buffer.len()だけで省略すると、LFOの振幅誤差や範囲外設定時のtapを保証できないため、この条件は使用しない。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `b4898ca603e078078ee6f2bd8694e6f9ada4d241`。Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化。

44.1/48/96/192kHz、Depth0/2/10ms、Detune−.1/0/.1、Feedback−.95/0/.95。Time/Depth/Rate/Mixの変更、reset、不正prepare後の履歴、入力0/−0も含む。

108実行、10,262,700ステレオframe、bit不一致0、絶対RMS/peak差0。単体テスト4件合格。

![レート別比較量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx21-precision/precision.svg)

性能比較では全41ケース中1短縮40差未検出。対象のChorus Pad・AutoChorus・Flangerはいずれも有意短縮を検出せず、追加コードに見合う改善根拠がないため採用しない。

全tap有効時の直線経路はcgu1静的命令数119→103。fallbackとpanicを含む関数全体は122→188命令へ増える。追加State・unsafe・依存関係は0。

静的命令数は1つのasm probeの比較であり、標準41ケースの処理時間とは区別する。速度の採否は標準41ケースの対応ブロック測定によって判断する。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx21-precision/measurements.csv)、[構成・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx21-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx21-precision/candidate.patch)、[比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx21-precision/chorus-warmup-audio.rs)、[asm probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx21-precision/chorus-warmup-asm.rs)。

再現時は基準commitを`baseline`へ、そのコピーを`effects-chorus-warmup`へ置いてpatchを適用する。両ディレクトリと同じ親へ比較用ソースを配置する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma chorus-warmup-audio.rs -o check
./check > measurements.csv
rustc --edition=2024 -C opt-level=3 -C codegen-units=1 -C target-feature=+avx2,+fma --crate-type lib --emit=asm chorus-warmup-asm.rs
```

[調査の索引](AVX2-FMA-2026-11-14)
