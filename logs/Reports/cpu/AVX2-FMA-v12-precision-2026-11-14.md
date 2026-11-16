# V12: 既存PM系列でAHDSRを区間単位に生成する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：位相変調の定常系列は既に最大32sampleの音量・Cutoff配列を用意するが、各Envelopeを1sampleずつ生成・更新していた。同じ段の時刻式を4値ずつ計算し、時計や境界の管理を区間ごとにまとめる。

基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`、試作は`426cc0fc07704f529d9c534b2fbc705966e477b8`。Envelopeの新しい`generate_samples`は、現在値を従来`generate_sample`で出し、同じ線形区間の残りを元の絶対時刻式で計算する。最後の時刻・remaining・現在値を同期して従来`update_sample`へ戻す。段境界をまたいで予測せず、Constantはfillを使う。単sampleと系列で時刻式を同じprivate helperへまとめ、加算ランプ・逆数・FMAの式変形は行わない。

Voiceでは既存のPM系列に限ってこの入口を使う。通常の非PM系列は従来の経路を保つ。追加State・確保・unsafe・依存は0、Envelopeは136byteのまま。本体+63/−12行、系列と単sampleの回帰テスト+53行。

![比較数と状態容量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/validation.svg)

既定の浮動環境とFTZ/DAZの双方で15,156,550回の値・active状態比較がbit一致し、絶対RMS/peak差0。0〜33sampleの各段、長さ0/1/2/3/4/7/8/15/31/32/33/64の系列、Note On/Off/Stop・設定・レート・ピーク変更、不正設定からの復帰、u64時刻飽和、極小時間と最大10秒の境界近傍を含む。比較後の次sampleも検査して最終状態の一致を確かめた。Voiceの系列／単sample一致を含む168テストが成功した。

可変長forのみの準備版はscalar除算のままだった。4値をarray.mapのcallbackへ渡さず、同じprivate helperへの4つの式として明示する。as_chunks_mutで固定4要素配列を取得して直接代入する。独立CGU1のASM probeではYMMのvdivpdを生成する。動作中のcacheを持たず、パラメーター変更後の先読みの破棄は不要となる。標準41ケースの速度比較と最終判断を下記へまとめる。

[実行条件・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/metadata.json)、[群別の比較数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/measurements.csv)、[候補patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/candidate.patch)、[比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/check.rs)、[準備スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/prepare.py)、[ASM probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/asm.rs)、[系列入口のASM](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/generate_samples.s)。

再現時はmainを`baseline`、候補を`effects-envelope-series-explicit`へ置き、比較ソースとprepare.pyを同じ親へ置く。試験用force_clockはコピーしたモジュールにだけ追加する。

```sh
python3 prepare.py
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma check.rs -o check
./check > measurements.csv
```

[調査索引](AVX2-FMA-2026-11-14)

実測と同じCGU16の標準binaryでも、4値の主経路がYMMのpacked除算となり、array.mapのcallback呼出しは0になった。系列入口全体は549命令・2719byte、packed divの静的合計は10（複数の段・経路の合計）。通常update_sampleはmainと同じ65命令・309byteで追加call0、通常Voiceの単sample/系列の命令数・関数サイズ・stack確保もmainと同じだった。V10/V11の独立CGU1だけの結果とは区別して、実際に計時するbinaryで成立を確かめた。[CGU16の条件・関数集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/actual-codegen.json)、[実測binaryの系列ASM](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/actual.asm)。

main+AVX2/FMAに対する標準41ケースの対応比較は3改善・38差未検出・悪化0。PhaseModBell−3.570ns、PingpongKeys−3.954ns、AutoDrive−2.874nsだった。既存の最適化と組み合わせたC12の比較結果も下記へまとめる。

## 統合比較と最終判断

V12単独のPM短縮は確認できたが、C12統合ではLinuxが1改善・39差未検出・1悪化、Windowsが2改善・29差未検出・10悪化だった。LinuxのThreeOscKeysは+1.219ns、WindowsのTrianglePluckは+5.695ns。追加系列処理は採用せず、最終版はFilter状態整理とLinuxだけのEnvelope更新inline指定へ絞った。

| 候補 | 基準 | OS | 改善 | 差未検出 | 悪化 |
|---|---|---|---:|---:|---:|
| [V12](AVX2-FMA-v12-envelope-series-explicit-2026-11-14) | main + AVX2/FMA | Linux | 3 | 38 | 0 |
| [C12](AVX2-FMA-c12-2026-11-14) | C11 | Linux | 1 | 39 | 1 |
| [C12](AVX2-FMA-c12-windows-2026-11-14) | C11 | Windows | 2 | 29 | 10 |
| [C12](AVX2-FMA-c12-main-2026-11-14) | main | Linux | 38 | 3 | 0 |
| [C13](AVX2-FMA-c13-windows-main-2026-11-14) | main | Windows | 32 | 9 | 0 |

C13ではupdate_sampleのinline属性だけをWindowsから外した。Windowsのmain比較は32改善・9差未検出・悪化0、最大平均242.058nsである。C13を速度悪化とは評価しない。C12のLinux対C11で1改善・1悪化、Windows対C11で10悪化となり、系列処理の追加規模に対する効果が限られたため、簡潔な最終構成へは採用しない。Linuxの実測用CGU16 binaryはC12と完全byte一致し、両OSを分離した条件が確かめられた。

[統合比較の集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/integration-summary.json)、[Linuxのbinary一致記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-precision/linux-binary-equivalence.json)。
