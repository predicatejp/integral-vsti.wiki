# RV12: 全出力保存と256フレームの出力再利用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV12

## 問いと条件

同じDSP・入力・ブロック分割で、出力だけを全区間保存から256フレーム再利用へ変えた場合の処理時間を比較する。入力は両方式とも全4秒分を事前生成し、同じ順序で一度ずつ読み進める。準備区間2秒も対応する出力保存方式を使い、直前に同じDSP状態へresetする。

RV05のFDN8 Hadamard・DCT入力・AP2段（RT60=2秒、damping=6 kHz）、RV04のPlate固定/変調（decay=.6、damping=6 kHz）、RV03の半スペクトル畳み込み（256分割/8192tap、1024分割/96000tap）、bypassの6組。これらを同じEffect enumハーネスへ入れ、Full/Reuseを同じ実行ファイルで測る。この新ハーネス内の対応比較であり、旧RV03/04/05の絶対時間との引算は行わない。

48 kHz、stereo f64、256 frames、4秒分の計測区間、各runで実時間3秒以上のburn-in。10無作為化ブロック、5秒cooldown、seed 2026110512。事前6比較に両側対応t検定とHolm補正を適用する。ブロック間のcooldownは独立性の証明ではない。

入力生成・確保・reset・hash/peak/RMS・I/Oは計時外。Full/Reuseの両方で各block後にblack_boxを通す。bypassの費用は差し引かない。

[[logs/assets/effects-2026-11-05/reverb/rv12/output-reuse.png|alt=RV12 output reuse CPU and output storage]]

| Case | Full mean±SD ns/frame | Reuse mean±SD ns/frame | 差% | 差の95%CI ns/frame | Holm p |
|---|---:|---:|---:|---|---:|
| fdn8_hadamard_dct_ap2 | 13.8019 ± 0.1638 | 13.6925 ± 0.1418 | -0.79 | [-0.2569, +0.0382] | 0.64 |
| plate_fixed | 13.5408 ± 0.1259 | 13.6323 ± 0.2285 | +0.68 | [-0.0798, +0.2627] | 0.7733 |
| plate_mod | 17.0703 ± 1.5432 | 16.5219 ± 0.1633 | -3.21 | [-1.6891, +0.5923] | 0.7733 |
| fft256_8192 | 88.2920 ± 0.4008 | 88.7829 ± 0.7779 | +0.56 | [-0.2053, +1.1870] | 0.64 |
| fft1024_96000 | 187.2640 ± 0.7213 | 187.0342 ± 0.5468 | -0.12 | [-0.9529, +0.4932] | 0.7733 |
| bypass | 0.4645 ± 0.0346 | 0.2463 ± 0.0068 | -46.97 | [-0.2430, -0.1934] | 5.701e-08 |

Holm補正後の短縮は1組、増加は0組、差未検出は5組、検定未定義は0組。差未検出を同等性の証明とは扱わない。全試行を保持し、中央値で置き換えたり外れ値を除いたりしない。

## 保存領域と一致検証

| Case | DSP/enum bytes | Full output bytes | Reuse output bytes | Full prepare output bytes | Reuse prepare output bytes | Input bytes (共通) | Latency samples |
|---|---:|---:|---:|---:|---:|---:|---:|
| fdn8_hadamard_dct_ap2 | 172688 | 3072000 | 4096 | 1536000 | 4096 | 3072000 | 0 |
| plate_fixed | 291240 | 3072000 | 4096 | 1536000 | 4096 | 3072000 | 0 |
| plate_mod | 291448 | 3072000 | 4096 | 1536000 | 4096 | 3072000 | 0 |
| fft256_8192 | 424176 | 3072000 | 4096 | 1536000 | 4096 | 3072000 | 256 |
| fft1024_96000 | 4740240 | 3072000 | 4096 | 1536000 | 4096 | 3072000 | 1024 |
| bypass | 752 | 3072000 | 4096 | 1536000 | 4096 | 3072000 | 0 |

`state_bytes`はEffect enum本体と有効なDSPが所有するheapの合計。観測用出力・入力の配列は別欄に置く。Bypassもenum本体を保持する。再利用はDSPの遅延線やIR容量を変えない。

**性能JSONのchecksum/peak/RMSは、Fullが全4秒、Reuseが最後の256フレームを対象とする。** `observation_frames`へ範囲を記録するため、両方式のchecksumを直接一致判定には使わない。

全音声一致は計時外の専用検証で確認した。6ケース×44.1/48/96 kHz×1/31/127/256/511フレームの90条件で、準備2秒、全4秒＋7フレーム、続く4097フレームの全出力がto_bitsで一致した。再利用側は別途各blockを回収して比較する。本番の時間測定へ回収コピーは入れない。末尾がblock長の倍数でない条件も含む。

## 再現資料

- [全run・対応検定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv12/performance.json) / [全統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv12/statistics.md.txt)
- [事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv12/performance-plan.json) / [90条件の検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv12/validation.json)
- [測定source/binary指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv12/build-manifest.json) / [凍結source由来](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv12/source-origins.json)
- [source・図生成・元データ・手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv12/reproduction.tar.gz) / [掲載前の指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv12/publication-manifest.json)
