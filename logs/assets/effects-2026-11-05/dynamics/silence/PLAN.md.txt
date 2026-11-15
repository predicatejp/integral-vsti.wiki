# 無入力へ移行した状態の確認

48kHz、Compressor 6方式 × f64/f32、Limiter Box/InverseBox × f64/mixed。
初期入力DC1を1秒処理後、完全0を120秒継続する。1秒ごとにdetector、reduction、gain、移動和を記録し、各数値型でsubnormalか判定する。
次に1e−5のDCを0.25秒処理し、同じパラメータの新規個体との差を測る。
Compressorは既定T−18/R4/K6/A10/R100/Makeup0、RMS時定数10ms、window20ms。RMSのStereoLinkはmax-after、その他max。
LimiterはD5ms/C−1dB/InputGain6dB/Release100ms。
同じ試験をIEEE gradual underflowとx86 FTZ+DAZの2条件で行い、実行時MXCSRを記録する。
処理式を変更せず、固定sourceに読み取り専用の状態抽出を付加する。性能計測は別の事前計画で扱う。
