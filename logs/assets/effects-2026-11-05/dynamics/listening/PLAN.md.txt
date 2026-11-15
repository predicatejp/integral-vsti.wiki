# Dynamics listening comparison

固定方針: 48 kHz stereo、同じプラック／持続コード／低音の3区間を全8ファイルへ収録する。
Dry、Peak log、Peak linear、RMS IIR max-after、RMS window max-after、decoupled、Limiter Box、Inverse Boxを比較する。
Compressorはratio 4、knee 6 dB、attack 10 ms、release 100 ms、makeup 0。Thresholdだけを二分探索する。
Limiterは先読み5 ms、ceiling −1 dB、release 100 ms。Input Gainだけを二分探索する。
入力の5 ms block RMSが−45 dBFS以上のblockをactiveとし、active frame上の平均 `−20 log10(gain)` を6 dBへ合わせる。
Wetは+6 dBを共通に補正し、Limiterのみ設定したInput Gainを出力側で相殺する。
最後にDryを含む8ファイルへ共通の固定trimを適用し、全体の最大sample peakを0.8以下へ置く。
個別RMS正規化は行わない。区間ごとの実測RMS、peak、平均GR、校正過程、補正倍率を保存する。
同じノブ値は同じ時間応答を意味せず、平均GR一致も聴感上の音量一致を意味しない。
CPU測定の追加は行わない。
