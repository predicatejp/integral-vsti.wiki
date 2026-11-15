# EQ参考資料

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [EQ](Effects-EQ-2026-11-05)

[EQ索引](Effects-EQ-2026-11-05) · [方式](Effects-EQ-Methods-2026-11-05)

| 一次資料 | 本調査で確認する点 |
|---|---|
| Robert Bristow-Johnson, [Audio EQ Cookbook](https://www.w3.org/TR/audio-eq-cookbook/), W3C Working Group Note, 2021 | Bell・棚型の係数、Qと帯域幅と棚傾斜の区別。W3CのNoteでありRecommendationとは区別する。 |
| Andrew Simper, [State Variable Filter (SvfLinearTrapOptimised2)](https://cytomic.com/files/dsp/SvfLinearTrapOptimised2.pdf), 2013/2016 | 台形積分SVF、出力の混合によるEQ。著者の[技術資料ページ](https://cytomic.com/technical-papers/)の表記を使用。 |
| Andrew Simper, [Convert between Trapezoidal SVF and DF1 Biquad](https://cytomic.com/files/dsp/Convert-TrapSVF-DF1.pdf) | 固定時の係数変換と等価性。 |
| Aaron Wishnick, [Time-Varying Filters for Musical Applications](https://www.dafx.de/paper-archive/2014/dafx14_aaron_wishnick_time_varying_filters_for_.pdf), DAFx-14 | SVFの時変安定性、DC入力に対する過渡応答、係数変更と状態の関係。 |
| SciPy, [firwin2](https://docs.scipy.org/doc/scipy/reference/generated/scipy.signal.firwin2.html) | 周波数サンプリングと窓による線形位相FIRの設計。再現実験はSciPy 1.17.1を使用。 |
| Sophocles J. Orfanidis, [Digital Parametric Equalizer Design With Prescribed Nyquist-Frequency Gain](https://octovoid.com/wp-content/uploads/2017/11/orfanidis.pdf), AES 101st Convention, 1996 / JAES 45, 1997 | Nyquistでのゲインを追加条件にした高域Bellの設計。リンク先は著者論文の公開ミラー。 |

実験コードは式から独立して記述した。論文本文や既存実装の複製ではなく、出典・仮定・再現条件を付した試作と測定結果を保存する。

- Frank Wefers, [Partitioned convolution algorithms for real-time auralization](https://publications.rwth-aachen.de/record/466561), RWTH Aachen博士論文、2015。均等・非均等分割、処理遅延、実数信号の共役対称性。[本文PDF](https://publications.rwth-aachen.de/record/466561/files/466561.pdf)。
- SciPy, [minimum_phase](https://docs.scipy.org/doc/scipy-1.17.0/reference/generated/scipy.signal.minimum_phase.html)。homomorphic変換のhalf設定、FFT長、有限長の近似。実行環境は1.17.1。

- [The rustc book: Codegen Options](https://doc.rust-lang.org/rustc/codegen-options/index.html#no-vectorize-slp)。`-C no-vectorize-slp`はSLPベクトル化を無効にする指定。EQPH06は同じソースと他のコンパイル条件を保った生成命令の対照に用いる。
