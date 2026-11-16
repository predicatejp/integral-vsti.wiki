# Distortionの系列処理で呼出しと履歴読出しを減らす

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

固定設定の系列をまとめてDistortionへ渡し、型の分岐と関数呼出しをサンプルごとに繰り返す負荷を減らした。更新した統合点`8123d26`に対する標準19条件ではHard leadが9.78%、Soft bassが4.42%短縮し、有意な悪化はなかった。標準・負荷音声69条件は数値として全サンプル一致し、約960万サンプルの単体比較はbit単位で一致した。

[[logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/standard-performance.png|alt=標準性能]]

## 課題と設計

比較元は系列生成を導入した統合途中の固定版`0699d82`。この時点ではVoiceの発振・フィルタは系列単位で実行するが、後段のDistortionは1サンプル関数を反復していた。そのため毎回のClipper型分岐・配列引数/戻り値・入力履歴の読出しが残る。

`Distortion.process_samples`でSoft/Hardを区間の先頭で選び、privateの系列関数へ渡す。既存の1サンプル入口も維持し、両方が同一のinline計算本体を呼ぶ。式と履歴の更新順序は同じで、パラメーターが変わる区間や遷移時は既存の1サンプル経路を使う。変更は`src/distortion.rs`と`src/voice.rs`の45行追加・7行削除で、State・依存は増えない。

## 機械語の確認

最初は`std::array::from_fn`をそのまま計算helperへ移した。しかしコンパイラーはこのclosureを別関数へ取り出し、各サンプルでcapturesをスタックへ置く呼出しを生成した。`from_fn`を単純な`for`と固定長配列へ変更すると、Hardの系列ループから関数呼出しが消え、前回入力がXMMレジスターへ保持された。

Softの第2差商は共有関数へ分離され、系列ループは279命令、Hardは270命令となった。Softの内側まで強制inlineにした別案は静的には1457命令へ増える一方、実経路のcallが消える。この属性差は別の候補として扱う。

## 精度

None/Soft/Hard、Gain 0〜48dB、入力スケール1e−307〜1e150、mono/stereoの切替、reset、0〜64サンプルの系列分割を組み合わせた9,598,425ステレオサンプルで、元の1サンプル関数とbit単位で一致した。FTZ/DAZを有効にし、出力の有限性も検証した。

44.1/48/96kHz、各6秒の標準57条件とstress12条件は、f64・f32とも最大絶対差0。標準比較には実際の系列入口を使う比較元のハーネスを明示指定した。最適化ビルドのDSP95テストも成功した。既存の系列・単体出力比較テストは0/1/2/7/31/32/33/127サンプル分割、Clipper・Noise・ノート・パラメーター変更を含む。

## 標準19条件

CPU0、48kHz、1回4秒分、10ブロック。各実行10ms以上burn-in、ブロック間5秒cooldown。前後・ケースの順序をブロック内で無作為化し、対応のある両側t検定と19条件のHolm補正を使った。誤差線は個別の対応差の95%信頼区間。

| ケース | 前 ns/sample | 後 ns/sample | 時間差 | Holm p |
|---|---:|---:|---:|---:|
| sine-mono | 16.3184 | 15.6620 | -4.023% | 0.002371 |
| saw-bass | 35.5568 | 35.8214 | +0.744% | 1 |
| triangle-pluck | 56.4309 | 56.2458 | -0.328% | 1 |
| square-lead | 34.0403 | 33.8127 | -0.669% | 1 |
| saw-chords | 189.3151 | 189.3855 | +0.037% | 1 |
| slow-pad | 284.4461 | 283.1075 | -0.471% | 0.1416 |
| three-osc-keys | 187.4341 | 186.3032 | -0.603% | 1 |
| phase-mod-bell | 113.6863 | 113.1338 | -0.486% | 9.978e-05 |
| soft-bass | 45.0625 | 43.4620 | -3.552% | 4.791e-10 |
| hard-lead | 39.7791 | 36.4023 | -8.489% | 1.902e-09 |
| idle-pad | 0.9724 | 0.9698 | -0.277% | 1 |
| auto-cutoff | 244.9872 | 245.3208 | +0.136% | 1 |
| auto-resonance | 264.1774 | 264.7271 | +0.208% | 1 |
| auto-drive | 486.4310 | 486.5509 | +0.025% | 1 |
| auto-mix | 485.2155 | 485.2120 | -0.001% | 1 |
| auto-pan | 275.8028 | 274.1347 | -0.605% | 1 |
| auto-volume | 260.2299 | 260.4598 | +0.088% | 1 |
| auto-width | 267.7547 | 268.3845 | +0.235% | 1 |
| auto-phase-mod | 162.4098 | 162.2490 | -0.099% | 1 |

Hard/Softの固定音色以外ではSineが4.02%、PM bellが0.49%有意に短縮した。これらにはDistortionの演算が追加されないため、共通の系列関数の機械語配置による影響を含む。連続Gain/Mixオートメーションは1サンプル経路を使い、差を検出しなかった。

## Noise・ステレオ・高Gainの追加条件

NoiseのGain 0/9dB、Widthを持つステレオ、Gain 36dBで4/8/32Voice、Width/Panの連続オートメーションを含む15条件を固定した。非オートメーション条件は系列関数を使う。乱数はPlaybackの作成時に固定した。10ブロック・10ms burn-in・5秒cooldownで、Holm補正は15条件へ適用する。

[[logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/holdout-performance.png|alt=追加性能]]

| ケース | 前 ns/sample | 後 ns/sample | 時間差 | Holm p |
|---|---:|---:|---:|---:|
| hard-lead | 39.9960 | 36.2262 | -9.425% | 7.963e-06 |
| hard-noise0 | 84.0263 | 69.7480 | -16.993% | 6.986e-12 |
| hard-noise9 | 85.5251 | 73.4894 | -14.073% | 1.348e-10 |
| soft-noise0 | 102.2423 | 97.1189 | -5.011% | 4.359e-07 |
| soft-noise9 | 101.9211 | 97.0609 | -4.769% | 2.117e-07 |
| soft-stereo-normal | 200.5072 | 193.4154 | -3.537% | 1.828e-06 |
| soft-stereo-drive | 195.9037 | 191.5490 | -2.223% | 7.623e-06 |
| soft-drive-8voices | 392.6378 | 392.6583 | +0.005% | 1 |
| soft-drive-32voices | 1545.6831 | 1511.0411 | -2.241% | 5.703e-08 |
| hard-stereo-normal | 165.5792 | 154.1580 | -6.898% | 4.61e-10 |
| hard-stereo-drive | 165.4420 | 156.2462 | -5.558% | 4.247e-07 |
| hard-drive-8voices | 329.9250 | 314.1279 | -4.788% | 2.571e-08 |
| hard-drive-32voices | 1311.8672 | 1236.0269 | -5.781% | 6.32e-12 |
| soft-width | 348.4936 | 349.1724 | +0.195% | 0.9388 |
| soft-pan | 358.0649 | 358.1134 | +0.014% | 1 |

15追加条件ではHardのNoiseが14.07〜16.99%、通常ステレオが6.90%、高Gainが4.79〜5.78%有意に短縮した。SoftはNoiseで4.77〜5.01%、通常ステレオで3.54%、高Gainの4/32Voiceで2.22〜2.24%短縮した。Softの高Gain 8VoiceとWidth/Panオートメーションでは差を検出せず、有意な悪化はなかった。

## 統合点を更新した候補

Hardの不要F2書込みを除いた`8123d26`へ同じ系列変更を適用し、候補を`459fa1c`として保存した。この基点でも標準57条件・stress12条件のf64/f32出力は数値として全サンプル一致し、DSP95テストが成功した。変更は2ファイル45行追加・7行削除。

[最新基点の候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/current-candidate.patch)、[標準音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/current-standard-audio.json)、[負荷音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/current-stress-audio.json)、[DSPテスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/current-dsp-tests.log)。

### 更新後の処理時間

`8123d26`と`459fa1c`の標準19条件も同じ10ブロックの条件で比較した。Hard lead 9.78%、Soft bass 4.42%、Sine 7.40%、Gainオートメーション0.41%の有意な短縮を確認し、有意な悪化はなかった。採用候補を`459fa1c`とする。

[[logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/current-performance.png|alt=更新後性能]]

| ケース | 前 ns/sample | 後 ns/sample | 時間差 | Holm p |
|---|---:|---:|---:|---:|
| sine-mono | 14.5696 | 13.4910 | -7.403% | 7.394e-07 |
| saw-bass | 35.4467 | 35.5295 | +0.234% | 1 |
| triangle-pluck | 56.2642 | 56.1244 | -0.248% | 1 |
| square-lead | 33.9919 | 33.8676 | -0.365% | 1 |
| saw-chords | 188.7166 | 188.6203 | -0.051% | 1 |
| slow-pad | 282.3484 | 281.9495 | -0.141% | 1 |
| three-osc-keys | 186.0914 | 186.9811 | +0.478% | 1 |
| phase-mod-bell | 106.3699 | 106.3099 | -0.056% | 1 |
| soft-bass | 45.3067 | 43.3029 | -4.423% | 7.716e-06 |
| hard-lead | 39.8039 | 35.9116 | -9.779% | 0.0001621 |
| idle-pad | 0.9685 | 0.9653 | -0.321% | 1 |
| auto-cutoff | 244.1477 | 243.6527 | -0.203% | 1 |
| auto-resonance | 264.3951 | 262.8728 | -0.576% | 1 |
| auto-drive | 485.0754 | 483.0651 | -0.414% | 0.02145 |
| auto-mix | 483.3392 | 483.2287 | -0.023% | 1 |
| auto-pan | 273.6916 | 271.9318 | -0.643% | 0.9405 |
| auto-volume | 259.8354 | 258.6591 | -0.453% | 0.5356 |
| auto-width | 266.4153 | 265.7697 | -0.242% | 1 |
| auto-phase-mod | 156.3438 | 156.5488 | +0.131% | 1 |

[更新後の全測定・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/current-performance.json)、[比較前の固定ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/current-before-from-27ecc45.patch)、[比較後の固定ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/current-after-from-27ecc45.patch)。固定ソース差分は`27ecc45`へ適用する。

## 再現資料

[標準の全測定・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/standard-performance.json)、[標準ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/standard.rs)、[追加ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/holdout.rs)、[候補単独の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/candidate.patch)。実測前後の`*-from-27ecc45.patch`は`27ecc45`へ適用できる固定ソース差分で、JSONへソース・バイナリSHAを保存した。

[標準音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/standard-audio.json)、[負荷音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/stress-audio.json)、[約960万サンプルの結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/distortion-series-accuracy.log)、[単体比較のテンプレート](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/accuracy-template.rs)、[DSPテスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D13-distortion-series/assets/distortion-series/distortion-series-for-dsp-tests.log)。テンプレートの`BEFORE_ROOT`と`AFTER_ROOT`を各比較ソースへ置き換え、`rustc --edition 2024 -O`でビルドして実行する。
