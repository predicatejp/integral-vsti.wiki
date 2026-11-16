# AFX7: Reverbのcursor集約更新の精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：8本の書込後に独立したcursor更新をまとめ、AVX2整数演算を生成する。

基準main `ba12d024181de0270be8b067b2f3d8b894181ebf` → 試作 `dad623196199f54e7162ad20cfd417189f1d1745`。
Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化する。絶対波形差のRMSを−80dBFS（1e−4）と比較し、f64/f32とpeakを区別する。

72条件、6,841,800ステレオframe、bit不一致0、最大絶対差0。
44.1/48/96/192kHz、prepare/reset/不正prepare後の履歴と設定変更を含む。
Size0.5/1/2、Damping500/6000/20000Hz、Decay0.1/10秒。prepare上限とその超過時の状態保持も別途照合した。


![検証結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx7-precision/precision.svg)

既存の対象コンポーネント単体テスト4件が合格。

静的asm probeは`codegen-units=1`で生成し、命令数は性能測定とは区別する。`process_sample`本体の機械命令を、数字を含むmnemonicまで集計した。
基準 323 → 試作 294 命令。

[全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx7-precision/measurements.csv)、[構成・source/binary hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx7-precision/metadata.json)、[変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx7-precision/candidate.patch)、[比較用Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx7-precision/reverb-cursor-audio.rs)。

再現する場合は基準commitを`baseline`へcheckoutし、そのコピーを`effects-reverb-cursor`へ置いてpatchを適用する。比較用ソースを両ディレクトリと同じ親へ保存し、次で実行する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma reverb-cursor-audio.rs -o check
./check > measurements.csv
```

[調査の索引](AVX2-FMA-2026-11-14)
