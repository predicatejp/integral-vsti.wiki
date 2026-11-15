# リバーブの一次資料と比較の用途

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / 参考資料

| 一次資料 | この調査で参照する内容 |
| --- | --- |
| Manfred R. Schroeder (1962), [Natural Sounding Artificial Reverberation](https://aes.org/publications/elibrary/elibrary-page/?id=849) | combとallpassによる人工残響の基礎。今回の遅延長・入力係数は実験用の設計値。 |
| Jon Dattorro (1997), [Effect Design, Part 1: Reverberator and Other Filters](https://www.convexoptimization.com/TOOLS/EffectDesignPart1.pdf), JAES 45(9), 660–684 | RV04のプレート構造、拡散器、変調遅延の参照。Fig.1/Table2と§1.3.6–1.3.7。 |
| Sebastian J. Schlecht (2020), [FDNTB: The Feedback Delay Network Toolbox](https://dafx.de/paper-archive/2020/proceedings/papers/DAFx2020_paper_53.pdf), DAFx | FDNの行列・遅延・入出力・減衰設計を分ける整理。 |
| Sebastian J. Schlecht, Emanuel A. P. Habets (2017), [On Lossless Feedback Delay Networks](https://arxiv.org/abs/1606.07729) | 遅延ネットワークのlossless条件。行列の直交性と、音響的な拡散の良さを区別する。arXiv初稿は2016年、論文刊行は2017年。 |
| Sebastian J. Schlecht, Emanuel A. P. Habets (2017), [Accurate Reverberation Time Control in Feedback Delay Networks](https://www.dafx17.eca.ed.ac.uk/papers/DAFx17_paper_11.pdf), DAFx | 遅延長に比例した吸収特性、フィルタ振幅誤差から残響時間への誤差伝播。RV08の比較軸。 |
| Jonathan S. Abel, Patty Huang (2006), [A Simple, Robust Measure of Reverberation Echo Density](https://aes.org/publications/elibrary/elibrary-page/?id=13819), AES 121, paper 6985 | 正規化echo densityの考え方。今回の窓長20 ms・hop5 ms、ゼロ平均近似によるRMS閾値は本実験の条件。 |
| William G. Gardner (1994), [Efficient Convolution without Input/Output Delay](https://aes.org/publications/elibrary-page/?id=6335), AES 97, paper 3897 | 畳み込みを分割して低遅延にする設計の基礎。 |
| Frank Wefers, Michael Vorländer (2011), [Optimal Filter Partitions for Real-Time FIR Filtering Using Uniformly-Partitioned FFT-Based Convolution in the Frequency-Domain](https://www.dafx.de/paper-archive/2011/Papers/74_e.pdf), DAFx, 155–161 | uniform分割サイズと計算量の関係。 |
| Frank Wefers (2015), [Partitioned Convolution Algorithms for Real-Time Auralization](https://publications.rwth-aachen.de/record/466561) | uniform/nonuniform分割、多ch、時変FIRの設計を比較する資料。学位審査は2014年、刊行は2015年。 |
| Gloria Dal Santo, Karolina Prawda, Sebastian J. Schlecht, Vesa Välimäki (2023), [Differentiable Feedback Delay Network for Colorless Reverberation](https://www.dafx.de/paper-archive/2023/DAFx23_paper_32.pdf), DAFx | モードの励起の偏りと時間的なecho densityを分けた設計目的。行列や入出力係数をオフライン設計する方向を比較する資料。 |
| Andrea Coppola (2026), [Fast Parametric Matrices for Lossless Feedback Delay Networks](https://www.dafx.de/paper-archive/2026/papers/DAFx26_paper_04.pdf), DAFx | 2×2の回転・反射行列のKronecker積と、in-placeの段階計算。RV15では反射kernelを用い、同じ行列のdense／butterfly処理を比較する。 |

## 実験の式と文献の関係

RV01/RV05の遅延長、符号列、DCT入力、オクターブ帯域、聴取信号は独立した実験条件として記録している。論文が提示する構成の一例と、同じ方式に含まれる全ての実装を同一視しない。

入力allpassによる反射密度の増加、モードの励起の均一化、帯域別T60の一致は異なる目的である。CPUの比較でも、同じIRを計算する方法の差と、異なる残響構造の負荷の差を区別する。
