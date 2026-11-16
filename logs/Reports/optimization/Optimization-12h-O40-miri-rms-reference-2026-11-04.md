# O40: MiriのRMS検証失敗の切り分け

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

`synth::tests::every_waveform_has_expected_sustain_rms`の失敗は、期待値用の倍音数を`powf`から整数へ切り捨てる処理と、Miriの追加丸め誤差の組合せで再現した。変更前のmainでも同じテストが失敗し、最終DSP版4b310e3で追加丸めだけを無効にすると成功した。

## 同一テストの比較

通常のCPUテストは44.1/48/96 kHzで1秒を生成する。Miriでは112640 Hz・256サンプル、440 Hzの1周期に縮小する。比較したmain27ecc45と4b310e3の対象テスト本体は同一である。nightly-2026-10-18、`-Zmiri-strict-provenance`を共通条件とした。

| 実装 | 追加丸め | 結果 | 失敗時の実音RMS | 実行時間 |
|---|---|---|---:|---:|
| main27ecc45 | あり | Sawtooth・velocity=1で失敗 | 0.3488224808549313 | 304.16秒 |
| 4b310e3 | あり | Square・velocity=1で失敗 | 0.3492110879834809 | 157.67秒 |
| 4b310e3 | `-Zmiri-no-extra-rounding-error`で無効 | 成功 | — | 213.78秒 |

この時間は検証実行の所要時間であり、製品の性能比較には用いない。

## 倍音番号が変わる原因

Fourier級数による期待値は、帯域ごとの最高倍音番号を`2.0_f64.powf(i/2) as usize`で作る。Miriが`2^7`へ追加丸めを与えると、例えば127.99999999999994となり、整数化で127へ変わる。

440/112640＝1/256では、正しい128番倍音はNyquist境界に達するため90番の帯域を選ぶ。しかし128が127へ変わると127番を選び、90番より上の倍音も僅かに残す期待値になる。

| 波形 | 正しい90番帯域の期待RMS | 誤った127番帯域の期待RMS | 正しい期待値と実音の差 | 誤った期待値と実音の差 |
|---|---:|---:|---:|---:|
| Square | 0.34921108966043135 | 0.34921252069239078 | 1.68×10⁻⁹ | 1.43×10⁻⁶ |
| Sawtooth | 0.34882248153053286 | 0.3488245706586289 | 6.76×10⁻¹⁰ | 2.09×10⁻⁶ |

テストの許容差は10⁻⁶なので、期待値側の帯域変更で失敗する。期待値計算だけを16回繰り返す最小プログラムでも、追加丸めありでは90/127番が混在し、無効時は全16回とも90番となった。

```mermaid
flowchart LR
    A[2の7乗] --> B{Miriの追加丸め}
    B -->|なし| C[128]
    B -->|下方向| D[127.99999999999994]
    C --> E[整数128: Nyquist境界なので除外]
    D --> F[整数127: 境界未満として採用]
    E --> G[正しい90倍音の期待値]
    F --> H[別の帯域による期待値]
```

`floor(2^(i/2))`は`(1_u32 << i).isqrt() as usize`で整数だけから構成できる。0..=28から得られる27帯域は現在の生成済みデータとすべて一致した。今回の切り分けでは製品ソースや許容差を変更せず、追加丸めを無効にした既存テストの成功を確認した。

[比較JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O40-miri-rms-reference/miri-rms/review.json)・[mainのログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O40-miri-rms-reference/miri-rms/miri-rms-baseline.log)・[4bの失敗ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O40-miri-rms-reference/miri-rms/miri-rms-alone.log)・[4bの成功ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O40-miri-rms-reference/miri-rms/miri-rms-noextra.log)・[最小再現ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O40-miri-rms-reference/miri-rms/pow-probe.rs)・[追加丸めあり](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O40-miri-rms-reference/miri-rms/miri-rms-pow-probe.log)・[追加丸めなし](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O40-miri-rms-reference/miri-rms/miri-rms-pow-probe-noextra.log)
