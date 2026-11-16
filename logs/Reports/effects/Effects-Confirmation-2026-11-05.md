# 全比較族の確認実験

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [測定規約](Effects-Protocol-2026-11-05) / 確認実験

## 確認する問い

初回探索の方式間CPU差が、各ケース3秒以上のburn-inを用いた別の測定でも現れるかを確認した。正常完了した24比較族の全条件を事前登録し、p値によるケース選別を行わなかった。入力条件が揃っていなかったDX02は、同じInput Gainへ揃えて別実験として実施したDX07を用いる。

全574条件、初回・確認それぞれ5,740試行、方式間484比較。初回と確認は別々の10ブロックで、各ブロック内の順序を無作為化し、ブロック間を5秒空けた。確認実験は同じ実行ファイル・入力・音声出力指紋を維持した。各ペアの対応t検定と95%信頼区間を計算し、Holm補正の範囲は各事前登録比較族とした。95%信頼区間は各ペアの未補正区間であり、Holm補正は各比較族のp値へ適用している。

初回と確認を合わせて20ブロックとして検定することはせず、測定条件ごとの結果を保存している。測定時刻と無作為順序も変わるため、差の変化をburn-inだけの因果効果とは解釈しない。差を検出できなかった比較と、同等性を確認した比較は区別する。

[[logs/assets/effects-2026-11-05/common/confirmation/figures/confirmation-overview.png|alt=Classification agreement and paired effect-size comparison across all registered families]]

Holm補正後の分類が変わった比較は33/484。平均差の符号が変わった比較は15/484だった。分類は候補が参照より速い・差の検出なし・遅い・検定未定義の4つとする。異なる音を作る方式間の速度差を、音質の優劣へ置き換えるものではない。

## 比較族別の結果

| 比較族 | 条件数 | 比較数 | 確認: 速い / 検出なし / 遅い / 未定義 | 分類変更数 | 平均差の符号変更数 |
| --- | ---: | ---: | --- | ---: | ---: |
| RV01 | 9 | 10 | 4 / 0 / 6 / 0 | 0 | 0 |
| RV02 | 22 | 17 | 16 / 1 / 0 / 0 | 0 | 0 |
| RV03 | 36 | 18 | 17 / 0 / 1 / 0 | 1 | 0 |
| RV04 | 4 | 3 | 2 / 0 / 1 / 0 | 0 | 0 |
| RV05 | 18 | 21 | 0 / 2 / 19 / 0 | 1 | 0 |
| RV06 | 21 | 15 | 12 / 0 / 3 / 0 | 0 | 0 |
| RV07 | 36 | 18 | 18 / 0 / 0 / 0 | 0 | 0 |
| RV08 | 12 | 6 | 0 / 3 / 3 / 0 | 2 | 1 |
| EQPH01 | 36 | 35 | 21 / 1 / 13 / 0 | 1 | 2 |
| EQPH02 | 33 | 23 | 13 / 1 / 9 / 0 | 1 | 0 |
| EQPH03 | 15 | 14 | 13 / 0 / 1 / 0 | 0 | 0 |
| EQPH04 | 19 | 18 | 12 / 2 / 4 / 0 | 0 | 0 |
| EQPH05 | 26 | 26 | 12 / 8 / 6 / 0 | 0 | 1 |
| EQPH06 | 12 | 6 | 1 / 3 / 2 / 0 | 0 | 2 |
| DM01 | 44 | 46 | 6 / 8 / 32 / 0 | 1 | 1 |
| DM06 | 18 | 15 | 2 / 6 / 7 / 0 | 3 | 1 |
| DM11 | 30 | 35 | 6 / 12 / 17 / 0 | 4 | 2 |
| DM12 | 12 | 10 | 2 / 6 / 2 / 0 | 0 | 3 |
| DX01 | 39 | 42 | 3 / 0 / 39 / 0 | 0 | 0 |
| DX03 | 27 | 24 | 9 / 0 / 15 / 0 | 0 | 0 |
| DX04 | 27 | 18 | 6 / 1 / 11 / 0 | 1 | 1 |
| DX05 | 27 | 18 | 0 / 7 / 11 / 0 | 9 | 0 |
| DX06 | 36 | 40 | 20 / 6 / 14 / 0 | 9 | 1 |
| DX07 | 15 | 6 | 0 / 0 / 6 / 0 | 0 | 0 |

## 分類が変わった比較

| 比較 | 初回差 (%) | 確認差 (%) | 初回 → 確認 | 初回Holm p / 確認Holm p |
| --- | ---: | ---: | --- | --- |
| RV03: full_fft_1024_1024 → half_fft_1024_1024 | -0.3049 | -1.1557 | not_detected → faster | 0.3350064572755649 / 0.009598358925726256 |
| RV05: 4_house_original_2 → 4_hadamard_original_2 | +2.9467 | +1.5435 | slower → not_detected | 0.011830836398293071 / 0.08391333219009119 |
| RV08: 4_house_scalar → 4_house_array | +1.3679 | +2.3198 | not_detected → slower | 0.22715718918454997 / 0.02777452946625007 |
| RV08: 4_hadamard_scalar → 4_hadamard_array | +3.1501 | +1.8041 | slower → not_detected | 0.0005659573471705464 / 0.30934114480555475 |
| EQPH01: eq-df1-auto1 → eq-tdf2-auto1 | +1.4635 | -3.9283 | not_detected → faster | 0.764794222882747 / 9.859350814728497e-05 |
| EQPH02: second-tdf2-static3 → second-schur-static3 | -3.1526 | -0.4338 | faster → not_detected | 0.0008112665613547798 / 0.8622922735649329 |
| DM01: flanger-linear → flanger-allpass1 | +3.7540 | +19.3427 | slower → not_detected | 2.272354653018358e-05 / 1.0 |
| DM06: delay-fixed-allpass1-zero → delay-fixed-allpass1-normalized-zero | +1.5398 | +0.5962 | slower → not_detected | 0.0363958651594164 / 1.0 |
| DM06: chorus2-allpass1 → chorus2-allpass1-zero | -1.2817 | +9.1320 | faster → not_detected | 0.001731539576988292 / 1.0 |
| DM06: chorus2-allpass1-zero → chorus2-allpass1-normalized-zero | +22.7405 | +10.7444 | slower → not_detected | 3.736529579133904e-14 / 1.0 |
| DM11: delay-fixed-lagrange3-mixed32-reuse256 → delay-fixed-lagrange3-mixed32-reuse32 | +2.5895 | +2.3057 | slower → not_detected | 0.02016291221435204 / 0.9617595918408081 |
| DM11: chorus2-lagrange3-f64-reuse256 → chorus2-lagrange3-f64-reuse32 | +0.7550 | +0.7328 | slower → not_detected | 0.022677548845905622 / 0.09738434596520615 |
| DM11: chorus2-lagrange3-mixed32-reuse256 → chorus2-lagrange3-mixed32-reuse32 | +0.3945 | +0.1251 | slower → not_detected | 1.2159715501226115e-05 / 1.0 |
| DM11: bypass-f64-reuse256 → bypass-f64-reuse32 | -17.4841 | -15.0751 | faster → not_detected | 1.1504064672700367e-06 / 0.13368136312220016 |
| DX04: comp.rmsiir.max.drums → comp.rmsiir.after.drums | +0.7272 | +0.8093 | not_detected → slower | 0.06820883669967372 / 0.024577873463777565 |
| DX05: limit.box.max.1.bass → limit.invbox.max.1.bass | +2.4671 | +1.8168 | slower → not_detected | 0.00014702701063119662 / 0.17064814828462374 |
| DX05: limit.triangle.max.1.bass → limit.invtriangle.max.1.bass | +17.0253 | +1.4846 | not_detected → slower | 0.45478244963386094 / 0.007011073367281134 |
| DX05: limit.invbox.max.1.bass → limit.invtriangle.max.1.bass | +22.9410 | +5.9148 | not_detected → slower | 0.45478244963386094 / 0.0006162015577646879 |
| DX05: limit.box.max.5.bass → limit.invbox.max.5.bass | +1.9374 | +1.6612 | slower → not_detected | 0.0018716702084273066 / 0.0759914826397782 |
| DX05: limit.triangle.max.5.bass → limit.invtriangle.max.5.bass | +2.0654 | +2.2589 | not_detected → slower | 0.05731948423125137 / 0.0049659375801998735 |
| DX05: limit.box.max.5.pad → limit.invbox.max.5.pad | +1.1073 | +2.1480 | not_detected → slower | 0.11343805925455887 / 0.0011023280544116647 |
| DX05: limit.box.max.1.drums → limit.invbox.max.1.drums | +1.9872 | +1.7899 | slower → not_detected | 0.0012854149267853756 / 0.24474515254390347 |
| DX05: limit.triangle.max.1.drums → limit.invtriangle.max.1.drums | +1.9542 | +1.6148 | slower → not_detected | 0.018094265540030168 / 0.1520814094214909 |
| DX05: limit.box.max.5.drums → limit.invbox.max.5.drums | +2.3944 | +1.6393 | slower → not_detected | 0.0018716702084273066 / 0.07441640196675005 |
| DX06: f64.full.decoupled.b256 → f64.reuse.decoupled.b256 | +0.4796 | +1.0639 | not_detected → slower | 0.6002571024684564 / 0.007964048383317051 |
| DX06: f32.reuse.decoupled.b256 → f32.reuse.decoupled.b32 | +0.5806 | +0.4350 | not_detected → slower | 0.06746534628137814 / 0.02401306532943584 |
| DX06: f64.full.rmsafter.b256 → f64.reuse.rmsafter.b256 | +0.6321 | +1.5318 | not_detected → slower | 0.25610275302982144 / 0.00014919197181660155 |
| DX06: f64.reuse.rmsafter.b256 → f64.reuse.rmsafter.b32 | +0.6353 | +0.5801 | not_detected → slower | 0.10394653017829389 / 0.03581612357828316 |
| DX06: f32.full.rmsafter.b256 → f32.reuse.rmsafter.b256 | +0.9606 | +1.5820 | not_detected → slower | 0.25610275302982144 / 0.019916423882682385 |
| DX06: f32.reuse.rmsafter.b256 → f32.reuse.rmsafter.b32 | +0.8977 | +0.7745 | slower → not_detected | 0.0022091596928946722 / 0.08225304158505654 |
| DX06: f64.full.box.b256 → f64.reuse.box.b256 | -1.2271 | -2.8530 | not_detected → faster | 0.37816524513110794 / 0.002086215286052693 |
| DX06: f32.full.box.b256 → f32.reuse.box.b256 | +1.7077 | +1.0532 | slower → not_detected | 0.04018616789595873 / 0.14838243084274755 |
| DX06: f64.full.invbox.b256 → f64.reuse.invbox.b256 | +0.3071 | -1.6050 | not_detected → faster | 0.6181607146929968 / 0.03401803350893139 |

外れ値は除去せず、生値・標準偏差・範囲・対応差を残した。差の正規性と系列相関の補助診断も各実験JSONで参照できる。十分な改善があるかは、分類に加えて効果量と区間、音響条件を確認して判断する。

## 記録の照合

全case集合、seedから再生成したshuffle、全実行順、各ケースのフレーム数・音声指紋・メモリ・遅延、実行ファイルとplanのhash、burn-inとcooldownを照合した。また、全生値からNumPy/SciPyで統計量・対応t検定・信頼区間・補助診断・Holm補正を再計算し、保存済み結果との一致を確認した。

## 詳細と再現資料

- [リバーブ](Effects-Reverb-Confirmation-2026-11-05)、[Delay/Chorus/Flanger](Effects-Delay-Performance-2026-11-05)、[EQ/Phaser](Effects-EQ-Comparison-2026-11-05)、[Compressor/Limiter](Effects-Dynamics-Confirmation-2026-11-05)
- [全比較集計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/replication-summary.json)、[全比較CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/replication-pairs.csv)、[登録内容](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/registration.json)
- [全条件の平均・SD・中央値・範囲 CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/all-case-statistics.csv)、[全対応差・t値・df・p値・CI・補助診断 CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/all-paired-statistics.csv)
- [実行記録の監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/audit.json)、[統計再計算の監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/statistics-recalculation.json)
- [初回・確認の全記録、監査・図生成スクリプト、再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/reproduction.tar.gz)
- [アーカイブの独立展開・統計と図の再生成照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/package-audit.json)
