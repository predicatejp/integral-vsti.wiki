# 音声誤差の追加検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 比較方法

main d937f28を固定基準とし、同じ演奏・sample rate・初期乱数を候補へ与える。時刻・位相・ゲインの合わせ直しは行わない。0 dBFSは振幅1。float64出力とfloat32へ丸めた出力の両方で、最大絶対差とRMS差を1e−4以下とする。全出力の有限性も検査する。

乱数は生成方式を変更せず、検証用コピーの初期化だけを共通のカウンターとSplitMix64によるseed列へ置き換える。ソース・演奏・検証ハーネス・seed初期化・バイナリーのSHA-256を結果JSONへ保存する。

## 条件

- 標準：固定した41ケース×44.1/48/96 kHz、256 samples/block、4秒。
- 追加：116条件×同3レート。全フィルタ種類、高Q、低音・高音、32発音、強い3段位相変調、Noise、ランダムPhase、0/1/10000msエンベロープ、Portamento、急速なエフェクト・EQ操作を含む。
- 低音の強いModはMIDI 0/12/24、Triangle/Square/Saw、Tune差−500/0 cent、Mod 10/200%等を組み合わせる。
- 全slot：3slotそれぞれの種類・各効果の設定・Clipper・Delay設定など90条件×同3レート、32または127 samples/block。
- C03 WindowsはMSVC版をWine上で実行した標準41条件・48 kHz。C04 filterは非Modの追加80条件・48 kHz、C04 effects slotsは90条件・48 kHz。
- 各設定・時間・ブロック長は結果JSONのmanifestに列挙する。

## 結果

| 候補・条件 | 条件数 | 合格数 | f64最大絶対差 | f64最大誤差RMS | f32最大絶対差 |
| --- | ---: | ---: | ---: | ---: | ---: |
| [EQ standard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/eq-cache-standard-audio.json) | 123 | 123 | 0 | 0 | 0 |
| [EQ stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/eq-cache-stress-audio.json) | 348 | 348 | 0 | 0 | 0 |
| [Envelope stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/envelope-stress-audio.json) | 348 | 348 | 1.97928784e-10 | 4.05018151e-12 | 1.86264515e-09 |
| [Prewarp stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/prewarp-stress-audio.json) | 348 | 348 | 6.97987446e-10 | 4.64297233e-11 | 3.81469727e-06 |
| [C02 standard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c02-standard-audio.json) | 123 | 123 | 9.54132329e-11 | 3.79245993e-13 | 2.98023224e-08 |
| [C02 effects slots](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c02-effects-slots-audio.json) | 270 | 270 | 8.54625259e-10 | 2.23996676e-12 | 2.27373675e-13 |
| [C03 stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c03-stress-audio.json) | 348 | 348 | 1.97928784e-10 | 4.05018151e-12 | 1.86264515e-09 |
| [C03 effects slots](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c03-effects-slots-audio.json) | 270 | 270 | 8.54625259e-10 | 2.23996676e-12 | 2.27373675e-13 |
| [C03 Windows](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c03-windows-standard-audio.json) | 41 | 41 | 6.84103885e-11 | 1.95207078e-13 | 0 |
| [C04 standard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c04-standard-audio.json) | 123 | 123 | 1.20323973e-10 | 5.13543404e-13 | 2.98023224e-08 |
| [C04 filter](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c04-filter-audio.json) | 80 | 80 | 7.05142611e-10 | 5.93220846e-11 | 1.52587891e-05 |
| [C04 effects slots](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c04-effects-slots-audio.json) | 90 | 90 | 6.52861432e-10 | 2.24299147e-12 | 5.96046448e-08 |
| [C14 standard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c14-standard-audio.json) | 123 | 123 | 0 | 0 | 0 |
| [C14 stress 44.1k](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c14-stress-44100-audio.json) | 116 | 116 | 0 | 0 | 0 |
| [C14 stress 48k](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c14-stress-48000-audio.json) | 116 | 116 | 0 | 0 | 0 |
| [C14 stress 96k](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c14-stress-96000-audio.json) | 116 | 116 | 0 | 0 | 0 |
| [C16 standard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c16-standard-audio.json) | 123 | 123 | 0 | 0 | 0 |
| [C16 effects slots](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c16-effects-slots-audio.json) | 270 | 270 | 0 | 0 | 0 |
| [C16 stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/c16-stress-audio.json) | 348 | 348 | 0 | 0 | 0 |

![最大絶対誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/audio/errors.svg)

図のexactは全sample一致を示す。表示上の−320 dBFSは軸の下端であり、測定誤差値ではない。各条件のRMS差・相対RMS差・最大誤差・音声hashは上表のJSONで確認できる。

追加条件は、通常スイートの速度計測条件を変更せずに、数値上の境界を別途確認するために用いる。
