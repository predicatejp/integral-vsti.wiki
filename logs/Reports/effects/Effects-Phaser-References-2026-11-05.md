# Phaser参考資料

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Phaser](Effects-Phaser-2026-11-05)

[Phaser索引](Effects-Phaser-2026-11-05) · [方式](Effects-Phaser-Methods-2026-11-05)

| 一次資料 | 本調査で確認する点 |
|---|---|
| Roope Kiiski, Fabián Esqueda, Vesa Välimäki, [Time-Variant Gray-Box Modeling of a Phaser Pedal](https://www.dafx.de/paper-archive/2016/dafxpapers/05-DAFx-16_paper_42-PN.pdf), DAFx-16 | オールパスの多段化、原音との干渉、LFO、帰還、時変測定。特定ペダルの再現より、構造と測定方法を参照する。 |
| Kurt James Werner, [Energy-Preserving Time-Varying Schroeder Allpass Filters](https://www.dafx.de/paper-archive/2020/proceedings/papers/DAFx2020_paper_59.pdf), DAFx-20 | 変動する係数を持つオールパスとエネルギー保存、正規化行列による表現。 |
| Robert Bristow-Johnson, [Audio EQ Cookbook](https://www.w3.org/TR/audio-eq-cookbook/), W3C Working Group Note, 2021 | 二次オールパスの中心周波数・Qと係数。 |
| Aaron Wishnick, [Time-Varying Filters for Musical Applications](https://www.dafx.de/paper-archive/2014/dafx14_aaron_wishnick_time_varying_filters_for_.pdf), DAFx-14 | 固定伝達関数だけでは時変の安定性・過渡応答を判断できない理由。 |

固定時の伝達関数はPythonの複素式とRustのインパルス出力で独立に照合した。正規化Latticeは直交行列の恒等式も検証する。これらの検証と、音楽的に好ましい変調の選択は別の判断になる。

- Vadim Zavalishin, [The Art of VA Filter Design](https://www.discodsp.net/VAFilterDesign.pdf), rev.1.0.3, 2012。著者書籍の公開コピー。第3.10節の線形帰還の代数解と第6.1節のPhaser構成を参照。原音を取る位置も比較条件として明示した。

## 係数の到達を調整するピーク制限

Fontana・Pasin・Bernardini・D'Angeloの[A Clipping Prevention Method for All-Pass Digital Filters with Time-Varying Coefficients](https://www.dafx.de/paper-archive/details/vAtz_k9ezwg4pPbojh_Thw)（DAFx-26、pp.364–371）は、入力が所定範囲に収まる条件で、出力が閾値を超える係数変化を一時的に制限する方式を提案している。制限が不要になると目標係数へ到達する。正規化Latticeのエネルギー保存と、各sampleのピーク上限は異なる設計目標である。

[Faust公式のallpass1_noclip / allpass2_noclip](https://faustlibraries.grame.fr/libs/filters/#fiallpass1_noclip-fiallpass2_noclip)は、入力が±M以内なら丸めを除いてAP出力を同範囲に保つ条件を説明している。入力が閾値付近では、目標係数が一定でも制限が動作し得る。係数の実際の到達時刻が信号に依存するため、比較軸にはピークだけでなく、目標軌道との差と変調音も必要になる。帰還付きPhaserではAPへ入る加算信号も入力条件を満たす必要があり、AP単体の保証を回路全体へそのまま拡張しない。
