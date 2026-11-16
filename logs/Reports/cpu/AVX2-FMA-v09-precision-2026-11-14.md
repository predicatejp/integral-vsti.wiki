# V09: AHDSRの同一区間から次の4値を先行計算する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：線形AHDSRではサンプルごとに絶対時刻とランプの除算を行う。現在の線形区間だけを最大4値まとめて計算し、packed f64 divisionを利用できるか調べる。

基準はmain `ba12d024181de0270be8b067b2f3d8b894181ebf`、試作は`8a68056f5c937bb1b233b64f81cc67f14e393c45`。元の`elapsed / sample_rate * 1000`、ランプ、開始値・ピーク値の式と演算順を保つ。elapsedは各位置ごとに`saturating_add(offset)`で作る。残り区間が4sample未満なら有効な値だけを求め、段境界の`refresh_value`は従来式を使う。`refresh_value`の先頭でcacheを失効させ、Note、パラメーター、レート、ピーク変更を反映する。Constantは従来の早期returnを維持する。

本体+54/−22行、公開API・依存・unsafe追加0。Envelopeは136→168byte、32Voice×2 Envelopeでは合計2KiB増える。数式を共通closureに置き、4値が揃う場合を固定長array.map、端の1〜3値を個別計算する。Rust1.99.1/LLVM23.1.1、Linux x86_64、`opt-level=3`、`codegen-units=16`、`+avx2,+fma`で比較した。

![比較数と状態容量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/validation.svg)

14,379,808回の出力・active状態比較でbit差0、絶対RMS/peak差0。対象は44.1/44.1005/96kHzの各段0〜9sample境界、毎sampleのパラメーター/ピーク/レート変更、Note On/Off/Stopと同時通知、不正入力後の復帰、u64時刻飽和近傍、極小時間と最大10秒の境界近傍。浮動小数環境は既定とFTZ/DAZを有効にする既存FloatModeの双方を使った。追加境界では48/192kHzと極端な有限レートも含む。既存単体テスト11件とコンポーネントのClippy全target（warnings拒否）が成功した。

単純なslice prefixのforでは、各値の分岐とscalar除算が4回へ展開された。固定array.mapへの変更後、独立した`codegen-units=1`のASM probeでは`update_sample`内にYMMの`vdivpd`が生成された。音声比較と標準性能binaryは`codegen-units=16`であり、この独立probeの命令を実測binaryの命令と同一視しない。ASMの12個のpacked除算は複数分岐を足した静的な数であり、1回の実行命令数ではない。加算ランプ、逆数乗算、FMAへの式変形を導入しない。

性能は通常の41ケースに加え、別fixtureでAmp/CutoffのAttack・Hold・Decay・Sustain・Releaseを毎sample変更する10ケースを比較する。毎sampleの変更でcacheが繰り返し失効し、先行計算が使われなくなる場合の不利も評価対象とする。追加fixtureは標準41ケースの演奏を変更せず、同じ10ブロック・10ms以上burn-in・5秒cooldown・対応比較の手順で追加10ケースだけを測る。

[条件・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/metadata.json)、[各群の比較数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/measurements.csv)、[候補patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/candidate.patch)、[比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/check.rs)、[比較用の準備](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/prepare.py)、[ASM probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/asm.rs)、[update_sample ASM](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/update_sample.s)、[追加fixture差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/extra-harness.patch)、[追加測定config](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/extra-config.json)。

再現時はmainを`baseline`へ、そのコピーを`effects-envelope-four`へ置きpatchを適用する。同じ親へcheck.rs/prepare.pyを置く。prepare.pyが複製するEnvelopeに追加する`force_clock`は、u64飽和近傍を検査するための試験用入口である。

```sh
python3 prepare.py
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma check.rs -o check
./check > measurements.csv
```

[調査索引](AVX2-FMA-2026-11-14)

性能比較では41ケース中、短縮0・差未検出5・悪化36となった。Padは約14〜16ns、Reverb Mixオートメーションは約18ns増加したため不採用とした。精度を保った4値先読みでも、追加Stateと値の出入りの負担を回収できなかった。

追加のAHDSR連続更新10条件も全て有意に悪化し、時間差は30.45〜47.32nsだった。毎sampleの設定更新で先読みを失効させる場合の不利も確認した。全条件の音声fingerprintは一致した。

実行binaryの再点検（独立probeとの区別）：

| 対象 | codegen-units | 4値の主経路 |
|---|---:|---|
| 独立ASM probe | 1 | packed除算 |
| 標準の実測binary | 16 | 非inlineのarray.map callbackを4回呼出し |

CGU16のV09にもYMM div6命令があるが、これは補充残数1〜3の端数側に限られ、mask storeする。通常の4値補充はcallbackを4回呼ぶ。 独立probeだけを根拠に、実測の4値主経路がSIMD化したと扱うことはできない。[実測binaryの条件・関数集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/actual-codegen.json)、[実測binaryの対象ASM](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v09-precision/actual.asm)。
