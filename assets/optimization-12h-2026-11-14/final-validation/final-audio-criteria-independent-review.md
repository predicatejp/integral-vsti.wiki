# R21および最終音声判定の独立レビュー

レビュー対象: `master-rounding-grid.rs`, `run-master-rounding-grid.py`, `harness-coherent-volume/audio-main.rs`, `harness/check-audio-rms.py`, `check-vst-final-c36-audio.py` とR21の保存結果。

## 件数と計算

- GUI720値（−59.9〜+12.0 dB、0.1 dB刻み）と固定seedの10,000値で10,720設定。6波形×48,000 frame×10,720設定×2 OS = 6,174,720,000組。12行の各controls/samples/pairsと総数を独立に照合した。
- 波形と音量設定の各組に対して `sqrt(sum(error^2)/48000)` を計算し、その最大値を保持している。複数の音量設定や波形を一括平均した値ではない。dBFSはFS=1として20 log10を用いる。
- f64で音量を掛けてからf32へ変換し、前後のf32をf64へ戻して差を求める手順は製品の出力丸め順序と一致する。最大差とRMSを別々に保存している。

## 左右同値の前提

元波形の設定はPan=0、Width=0、Unison=1、Noise/Modなし、Phase=Zeroであり、各Oscillatorの信号に左右とも同じ係数1を掛ける。左右のSVFは同じ係数・初期履歴で同一入力を処理する。Effects/EQ/LimiterはOffで、後段の純遅延とMaster倍率も左右共通である。そのため、この6条件では左右が同値となり、左のみのR21計算は両channelの結果を代表する。これは今回の固定設定に対する性質であり、一般のステレオ設定へ拡張していない。

## 最終検査の判定

`harness/check-audio-rms.py` はf64差とf32丸め後の差をそれぞれaxis=0でchannel別にRMS化し、その最大値<=1e-4を各case・rateで判定する。左右平均や複数条件平均による救済はない。全サンプルの有限性、サイズ、無音の維持を別途確認し、peakは診断値として残す。

実VST用 `check-vst-final-c36-audio.py` も実際のkSample32/kSample64出力を別々に生成し、各channelの絶対RMS<=1e-4を条件ごとに判定する。時間合わせ・振幅合わせは行わない。

## 数値の再計算

- linux: 最悪f32 RMS=5.57172197983e-07 (-125.08 dBFS)、peak=0.0001220703125 (-78.27 dBFS)。
- windows: 最悪f32 RMS=4.45737758386e-06 (-107.02 dBFS)、peak=0.0009765625 (-60.21 dBFS)。

R21の件数・計算式・記載値および最終checkerのchannel別RMS判定は整合している。
