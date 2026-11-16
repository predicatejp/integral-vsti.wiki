# 帯域波形係数をf64で事前展開する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

通常波形の補間係数を、音声処理ごとのf32→f64変換から生成時の展開へ移した。係数の精度を変えずに変換命令とlaneの並べ替えを減らす。共有テーブル容量は約7.68 MiB増える。

| 検証項目 | 結果 |
|---|---:|
| 係数数 | 2,012,900 |
| 変更前の容量 | 8,051,600 bytes |
| 変更後の容量 | 16,103,200 bytes |
| 旧f32値をf64へ換算したbit列との不一致 | 0 |
| Oscillatorのnativeテスト | 35件成功 |
| 41ケース×10ブロックの音声hash | 全410組一致 |
| 対応t検定・Holm補正（41件） | 30条件短縮、11条件差未検出、悪化0 |

![容量と代表ケースの処理時間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o09-coefficient-format.svg)

基準は`ba12d024181de0270be8b067b2f3d8b894181ebf`、候補は`595c4516231a1db6455c5dd28bb444e5af7be739`。前後ともLinux x86_64、opt-level=3、CGU=16、`target-feature=+avx2,+fma`。同じHorner演算順で読み、位相・帯域選択・音量補正を維持する。性能図は候補単体の比較であり、最終統合版の数値ではない。

## 生成と読出し

`scripts/generate-wavetables.py`はFourier波形とLagrange係数を従来どおり算出し、係数に`.astype("<f4").astype("<f8")`を適用する。最初の変換が旧実装の丸めを保存し、次の変換はその値を損失なくf64へ拡張する。セルは4係数・32 bytesとなり、生成する各Tableのoffsetも対応する。

2ユニゾンの読出しは、2個のf64セルをロードして2laneへ組み替える。音声処理中のf32→f64変換を除く。

## 再現

[生成器と読出しの差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o09-source.patch)を基準へ適用し、NumPyを使用できる環境で`python scripts/generate-wavetables.py`を実行する。生成後、前後のcheckoutを`before/`と`after/`へ置き、[係数比較スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o09-verify-coefficients.py.txt)で全要素のbit一致を検証する。

[全係数検査の件数・SHA-256・容量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o09-coefficient-values.json)。

[全41条件の対応t検定・前後/差の統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o09-performance.csv)。

## 音声とメモリ安全性

標準41ケース×44.1/48/96 kHz、block=128、準備2秒＋評価4秒の123条件で、float64出力は全サンプルbit一致、float32出力のRMS/peak差も全て0。参照が無音の3条件は候補も無音。位相合わせ・時間ずらしは行わない。

[123条件の音声統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o09-standard-audio.json)・[Miri検証](AVX2-FMA-oscillator-safety-2026-11-14)。

## DAZとの整合性

元f32の全2,012,900係数を整数bitで調べ、非ゼロsubnormalは0個だった。最小非ゼロ絶対値は2^-54 = 5.551115123125783e−17（f32 bits `0x24800000`）で、f32最小normal 1.1754943508222875e−38より大きい。ゼロ係数は146,079個。したがってDAZ有効時の実行時f32→f64変換と、事前f64化との間にsubnormal入力の扱いによる差は生じない。[全係数の検査値と元データhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o09-coefficient-subnormals.json)。
