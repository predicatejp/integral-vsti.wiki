# AFX23: Filterの左右積分器をSIMD lane順に保持する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：左右の積分器を別のscalar状態から読み、SSE2へpackし、更新後にscatterする処理を省く。

AFX22の共用係数cacheに加え、Filterが2つのStereoSvfStageを所有する。各Stageは`[[s1_left, s1_right], [s2_left, s2_right]]`の状態を保持し、左右の連続した2要素を直接load/storeする。単体Svfはscalar Stageとcacheを所有する。State自身には処理メソッドを置かず、各所有コンポーネントが処理する。式と演算順は既存SSE2のままで、FMAを導入しない。

比較基準はmain `ba12d024181de0270be8b067b2f3d8b894181ebf`、cache集約のみはAFX22 `87690ea88e58d329c2a3953877d6601977f4da81`、試作はAFX23 `2466db120d7dd0ba38b7ff51d82af57c1d46898e`。mainとの差分は+107/−53行（既存テストの内部state参照調整を含む）、依存関係の追加0。

Rust 1.99.1 / LLVM 23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`target-feature=+avx2,+fma`。FTZ/DAZを有効化。

44.1/48/96kHz、6応答、1kHz/Q=.707・20kHz/Q10・29sampleごとの20Hz/Q=.5と20kHz/Q10切替・連続掃引・タイプ切替/不正入力/reset、振幅.25/1/100000の270実行を比較した。タイプ混在パターンは同設定を6回繰り返す。16,929,000ステレオframeについて、main対AFX23とAFX22対AFX23の双方がbit一致し、絶対RMS/peak差は0。

単体Svfも45実行・2,821,500sampleのlow/band/high全出力がmainとbit一致。単体テスト10件合格。通常Filterだけを利用する小さいprivate module構成のlint probeでも、main/AFX22/AFX23すべて警告0。

Miri（nightly-2026-10-18、`+avx2,+fma`、`-Zmiri-no-extra-rounding-error`）でも、左右別信号・片側f64::MAX・NaN・タイプ/レート切替/resetを含む128sampleを比較し、1テスト合格。メモリ違反はなく、mainとbit一致した。[Miri検証ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/miri-check.rs)・[実行条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/miri-metadata.json)。

![状態容量と静的命令数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/structure.svg)

Filter容量はmain256B→AFX22/AFX23 112B、単体Svfは64Bを維持する。cgu1の静的Filter命令数は360→360→347、分岐命令は55→55→58。単体Svfは157命令を維持する。静的命令数は実測処理時間とは区別し、速度の採否は標準41ケースの対応ブロック測定で判断する。

[Filter全ケースCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/measurements.csv)、[単体Svf CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/svf-measurements.csv)、[構成・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/metadata.json)、[AFX23 patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/candidate.patch)、[AFX22 patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/compact.patch)。

再現時はmainを`baseline`へ、そのコピーを`effects-filter-compact`と`effects-filter-stereo`へ置き、各patchを適用する。同じ親へ[3者比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/filter-stereo-audio.rs)、[単体Svf比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/filter-stereo-svf.rs)、[asm probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/filter-stereo-asm.rs)、[lint probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-precision/filter-compact-lint.rs)を配置する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma filter-stereo-audio.rs -o check
./check > measurements.csv
rustc --edition=2024 -C opt-level=3 -C codegen-units=1 -C target-feature=+avx2,+fma --crate-type lib --emit=asm filter-stereo-asm.rs
```

全41ケースの速度比較では2短縮・15差未検出・24悪化となり、不採用。Saw Chords約+16ns、Slow Pad約+12.8ns、auto Pan約+24.5ns。実際のVoice関数を確認すると、未使用段の`flatten()`走査がscalar iteratorとして残っていた。stack確保/参照の増大は認められなかった。[原因の命令比較とAFX24](AVX2-FMA-afx24-precision-2026-11-14)に抜粋を示す。

[調査の索引](AVX2-FMA-2026-11-14)
