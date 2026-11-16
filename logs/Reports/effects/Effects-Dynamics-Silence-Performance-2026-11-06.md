# DX09: 自然な無音尾部のsubnormalとCPU費用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Compressor](Effects-Compressor-2026-11-05) / [無音状態の観測](Effects-Dynamics-Silence-2026-11-05)

DC1を1秒処理し、その後120秒無入力で進めたCompressorについて、gradual underflowとFTZ+DAZの平均CPU費用を比較した。PeakLog、RmsIir、subnormalを生じなかった対照GainLinearを、f64/f32でそれぞれ比較する。

## 同じ準備状態から測る

48 kHz、stereo、256frame/call。Threshold−18 dB、Ratio4、Knee6 dB、Attack10 ms、Release100 ms、Makeup0 dB、RMS検出10 ms。RmsIirは左右別検出後のMax、他2方式は瞬時Max。元のSilence処理器をbyte一致でコピーした。

各FP modeで自然到達したstateを準備し、各burn-in周回と本測定を同じ到達stateのcloneから始める。burn-inは実時間3秒以上、本計測は4秒分の無入力。入力slice・可変状態・出力をblack_boxへ渡す。準備・clone・検査・出力集計は本計時外で、全区間出力配列への書込みを含む。

MXCSRは各プロセスで保存・設定し、DSPと状態検査の後、JSON整形前に保存値へ復帰して全bit一致を検査する。FTZ/DAZの制御bitと、その後の算術でも更新され得る例外status bitを区別する。

診断時だけFTZ/DAZを無効にし、保存値を型変換や比較で0と誤認しない。全12条件の準備値・subnormal分類は既存120秒記録と一致し、計時した全出力は±0のbit判定で確認した。state_bytesは処理対象Compressorの所有量で、測定用の準備cloneや観測配列とは分けた。

## 平均CPU

12条件をブロック内shuffleした10ブロック、間隔5秒、seed2026110609、CPU0。比較は各方式・精度内の6対に固定した。差はFTZ+DAZ−gradual、百分率は対応差平均/参照平均。対応両側t検定・6比較族内Holm補正、95%CIは個別比較の区間である。

[[logs/assets/effects-2026-11-05/dynamics/silence_performance/results/performance.png|alt=平均CPU]]

| 方式 / 精度 | gradual平均 ns/stereo-frame | FTZ+DAZ平均 ns/stereo-frame | 時間差% | 差95%CI ns/stereo-frame | Holm p |
| --- | ---: | ---: | ---: | --- | ---: |
| peaklog-f64 | 57.008098 | 4.880512 | -91.439 | [-52.224785, -52.030387] | 4.4716935e-24 |
| peaklog-f32 | 62.954342 | 4.464163 | -92.909 | [-58.664735, -58.315623] | 1.84895284e-22 |
| rmsiir-f64 | 101.377080 | 5.059442 | -95.009 | [-96.559141, -96.076134] | 5.14247029e-23 |
| rmsiir-f32 | 107.059795 | 4.438408 | -95.854 | [-102.739562, -102.503211] | 7.0133659e-26 |
| gainlinear-f64 | 5.013709 | 4.944964 | -1.371 | [-0.161826, +0.024335] | 0.129108877 |
| gainlinear-f32 | 4.813105 | 4.818343 | +0.109 | [-0.000189, +0.010665] | 0.113752351 |

subnormalが残るPeakLog/RmsIirの4条件では、FTZ+DAZにより平均処理時間が91.4〜95.9%短縮し、4対ともHolm補正後p<0.05だった。通常値で停滞するGainLinearの2条件では有意な差を検出しなかった。

[全12条件の平均・SD・中央値・範囲、全6対の差・t・p・区間・補助診断](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/statistics.md.txt)を保存した。差を検出しないことは同等性の証明ではない。cooldownや補助診断は独立性を保証するものではない。

## 内部状態と適用範囲

[[logs/assets/effects-2026-11-05/dynamics/silence_performance/results/state-classes.png|alt=状態分類]]

| 条件 | 準備stateのsubnormal項目 | 4秒後も全state fingerprint一致 | state bytes |
| --- | --- | --- | ---: |
| peaklog-f64-gradual | reduction[0], reduction[1] | True | 240 |
| peaklog-f64-flush | なし | True | 240 |
| peaklog-f32-gradual | reduction[0], reduction[1] | True | 152 |
| peaklog-f32-flush | なし | True | 152 |
| rmsiir-f64-gradual | detector[0], detector[1], reduction[0], reduction[1] | True | 240 |
| rmsiir-f64-flush | なし | True | 240 |
| rmsiir-f32-gradual | detector[0], detector[1], reduction[0], reduction[1] | True | 152 |
| rmsiir-f32-flush | なし | True | 152 |
| gainlinear-f64-gradual | なし | True | 240 |
| gainlinear-f64-flush | なし | True | 240 |
| gainlinear-f32-gradual | なし | True | 152 |
| gainlinear-f32-flush | なし | True | 152 |

このCPU比は無入力120秒後の状態に対する結果であり、発音中や音源全体のCPU比へ一般化しない。FTZ+DAZは小さい内部値の扱いを変える。同じ無音出力でも状態が異なり、その後の小入力の応答は[既存の無音後試験](Effects-Dynamics-Silence-2026-11-05)と併読する。GainLinearの通常値での丸め停滞とsubnormalは別の現象である。

状態名の[0]/[1]は保存スロットの添字である。今回の共通gain構成では一部の欄を使用しないため、独立した左右gain処理を表すものではない。

## 再現資料

[事前計画](Effects-Dynamics-Silence-Performance-Plan-2026-11-06)・[計画JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/plan.json)・[凍結ソース/binary](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/frozen-manifest.json)・[実行環境と登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/dx09-registration.json)・[全120実行](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/performance.json)・[状態照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/validation.json)・[独立静的レビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/dx09-static-review.json)・[親による統計監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/parent-audit.json)。

[再現archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/reproduction.tar.gz)・[独立展開監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/package-audit.json)・[図表生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/report.py)・[archive監査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/audit_package.py)・[再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/README.md.txt)。

[IntelのFTZ/DAZ説明](https://www.intel.com/content/www/us/en/docs/dpcpp-cpp-compiler/developer-guide-reference/2023-2/set-the-ftz-and-daz-flags.html)に従い、threadの制御値を保存し復帰する。
