# C14: 同位相32音・最大音量での長いAttack比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題

Envelopeやフィルタの微小な数値差は、多数の同位相Voice・高いゲイン・共振で増幅される。通常音量の比較に加え、誤差を拡大する条件で固定main 27ecc45と0faf609の系列生成を比較した。

## 条件と結果

32 Voiceを同位相で鳴らし、3発振器とMasterを最大音量、Q=10、長いAttackとする。5音域×44.1/48/96 kHzの15条件を各12秒生成した。全出力を時刻・振幅の調整なしで比較し、f64とf32換算後の最大絶対差はいずれも0、全出力は有限だった。

参照音声の最大ピークは107586.102。これは誤差の増幅を調べる検証用の設定である。

[[logs/assets/optimization-12h-2026-11-04/C14-coherent-attack/absolute-error.png|alt=最大絶対誤差15条件]]

[[logs/assets/optimization-12h-2026-11-04/C14-coherent-attack/worst-error.png|alt=比較波形と差分]]

## 再現資料

[共通の再現手順](Optimization-12h-Reproduction-2026-11-04)のaudio_compare.pyへcoherent-attack-series-main.rsを--main-sourceで指定し、--seconds 12、--rates 44100 48000 96000を渡す。比較元は固定main、候補はcandidate.patchを適用する。

- [audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C14-coherent-attack/audio.json)
- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C14-coherent-attack/candidate.patch)
- [coherent-attack-series-main.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C14-coherent-attack/coherent-attack-series-main.rs)
