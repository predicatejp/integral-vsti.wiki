# Delay：参考資料

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

- Julius O. Smith III, *Physical Audio Signal Processing*, [Delay-Line Interpolation](https://www.dsprelated.com/freebooks/pasp/Delay_Line_Interpolation.html)。線形補間と1次allpassの式、振幅・位相の違い、再帰状態の前提を確認した著者の教科書。
- Jyri Pakarinen, Matti Karjalainen, Vesa Välimäki, Stefan Bilbao (2005), *Energy Behavior in Time-Varying Fractional Delay Filters for Physical Modeling Synthesis of Musical Instruments*, ICASSP, DOI [10.1109/ICASSP.2005.1415631](https://doi.org/10.1109/ICASSP.2005.1415631)。[大学の書誌](https://research.aalto.fi/en/publications/energy-behavior-in-time-varying-fractional-delay-filters-for-phys/)。時変遅延のenergyとaliasingを、固定係数の特性と区別する根拠。
- GRAME, [Faust Libraries — delays.lib](https://faustlibraries.grame.fr/libs/delays/)。Lagrange/Thiranの用途、因果的な最小遅延、時間変更の方法を確認した公式実装ドキュメント。

閲覧日：2026-11-05。実験用Rust/Pythonは独立に記述し、文献の図やソースは転載していない。

[方式](Effects-Delay-Methods-2026-11-05) · [比較](Effects-Delay-Comparison-2026-11-05)
