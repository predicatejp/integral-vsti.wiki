# EQ：各探索実験の比較図

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[最適化調査](Effects-Optimization-2026-11-07) / [EQの要約](Effects-Optimization-EQ-2026-11-07)

課題ごとの全探索群を、採用しなかった候補も含めて図示した。速度図はコンポーネント単体で、全音源の正式回帰とは区別する。前半の各候補は元draftから独立に比較し、後半の追加候補は図ごとに指定した対照を使う。

初期の適合107比較は同じHolm族。追加段階は各事前計画の族を使う。対応差の線はpointwise 95%CI、緑は補正後に短縮、赤は悪化、適合比較の灰色は差を検出しなかった条件、診断図の灰色は判定対象外を示す。灰色を同等と解釈しない。旧2秒クールタイムの18比較は診断専用と明示し、適合した再測定と別の図にした。

音声と換算の処理時間はそれぞれns/stereo frame、ns/updateで表示する。速度差と音声誤差、履歴メモリ、命令数は別の尺度として扱う。

## Gain操作時の指数関数

Gainのexp2と範囲限定Padéを、元draftから独立に比較。

![Gain操作時の指数関数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-batch-01-audio.png)

根拠: [screen-eq-gain-exp2-eq-gain-pade.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-eq-gain-exp2-eq-gain-pade.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## Shelfのsqrt(A)キャッシュ

sqrt(A)を保持しAを二乗で得る案。元draftからの値であり、既存キャッシュ案との差は別表の対応を参照。

![Shelfのsqrt(A)キャッシュ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-batch-02-audio.png)

根拠: [screen-eq-gain-exp2-root-eq-gain-pade-root.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-eq-gain-exp2-root-eq-gain-pade-root.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 積分器の等価式

v2=s2+g*v1、さらにv1を集約した等価式。命令数の削減と速度差を分けて評価。

![積分器の等価式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-batch-03-audio.png)

根拠: [screen-eq-v2-eq-canonical.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-eq-v2-eq-canonical.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 初期候補の規定準拠再測定

初期5候補の同じbinaryを、10ブロック・200 ms以上と最低1周のburn-in・5秒クールタイムで再比較。

![初期候補の規定準拠再測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-batch-04-audio.png)

根拠: [screen-repeat-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-repeat-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 初期候補の診断記録

2秒クールタイムの旧診断。採否の根拠から除外し、後の同一binary再測定と分けて保存。

![初期候補の診断記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-batch-05-audio.png)

根拠: [screen-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 係数保持・精度・対数換算

Decay係数の保持、f32化、プリワープ倍率保持、追加パラメータ換算。換算処理はns/updateとして音声とは別図。

![係数保持・精度・対数換算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-batch-07-audio.png)

根拠: [screen-reverb-pade-cache-reverb-pade-f32-reverb-pade-split-f32-eq-pade-scale-param-reverb-param-eq.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-pade-cache-reverb-pade-f32-reverb-pade-split-f32-eq-pade-scale-param-reverb-param-eq.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 係数保持・精度・対数換算

Decay係数の保持、f32化、プリワープ倍率保持、追加パラメータ換算。換算処理はns/updateとして音声とは別図。

![係数保持・精度・対数換算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-batch-07-parameters.png)

根拠: [screen-reverb-pade-cache-reverb-pade-f32-reverb-pade-split-f32-eq-pade-scale-param-reverb-param-eq.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-pade-cache-reverb-pade-f32-reverb-pade-split-f32-eq-pade-scale-param-reverb-param-eq.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 近似式と並列配置

Decay二乗回数、FDNループ分割、EQ tan近似と左右状態配置。元draftからの独立候補。

![近似式と並列配置](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-batch-09-audio.png)

根拠: [screen-reverb-pade8-reverb-pade4-reverb-pade-split-reverb-pade-paired-eq-cache-peak-soa-pade-eq-cache-peak-pade.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-pade8-reverb-pade4-reverb-pade-split-reverb-pade-paired-eq-cache-peak-soa-pade-eq-cache-peak-pade.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 全候補の通常音声・急変・尾部誤差

各候補の記録した条件中の最大値。参照は元draft。丸印は全区間、×印は尾部全区間。極小の1秒窓は別図で基準RMSとともに扱う。exactは観測差0。

![全候補の通常音声・急変・尾部誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-accuracy-all.png)

根拠: [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [stage2/audio-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/audio-summary.json) / [stage3/audio-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage3/audio-summary.json) / [stage4/audio-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage4/audio-summary.json)

## 命令数削減と処理時間の違い

命令数とコードサイズを図示。速度は対応する計時図で判断し、この図だけから高速化を断定しない。

![命令数削減と処理時間の違い](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/eq-assembly.png)

根拠: [assembly-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/assembly-summary.json)

## 対数軸の等価換算

追加パラメータを正規化値100001点で比較した最大相対差。音声RMS誤差や処理時間とは単位を分けて示す。

![対数軸の等価換算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/parameter-conversion-error.png)

根拠: [parameter-error.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/parameter-error.json)

## 第2段階：有理式の正規化

P/Qを正規化まで分けて保持するEQ案。対照は第1候補で、追加Stateと速度の交換条件を検査。

![第2段階：有理式の正規化](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/eq-stage2.png)

[全観測](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/performance-observations.json) / [統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/README.md.txt)

## 図の再生成

[生成スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/plot_all_experiments.py) / [各図の入力とSHA](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/manifest.json) / [計時群の網羅性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/coverage.json)

図は保存済みのJSON/CSVから生成する。元の計時・音声比較を再実行せずに図だけ再生成できる。

```sh
python3 experiments/reverb-eq/plot_all_experiments.py
python3 experiments/reverb-eq/write_figure_gallery.py
```
