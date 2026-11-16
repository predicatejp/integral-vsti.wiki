# Limiter: 参考資料

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Limiter](Effects-Limiter-2026-11-05)

確認日: 2026-11-05。公開一次資料の数式・測定定義を参照し、試作と図は独立に作成した。

- **Hämäläinen (2002)**: [Smoothing of the Control Signal without Clipped Output in Digital Peak Limiters](https://users.aalto.fi/~hamalap5/dafx2002/dafx_hamalainen.pdf)。最大値窓と補償IIRの設計。サンプルの振幅上限を満たすための検出包絡の条件を扱う。
- **ITU-R BS.1770-5 (2023)**: [Algorithms to measure audio programme loudness and true-peak audio level](https://www.itu.int/rec/R-REC-BS.1770-5-202311-I/en)。Annex 2のtrue-peak測定方法と4相FIR係数を参照。測定仕様とリミッター設計を分ける。
- **EBU Tech3341 (2023)**: [Loudness Metering: EBU Mode metering to supplement EBU R128 loudness normalisation](https://tech.ebu.ch/docs/tech/tech3341.pdf)。定義済み合成信号の振幅・周波数・位相とtrue-peak許容差を検出器検証に使う。
- **Lemire (2006)**: [Streaming Maximum-Minimum Filter Using No More than Three Comparisons per Element](https://arxiv.org/abs/cs/0610046)。移動極値を求める計算量の関連文献。本試作の単方向queueと論文の同時min/max法を区別する。

[機械可読の書誌一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/references/references.json)に用途とURLを保存した。

[著者名・年・題名を一次資料と照合した記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/references/bibliography-audit.json)。Lemireの2006年は誌面の刊行年であり、リンク先arXiv最新版の改訂年2007年とは区別する。
