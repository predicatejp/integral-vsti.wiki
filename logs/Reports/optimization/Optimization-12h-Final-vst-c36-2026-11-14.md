# 最終実装の実VST3経路比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

固定main `d937f28ad00e755a1aefd7c0c01dd967464a630a` と最終実装C36 `e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80` のrelease cdylibを、同一のSDK C++入力プローブから直接呼び出して比較する。公開用commitは `94aa1ab3cb7e8263e5b4f9422c38e535a8016528`。同じ変更をmainから1コミットにまとめたもので、main差分のbyte一致を確認済みである。測定メタデータは実際にビルドしたC36のcommitを保持する。DSP内部の標準41ケースと別の補助検証として、実際のVST3 `IAudioProcessor::process`、キュー配送、出力書込みを含む時間を測った。

![実VST3経路の時間比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36.svg)

## 測定条件

- Linux x86_64、およびWindows x86_64 MSVCの静的UCRT版をWine 11で実行。48 kHz、256 frame/block、2秒分の音源準備、4秒分の測定音声。
- 10ブロック。各ブロックで前後×6ケースを無作為に並べ、ケースごとに10 ms以上かつ全入力1巡以上のburn-inを行う。ブロック間は5秒休止。速度測定はCPU0へ固定し、他のビルド・数値検証と排他する。
- 対応のある両側t検定、自由度9、Holm補正後p<0.05で判定。各OSの6条件全体を補正対象とする。全試行・時刻・入力とDLLのSHA256を保存した。
- Pitch単音、Pitch四和音、Volume単音、Pitch+Volume、Reverb Mix、無変更単音の6条件。PitchはVST3キューから与え、正規化値の線形補間を含む。音色設定は0サンプルのパラメーターフラッシュで反映する。

## 性能結果

単位はns/stereo frame。平均±標準偏差を示す。時間差は最終版−main。95% CIは条件別の対応差の信頼区間であり、多重性補正は判定用のp値へ適用する。

| OS | ケース | main | 最終版 | 差 | 差の95% CI | t | Holm p | 判定 |
| --- | --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| linux | pitch-mono | 106.816±3.898 | 43.512±1.064 | -63.304±4.051 | [-66.203, -60.406] | -49.413 | 5.71e-12 | 短縮 |
| linux | pitch-poly | 404.034±1.342 | 214.082±0.590 | -189.952±1.505 | [-191.029, -188.875] | -398.992 | 1.19e-19 | 短縮 |
| linux | volume-mono | 103.500±1.149 | 61.670±0.359 | -41.830±1.260 | [-42.731, -40.929] | -105.018 | 9.8e-15 | 短縮 |
| linux | pitch-volume | 118.897±0.375 | 75.111±0.457 | -43.786±0.453 | [-44.110, -43.462] | -305.735 | 1.09e-18 | 短縮 |
| linux | reverb-mix | 287.081±2.925 | 135.868±0.375 | -151.213±2.936 | [-153.313, -149.112] | -162.861 | 2.52e-16 | 短縮 |
| linux | constant-mono | 24.045±4.559 | 15.016±0.196 | -9.028±4.529 | [-12.268, -5.788] | -6.303 | 0.00014 | 短縮 |
| windows | pitch-mono | 135.742±0.339 | 66.342±0.117 | -69.400±0.381 | [-69.673, -69.127] | -575.543 | 2.2e-21 | 短縮 |
| windows | pitch-poly | 427.244±0.640 | 238.812±0.211 | -188.432±0.677 | [-188.916, -187.948] | -879.873 | 8.05e-23 | 短縮 |
| windows | volume-mono | 131.121±0.252 | 60.544±0.158 | -70.577±0.293 | [-70.786, -70.367] | -761.715 | 2.36e-22 | 短縮 |
| windows | pitch-volume | 162.527±0.321 | 101.829±0.282 | -60.698±0.436 | [-61.011, -60.386] | -439.810 | 1.65e-20 | 短縮 |
| windows | reverb-mix | 307.315±0.264 | 136.531±0.290 | -170.784±0.291 | [-170.992, -170.575] | -1852.788 | 1.19e-25 | 短縮 |
| windows | constant-mono | 22.183±0.239 | 14.643±0.147 | -7.540±0.300 | [-7.754, -7.326] | -79.521 | 3.98e-14 | 短縮 |

## 同じVST3経路の音声精度

性能測定とは別に、同じ6条件の実際のfloat32/float64出力を4秒ずつ保存して比較した。時刻・振幅の補正は行わず、ケースごとの左右各channelに対して絶対誤差RMS<=1e−4（−80 dBFS、FS=1）を判定する。左右や異なる条件を一括平均しない。比較した一時音声は削除し、各音声のSHA256と統計量を残した。

| OS | 実際のVST出力型 | 条件数 | bit一致の条件数 | 最大channel RMS | 最大peak | RMS判定 |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| linux | float32 | 6 | 6 | 0 | 0 | 合格 |
| linux | float64 | 6 | 4 | 2.0379898e-17 | 1.110223e-16 | 合格 |
| windows | float32 | 6 | 6 | 0 | 0 | 合格 |
| windows | float64 | 6 | 4 | 1.6596556e-17 | 1.110223e-16 | 合格 |

## ABI回帰検査

最終C36のテストソースから別途SDK C++プローブをビルドし、LinuxとWindowsの最終ライブラリに対してProgram/Pitch試験をfloat32/float64の両方で実行した。Program・Pitch・Pitch Range・通常パラメーターの同位置／別位置の更新、途中のNoteイベント、0サンプルのフラッシュを含む検査に通過した。テストヘッダー・プローブ・最終ライブラリのSHA256と両OSのログを保存した。

再現用ソース、全ブロック測定値、ケース別音声統計、ABI検査のメタデータは添付資料から確認できる。

## 再現資料

- [実VST3経路の固定main対最終版比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/measurements.json)。
- [vst-pitch-probe.cpp](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-pitch-probe.cpp)。
- [vst-pitch-probe-windows.cpp](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-pitch-probe-windows.cpp)。
- [vst-audio-probe-linux.cpp](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-audio-probe-linux.cpp)。
- [vst-audio-probe-windows.cpp](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-audio-probe-windows.cpp)。
- [run-vst-final-c36-linux.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/run-vst-final-c36-linux.py)。
- [run-vst-final-c36-windows.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/run-vst-final-c36-windows.py)。
- [build-vst-final-baseline.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/build-vst-final-baseline.py)。
- [build-vst-final-c36.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/build-vst-final-c36.py)。
- [build-vst-final-c36-abi.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/build-vst-final-c36-abi.py)。
- [check-vst-final-c36-audio.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/check-vst-final-c36-audio.py)。
- [vst-final-c36-linux.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36-linux.json)。
- [vst-final-c36-windows.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36-windows.json)。
- [vst-final-c36-linux.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36-linux.wallclock.json)。
- [vst-final-c36-windows.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36-windows.wallclock.json)。
- [vst-final-c36-audio-linux.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36-audio-linux.json)。
- [vst-final-c36-audio-windows.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36-audio-windows.json)。
- [vst-final-c36-abi-metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36-abi-metadata.json)。
- [vst-final-c36-linux-abi.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36-linux-abi.log)。
- [vst-final-c36-windows-abi.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/vst-final-c36-windows-abi.log)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Final-vst-c36/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
