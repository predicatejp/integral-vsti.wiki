# Phaser参考資料

[調査索引](Effects-2026-11-05) / [Phaser](Effects-Phaser-2026-11-05)

[Phaser索引](Effects-Phaser-2026-11-05) · [方式](Effects-Phaser-Methods-2026-11-05)

| 一次資料 | 本調査で確認する点 |
|---|---|
| Jussi Kiiski, Fabián Esqueda, Vesa Välimäki, [Time-Variant Gray-Box Modeling of a Phaser Pedal](https://www.dafx.de/paper-archive/2016/dafxpapers/05-DAFx-16_paper_42-PN.pdf), DAFx-16 | オールパスの多段化、原音との干渉、LFO、帰還、時変測定。特定ペダルの再現より、構造と測定方法を参照する。 |
| Kurt James Werner, [Energy-Preserving Time-Varying Schroeder Allpass Filters](https://www.dafx.de/paper-archive/2020/proceedings/papers/DAFx2020_paper_59.pdf), DAFx-20 | 変動する係数を持つオールパスとエネルギー保存、正規化行列による表現。 |
| Robert Bristow-Johnson, [Audio EQ Cookbook](https://www.w3.org/TR/audio-eq-cookbook/), W3C Working Group Note, 2021 | 二次オールパスの中心周波数・Qと係数。 |
| Aaron Wishnick, [Time-Varying Filters for Musical Applications](https://www.dafx.de/paper-archive/2014/dafx14_aaron_wishnick_time_varying_filters_for_.pdf), DAFx-14 | 固定伝達関数だけでは時変の安定性・過渡応答を判断できない理由。 |

固定時の伝達関数はPythonの複素式とRustのインパルス出力で独立に照合した。正規化Latticeは直交行列の恒等式も検証する。これらの検証と、音楽的に好ましい変調の選択は別の判断になる。

- Vadim Zavalishin, [The Art of VA Filter Design](https://www.discodsp.net/VAFilterDesign.pdf), rev.1.0.3, 2012。著者書籍の公開コピー。第3.10節の線形帰還の代数解と第6.1節のPhaser構成を参照。原音を取る位置も比較条件として明示した。
