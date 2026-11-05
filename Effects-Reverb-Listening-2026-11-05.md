# リバーブの共通入力による聴取資料

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / 聴取資料

## 比較方法

同じ12秒のステレオ信号を9種類の試作へ通した。単一パルス、倍音を含む減衰音、和音、短い旋律、独立した左右のノイズを順に入力し、6.25秒以降は残響を収録している。48 kHz・24-bit PCM WAV。入力はこの調査で合成したもので、生成条件と乱数seedを保存した。

- [Wetのみ9種類＋Dry参照 ZIP](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/wet-listening.zip)
- [Dry + 0.25 Wetの9種類＋Dry参照 ZIP](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/send25-listening.zip)

全19ファイルへ共通の最終倍率 `1`（+0.000000 dB）を適用した。ファイルごとの音量正規化は行わず、元の回路出力倍率も比較へ残している。このため、音の大きさの違いと残響の性質を区別して聴く必要がある。

Comb/FDNの低域残響時間設定は2秒、Plateのdecayは0.6。ダンピング設定は6 kHz。実際の帯域別残響時間は構造により異なり、同じ響きになるように設定を追い込んだ比較ではない。具体的な残響時間・反射密度・左右相関は [RV01](Effects-Reverb-RV01-2026-11-05)、[RV04](Effects-Reverb-RV04-2026-11-05)、[RV05](Effects-Reverb-RV05-2026-11-05) を併用する。

[[assets/effects-2026-11-05/reverb/listening/listening-levels.png|alt=Common input and wet RMS envelopes for nine reverb prototypes]]

## 収録した構成

| ファイル中の方式名 | 構成 | Wetピーク（最終倍率前） | Wet全区間RMS（最終倍率前） |
| --- | --- | ---: | ---: |
| comb4 | 4本の並列comb | 0.124139821 | 0.0139321955 |
| comb8 | 8本の並列comb | 0.100576681 | 0.0107841849 |
| fdn8_house_original_ap0 | 8線Householder、元の入力配分、入力APなし | 0.129563484 | 0.0153046056 |
| fdn8_house_dct_ap4 | 8線Householder、DCT入力配分、入力AP4段 | 0.187498321 | 0.0186800978 |
| fdn8_hadamard_dct_ap0 | 8線Hadamard、DCT入力配分、入力APなし | 0.120096434 | 0.0143963897 |
| fdn8_hadamard_dct_ap4 | 8線Hadamard、DCT入力配分、入力AP4段 | 0.127271342 | 0.014433338 |
| fdn16_hadamard_dct_ap4 | 16線Hadamard、DCT入力配分、入力AP4段 | 0.0630171928 | 0.00774430739 |
| plate_fixed | プレート、固定ディレイ | 0.205216611 | 0.023212894 |
| plate_mod | プレート、変調ディレイ | 0.20577961 | 0.0227433352 |

## データ検証と再現

全19 WAVを読み戻し、サンプル数・チャンネル数・量子化後の全整数値が書込み値と一致することを確認した。浮動小数点の生成結果に対するPCM量子化の最大絶対誤差は `5.9604644e-08`。

- [全生成条件・共通倍率](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/conditions.json)、[Wet指標](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/metrics.json)、[WAVのSHA-256と検証値](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/wav-manifest.json)
- [入力の浮動小数点配列](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/input.npz)
- [ソース・環境・全音声と図の再生成手順](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/reproduction.tar.gz)

量子化前のWet配列:

- [comb4](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/comb4.npz)
- [comb8](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/comb8.npz)
- [fdn8_house_original_ap0](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/fdn8_house_original_ap0.npz)
- [fdn8_house_dct_ap4](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/fdn8_house_dct_ap4.npz)
- [fdn8_hadamard_dct_ap0](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/fdn8_hadamard_dct_ap0.npz)
- [fdn8_hadamard_dct_ap4](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/fdn8_hadamard_dct_ap4.npz)
- [fdn16_hadamard_dct_ap4](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/fdn16_hadamard_dct_ap4.npz)
- [plate_fixed](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/plate_fixed.npz)
- [plate_mod](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/listening/plate_mod.npz)
