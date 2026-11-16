# Reverb：各探索実験の比較図

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[最適化調査](Effects-Optimization-2026-11-07) / [Reverbの要約](Effects-Optimization-Reverb-2026-11-07)

課題ごとの全探索群を、採用しなかった候補も含めて図示した。速度図はコンポーネント単体で、全音源の正式回帰とは区別する。前半の各候補は元draftから独立に比較し、後半の追加候補は図ごとに指定した対照を使う。

初期の適合107比較は同じHolm族。追加段階は各事前計画の族を使う。対応差の線はpointwise 95%CI、緑は補正後に短縮、赤は悪化、適合比較の灰色は差を検出しなかった条件、診断図の灰色は判定対象外を示す。灰色を同等と解釈しない。旧2秒クールタイムの18比較は診断専用と明示し、適合した再測定と別の図にした。

音声と換算の処理時間はそれぞれns/stereo frame、ns/updateで表示する。速度差と音声誤差、履歴メモリ、命令数は別の尺度として扱う。

## 初期候補の規定準拠再測定

初期5候補の同じbinaryを、10ブロック・200 ms以上と最低1周のburn-in・5秒クールタイムで再比較。

![初期候補の規定準拠再測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-batch-04-audio.png)

根拠: [screen-repeat-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-repeat-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 初期候補の診断記録

2秒クールタイムの旧診断。採否の根拠から除外し、後の同一binary再測定と分けて保存。

![初期候補の診断記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-batch-05-audio.png)

根拠: [screen-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## Dampingの指数計算

DampingにもPadéを使った独立候補。f64/f32リングと指数キャッシュの交換条件を比較。

![Dampingの指数計算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-batch-06-audio.png)

根拠: [screen-reverb-pade-cache-damping-reverb-ring-f64-damping-reverb-ring-f32-damping.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-pade-cache-damping-reverb-ring-f64-damping-reverb-ring-f32-damping.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 係数保持・精度・対数換算

Decay係数の保持、f32化、プリワープ倍率保持、追加パラメータ換算。換算処理はns/updateとして音声とは別図。

![係数保持・精度・対数換算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-batch-07-audio.png)

根拠: [screen-reverb-pade-cache-reverb-pade-f32-reverb-pade-split-f32-eq-pade-scale-param-reverb-param-eq.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-pade-cache-reverb-pade-f32-reverb-pade-split-f32-eq-pade-scale-param-reverb-param-eq.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 係数保持・精度・対数換算

Decay係数の保持、f32化、プリワープ倍率保持、追加パラメータ換算。換算処理はns/updateとして音声とは別図。

![係数保持・精度・対数換算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-batch-07-parameters.png)

根拠: [screen-reverb-pade-cache-reverb-pade-f32-reverb-pade-split-f32-eq-pade-scale-param-reverb-param-eq.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-pade-cache-reverb-pade-f32-reverb-pade-split-f32-eq-pade-scale-param-reverb-param-eq.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 出力射影と加算順序

二組の符号和へまとめる射影と帰還の加算順序。f32候補も独立に比較。

![出力射影と加算順序](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-batch-08-audio.png)

根拠: [screen-reverb-pade-projection-reverb-pade-balanced-reverb-pade-projection-f32.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-pade-projection-reverb-pade-balanced-reverb-pade-projection-f32.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 近似式と並列配置

Decay二乗回数、FDNループ分割、EQ tan近似と左右状態配置。元draftからの独立候補。

![近似式と並列配置](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-batch-09-audio.png)

根拠: [screen-reverb-pade8-reverb-pade4-reverb-pade-split-reverb-pade-paired-eq-cache-peak-soa-pade-eq-cache-peak-pade.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-pade8-reverb-pade4-reverb-pade-split-reverb-pade-paired-eq-cache-peak-soa-pade-eq-cache-peak-pade.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 8本の履歴管理の共有

共通の2の冪リングをf64/f32で比較。遅延長と初回到着は同じ。

![8本の履歴管理の共有](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-batch-10-audio.png)

根拠: [screen-reverb-ring-f64-reverb-ring-f32.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-ring-f64-reverb-ring-f32.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## 共通リング上の二乗回数

共通リングとDamping Padéを組み合わせ、Decayの縮小率を8/4へ変更した候補。

![共通リング上の二乗回数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-batch-11-audio.png)

根拠: [screen-reverb-ring-pade8-reverb-ring-pade4.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen-reverb-ring-pade8-reverb-ring-pade4.json) / [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [protocol-audit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)

## Padé[3/3]/4とPadé[2/2]/8の直接選択

同じf64共通リングの係数式だけを比較。3比較のHolm補正で追加短縮が明確でなく、精度余裕の大きい3/3を選択。

![Padé[3/3]/4とPadé[2/2]/8の直接選択](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-pade-direct.png)

根拠: [stage5/comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage5/comparison-summary.json) / [stage5/performance-observations.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage5/performance-observations.json)

## 全候補の通常音声・急変・尾部誤差

各候補の記録した条件中の最大値。参照は元draft。丸印は全区間、×印は尾部全区間。極小の1秒窓は別図で基準RMSとともに扱う。exactは観測差0。

![全候補の通常音声・急変・尾部誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-accuracy-all.png)

根拠: [comparison-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json) / [stage2/audio-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/audio-summary.json) / [stage3/audio-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage3/audio-summary.json) / [stage4/audio-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage4/audio-summary.json)

## 共通リングのメモリ交換条件

共通cursor/validによる短縮と引き換えに、全列の容量を揃える。履歴のbytesのみをMiBへ換算し、State全体の大きさとは区別する。

![共通リングのメモリ交換条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-memory.png)

根拠: [memory.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/memory.json)

## f32の極小尾部と相対誤差

全27条件・3240窓を表示。−80 dBを超える304窓で最も大きい参照RMSも−549.07 dBFSだった。通常区間の誤差と極小分母で拡大する比を区別する。

![f32の極小尾部と相対誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-f32-long-tail.png)

根拠: [long-tail-windows.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/long-tail-windows.csv) / [long-tail-window-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/long-tail-window-summary.json)

## 命令数削減と処理時間の違い

命令数とコードサイズを図示。速度は対応する計時図で判断し、この図だけから高速化を断定しない。

![命令数削減と処理時間の違い](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-assembly.png)

根拠: [assembly-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/assembly-summary.json)

## 強減衰での係数絶対誤差と相対誤差

各式の同じ指数域100万区間を走査した保存値。強減衰では係数自体が小さいため、係数の相対誤差だけで音声誤差を判断せず、絶対差と音声比較を併用する。

![強減衰での係数絶対誤差と相対誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-coefficient-error.png)

根拠: [stage2/coefficient-domain.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/coefficient-domain.json) / [stage3/coefficient-domain.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage3/coefficient-domain.json)

## 225設定での帰還誤差の拡大

各T60で、記録したFs・Damping・Sizeのうち最大となる誤差を表示。図の最大値だけでなく全225条件のCSVを保存している。

![225設定での帰還誤差の拡大](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/reverb-grid-accuracy.png)

根拠: [grid-f32.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/grid-f32.csv) / [grid-pade16.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/grid-pade16.csv) / [stage2/grid-reverb-ring-taylor5.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/grid-reverb-ring-taylor5.csv) / [stage2/grid-reverb-ring-taylor4.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/grid-reverb-ring-taylor4.csv) / [stage2/grid-reverb-ring-decay4.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/grid-reverb-ring-decay4.csv) / [stage3/grid-reverb-ring-pade22-8.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage3/grid-reverb-ring-pade22-8.csv) / [stage3/grid-reverb-ring-pade22-16.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage3/grid-reverb-ring-pade22-16.csv)

## 対数軸の等価換算

追加パラメータを正規化値100001点で比較した最大相対差。音声RMS誤差や処理時間とは単位を分けて示す。

![対数軸の等価換算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/parameter-conversion-error.png)

根拠: [parameter-error.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/parameter-error.json)

## 第2段階：小さい追加変更

空でないassert、長さu32、Taylor、Padé4を第1候補と対応比較。19比較のHolm族。

![第2段階：小さい追加変更](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/reverb-stage2.png)

[全観測](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/performance-observations.json) / [統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/README.md.txt)

## 高レートでの履歴配置

元の独立8遅延線に対し、48/192/384 kHzで共通リングを比較。9比較のHolm族。

![高レートでの履歴配置](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/reverb-high-rate.png)

[全観測](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/high-rate-observations.json) / [統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/README.md.txt)

## 第3段階：充填分岐・加算木・Padé次数

第1候補に対してfilled fast path、balanced sum、Padé[2/2]を独立比較。12比較のHolm族。

![第3段階：充填分岐・加算木・Padé次数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage3/reverb-stage2.png)

[全観測](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage3/performance-observations.json) / [統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage3/README.md.txt)

## 第4段階：定数逆数を明示したTaylor

Taylorの/6・/24を逆数乗算へ変更。命令列で除算削減を確認したうえで、第1候補と計時。6比較のHolm族。

![第4段階：定数逆数を明示したTaylor](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage4/reverb-stage2.png)

[全観測](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage4/performance-observations.json) / [統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage4/README.md.txt)

## 遅延到着と資源上限の境界

最長遅延がリング容量と同じ8192/16384/32768/65536サンプルとなる境界、Size変更、prepare失敗後を合計1,597,440フレーム検査し、同じ係数を使う独立リングとビット一致した。36通りのレート・上限近傍・不正値でprepareの成否も一致した。これらは速度差ではなく、前記メモリ配置変更の機能上の境界確認である。

[リング境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/ring-boundary.json) / [prepare全条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/prepare-boundary.csv)

## 図の再生成

[生成スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/plot_all_experiments.py) / [各図の入力とSHA](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/manifest.json) / [計時群の網羅性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/figures/coverage.json)

図は保存済みのJSON/CSVから生成する。元の計時・音声比較を再実行せずに図だけ再生成できる。

```sh
python3 experiments/reverb-eq/plot_all_experiments.py
python3 experiments/reverb-eq/write_figure_gallery.py
```
