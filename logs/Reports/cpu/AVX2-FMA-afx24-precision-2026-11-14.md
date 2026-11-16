# AFX24: 固定長の積分器更新からflattenの反復を除く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：AFX23のSoA状態で、未使用の二段目を0へ戻す`iter_mut().flatten()`が、実際のVoice生成関数ではscalar iteratorの状態機械として残った。二段とも使用する場合にも毎sampleで4値を読み、そのまま書き戻していた。

同じ二次元配列を固定長の二重`for`で走査する。状態配置・係数・演算順はAFX23と同じ。main `ba12d024181de0270be8b067b2f3d8b894181ebf`に対する試作は`2d0f9ceaefc296a2ef55ac1e7c91049f7269ccd6`、本体と既存テスト参照調整の合計+107/−51行、AFX23との差は+4/−2行。依存関係追加0。

44.1/48/96kHz・各6応答・5設定系列・振幅.25/1/100000の270実行、16,929,000ステレオframeでmain/AFX23双方とbit一致し、絶対RMS/peak差0。単体テスト10件成功。CSVの`compact_bit_mismatches`列は、この試験ではAFX23との比較を表す。

![実際のVoice内のmask領域](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/mask.svg)

独立Filterだけのprobeと区別し、性能計測と同じ標準harness・Rust1.99.1/LLVM23.1.1・`opt-level=3`・`panic=abort`・`codegen-units=16`・`+avx2,+fma`で生成した実際のVoice::generate_sampleを確認した。AFX24のmask領域は`test; jne`で二段使用時を通過し、一段時だけ`vxorpd; vmovupd ymm`の1回の32byte書込みとなる。反復・自己書戻しは消えた。

AFX22→AFX23の関数全体では、sample本体は1640→1616命令、stack確保168→168byte、stack参照命令115→115だった。系列側のstackは392→280byteへ減っており、spill増大を原因とする根拠はない。総静的命令数は減っても、毎sampleに通る特定領域の無用な反復が増えることを示す事例である。性能の合否は標準suiteの対応比較に従う。

[実行条件・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/metadata.json)、[音声全ケース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/measurements.csv)、[AFX24 patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/candidate.patch)、[AFX23 patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/afx23.patch)、[比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/check.rs)、[AFX22領域asm](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/afx22-mask.asm)、[AFX23領域asm](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/afx23-mask.asm)、[AFX24領域asm](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/afx24-mask.asm)、[図の数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-precision/instructions.csv)。

再現時はmainを`baseline`へ、コピーを`effects-filter-stereo`と`effects-filter-stereo-fixed`へ置き、それぞれAFX23/AFX24 patchを適用する。同じ親にcheck.rsを置いて実行する。

```sh
rustc --edition=2024 -C opt-level=3 -C codegen-units=16 -C target-feature=+avx2,+fma check.rs -o check
./check > measurements.csv
```

[AFX23の精度・状態容量](AVX2-FMA-afx23-precision-2026-11-14)・[調査索引](AVX2-FMA-2026-11-14)

実装規模の再点検では、単体1ch積分器、左右2ch積分器、共有係数cacheの3つの内部コンポーネントがそれぞれ実処理とStateを持つ。単体Svfは入力検証と無音判定を担当し、転送だけのラッパーにはしない。1ch/2chの数式は従来から別々の実装であり、今回の分離で数式を追加複製していない。公開APIと確保数は変えず、Filterの保持容量は256→112byte、32Voiceでは4.5KiB減る。

単独の標準41ケース比較は25短縮・16差未検出・悪化0。C03へ重ねたC09では10短縮・29差未検出・2悪化となり、SlowPad−2.17ns、ThreeOsc−3.82ns、ChainPad−2.78nsに対しPitchBend+0.725ns、DelayFeedback+0.948nsだった。単体の利益を統合版へそのまま当てはめず、最終比較で採否を判断する。

最終統合版は公開作業treeのcommit `9877edc`へ取り込まれた（C09と同じDSP）。mainに対する全41ケースの比較はLinuxで38短縮・3差未検出・悪化0、Windowsで34短縮・7差未検出・悪化0となり採用した。これは複数の変更を含む統合版全体の比較であり、AFX24単独の改善率としては扱わない。
