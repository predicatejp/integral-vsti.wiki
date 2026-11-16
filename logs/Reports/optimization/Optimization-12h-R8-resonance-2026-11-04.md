# R8: Resonance単独変更時のCutoff換算を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

Resonanceだけをオートメーションした場合も、Filterの設定配送でCutoffの2^(cent/1200)を再計算していた。Qだけを配送するメソッドへ分け、CutoffとFilterTypeが変わらない場合の換算と書込みを省く。本体は11行追加・2行削除。

## 条件と結果

基準27ecc45と候補f58cf78を比較。48 kHz、256サンプル、4秒分生成、10ブロック、準備音声2秒、burn-in最低10 msかつ1シナリオ完走、ブロック間5秒。seed=120408で変更前後・5ケースの順序を無作為化した。対応のある両側t検定、Holm補正α=0.05。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。

Resonanceの連続変更は3.07%有意に短縮し、他の4ケースは差を検出しなかった。標準19ケース×3レート×6秒の57比較は全出力が完全一致した。統合候補へ追加する。

[[logs/assets/optimization-12h-2026-11-04/R8-resonance/performance.png|alt=Q単独更新の処理時間と対応差]]

時間単位はns/frame。95%信頼区間はケース単位。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 37.086 ± 0.185 | 37.079 ± 0.181 | -0.007 ± 0.183 | -0.138 … 0.123 | -0.1243 (9) | 0.9038 | 0.9266 | True |
| slow-pad | 10 | 468.864 ± 6.140 | 466.241 ± 1.523 | -2.623 ± 7.208 | -7.779 … 2.534 | -1.151 (9) | 0.2795 | 0.9266 | True |
| auto-cutoff | 10 | 380.152 ± 2.537 | 385.662 ± 16.164 | 5.510 ± 16.308 | -6.156 … 17.176 | 1.068 (9) | 0.3131 | 0.9266 | True |
| auto-resonance | 10 | 420.379 ± 2.029 | 407.467 ± 5.232 | -12.911 ± 5.441 | -16.803 … -9.019 | -7.504 (9) | 3.677e-05 | 0.0001838 | True |
| auto-drive | 10 | 605.405 ± 5.146 | 603.121 ± 1.421 | -2.284 ± 5.631 | -6.312 … 1.744 | -1.283 (9) | 0.2316 | 0.9266 | True |

## 再現資料

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R8-resonance/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R8-resonance/statistics.md.txt)
- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R8-resonance/candidate.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R8-resonance/audio/audio.json)
