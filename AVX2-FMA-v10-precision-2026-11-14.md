# V10: 既存PM系列でAHDSRを区間単位に生成する

改善すべき課題：位相変調の定常系列は既に最大32sampleの音量・Cutoff配列を用意するが、各Envelopeを1sampleずつ生成・更新していた。同じ段の時刻式を4値ずつ計算し、時計や境界の管理を区間ごとにまとめる。

基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`、試作は`d19bfeb3c2f464bc54697f3e8f4e5bd0445eb9da`。Envelopeの新しい`generate_samples`は、現在値を従来`generate_sample`で出し、同じ線形区間の残りを元の絶対時刻式で計算する。最後の時刻・remaining・現在値を同期して従来`update_sample`へ戻す。段境界をまたいで予測せず、Constantはfillを使う。単sampleと系列で時刻式を同じprivate helperへまとめ、加算ランプ・逆数・FMAの式変形は行わない。

Voiceでは既存のPM系列に限ってこの入口を使う。通常の非PM系列は従来の経路を保つ。追加State・確保・unsafe・依存は0、Envelopeは136byteのまま。本体+60/−12行、系列と単sampleの回帰テスト+53行。

![比較数と状態容量](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/v10-precision/validation.svg)

既定の浮動環境とFTZ/DAZの双方で15,156,550回の値・active状態比較がbit一致し、絶対RMS/peak差0。0〜33sampleの各段、長さ0/1/2/3/4/7/8/15/31/32/33/64の系列、Note On/Off/Stop・設定・レート・ピーク変更、不正設定からの復帰、u64時刻飽和、極小時間と最大10秒の境界近傍を含む。比較後の次sampleも検査して最終状態の一致を確かめた。Voiceの系列／単sample一致を含む168テストが成功した。

可変長forのみの準備版はscalar除算のままだった。4値の固定array.mapと端数処理にすると、同じ絶対時刻式でYMMの`vdivpd`が生成された。動作中のcacheを持たず、パラメーター変更後の先読みの破棄は不要となる。速度は標準41ケースで別途判定する。

[実行条件・hash](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/v10-precision/metadata.json)、[群別の比較数](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/v10-precision/measurements.csv)、[候補patch](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/v10-precision/candidate.patch)、[比較ソース](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/v10-precision/check.rs)、[準備スクリプト](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/v10-precision/prepare.py)、[ASM probe](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/v10-precision/asm.rs)、[系列入口のASM](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/v10-precision/generate_samples.s)。

再現時はmainを`baseline`、候補を`effects-envelope-series`へ置き、比較ソースとprepare.pyを同じ親へ置く。試験用force_clockはコピーしたモジュールにだけ追加する。

```sh
python3 prepare.py
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma check.rs -o check
./check > measurements.csv
```

[調査索引](AVX2-FMA-2026-11-14)
