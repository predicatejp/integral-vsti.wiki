# Delay：参考資料

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

- Julius O. Smith III, *Physical Audio Signal Processing*, [Delay-Line Interpolation](https://www.dsprelated.com/freebooks/pasp/Delay_Line_Interpolation.html)。線形補間と1次allpassの式、振幅・位相の違い、再帰状態の前提を確認した著者の教科書。
- Jyri Pakarinen, Matti Karjalainen, Vesa Välimäki, Stefan Bilbao (2005), *Energy Behavior in Time-Varying Fractional Delay Filters for Physical Modeling Synthesis of Musical Instruments*, ICASSP, DOI [10.1109/ICASSP.2005.1415631](https://doi.org/10.1109/ICASSP.2005.1415631)。[大学の書誌](https://research.aalto.fi/en/publications/energy-behavior-in-time-varying-fractional-delay-filters-for-phys/)。時変遅延のenergyとaliasingを、固定係数の特性と区別する根拠。
- GRAME, [Faust Libraries — delays.lib](https://faustlibraries.grame.fr/libs/delays/)。Lagrange/Thiranの用途、因果的な最小遅延、時間変更の方法を確認した公式実装ドキュメント。
- V. Välimäki, T. Laakso, J. Mackenzie (1995), [時変allpass fractional delayの過渡除去](https://research.aalto.fi/en/publications/elimination-of-transients-in-time-varying-allpass-fractional-dela/), ICMC, pp.327–334。過去入力を使う状態再構築という設計軸。整数readの移動とは別に整理した。
- Kurt James Werner (2020), [Energy-Preserving Time-Varying Schroeder Allpass Filters](https://www.dafx.de/paper-archive/details.php?id=p5h7W1DOSAVlrIdvigX9yQ), DAFx。係数が動くallpassでの状態エネルギーと、固定伝達関数だけでは分からない性質を確認する一次論文。
- Intel, [Set the FTZ and DAZ Flags](https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/set-the-ftz-and-daz-flags.html)。MXCSRのsubnormal処理の意味を確認した公式説明。DM12で音響差と処理負荷を別々に比較した。

閲覧日：2026-11-05。実験用Rust/Pythonは独立に記述し、文献の図やソースは転載していない。

[方式](Effects-Delay-Methods-2026-11-05) · [比較](Effects-Delay-Comparison-2026-11-05)
