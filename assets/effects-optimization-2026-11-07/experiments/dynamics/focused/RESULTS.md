# Limiter timestamp型とCompressorゼロ減衰省略の全体比較

各候補は第1案から対応するDSPファイルだけを置換した。Limiterはqueue timestampとframeをu64からu32へ変更し、Compressorはreduction_db=0のときexp2を省略する。baselineとcandidateは同じstandard-<effect>.rs名でコンパイルした。

48 kHz、256フレーム、2秒ウォームアップ＋4秒測定、ケースごと100 ms以上のburn-in。10ブロック、ブロック内の前後実行順を無作為化、間隔5秒。全34対を1つのHolm familyとする。単位はns/stereo frame。負の差は短縮。CIは対応差の個別95%信頼区間。

|条件|前平均|後平均|差 %|差95% CI (ns)|Holm p|判定|
|---|---:|---:|---:|---:|---:|---|
|limiter/first/off/sine-mono|20.6090|18.5516|-9.983|[-2.2307, -1.8841]|2.196e-08|faster|
|limiter/first/on/sine-mono|20.7758|18.8720|-9.163|[-2.1256, -1.6818]|3.669e-07|faster|
|limiter/first/off/saw-chords|196.1613|208.5514|+6.316|[-18.1432, +42.9235]|1|not_detected|
|limiter/first/on/saw-chords|195.7547|195.0759|-0.347|[-1.0579, -0.2997]|0.0461|faster|
|limiter/first/on/slow-pad|290.4466|289.1185|-0.457|[-2.5681, -0.0881]|0.4996|not_detected|
|limiter/first/on/idle-pad|6.6194|6.5113|-1.633|[-0.2052, -0.0109]|0.462|not_detected|
|limiter/first/fx/auto-ceiling|247.0437|248.5406|+0.606|[-4.1542, +7.1479]|1|not_detected|
|limiter/first/fx/auto-input-gain|252.8876|247.2614|-2.225|[-17.2622, +6.0098]|1|not_detected|
|limiter/draft/off/sine-mono|19.1502|18.5725|-3.017|[-0.7411, -0.4144]|0.0005523|faster|
|limiter/draft/on/sine-mono|19.4702|18.8882|-2.989|[-0.7675, -0.3964]|0.001254|faster|
|limiter/draft/off/saw-chords|195.5726|194.7671|-0.412|[-1.1601, -0.4508]|0.01105|faster|
|limiter/draft/on/saw-chords|196.5336|195.1550|-0.701|[-1.8823, -0.8748]|0.003374|faster|
|limiter/draft/on/slow-pad|291.3686|288.7251|-0.907|[-3.6733, -1.6136]|0.005146|faster|
|limiter/draft/on/idle-pad|7.0518|6.5746|-6.767|[-0.6270, -0.3273]|0.001214|faster|
|limiter/draft/fx/auto-ceiling|259.1511|249.2889|-3.806|[-13.8296, -5.8948]|0.006165|faster|
|limiter/draft/fx/auto-input-gain|258.4630|247.4328|-4.268|[-12.3421, -9.7184]|4.24e-07|faster|
|compressor/first/off/sine-mono|14.4469|14.4507|+0.027|[-2.3655, +2.3733]|1|not_detected|
|compressor/first/on/sine-mono|22.6496|21.6220|-4.537|[-1.2176, -0.8377]|1.695e-05|faster|
|compressor/first/off/saw-chords|189.4693|188.0384|-0.755|[-3.0011, +0.1392]|0.693|not_detected|
|compressor/first/on/saw-chords|199.3025|197.1772|-1.066|[-4.2134, -0.0371]|0.5618|not_detected|
|compressor/first/on/slow-pad|297.4610|310.5226|+4.391|[-34.4984, +60.6214]|1|not_detected|
|compressor/first/on/idle-pad|4.2765|4.1488|-2.985|[-0.1851, -0.0702]|0.01215|faster|
|compressor/first/fx/auto-threshold|256.3133|256.1561|-0.061|[-0.5820, +0.2677]|1|not_detected|
|compressor/first/fx/auto-makeup|259.1041|258.1773|-0.358|[-2.2008, +0.3471]|1|not_detected|
|compressor/first/fx/auto-mix|256.4945|257.2505|+0.295|[-3.1060, +4.6180]|1|not_detected|
|compressor/draft/off/sine-mono|14.3352|13.2070|-7.871|[-1.2660, -0.9906]|5.149e-07|faster|
|compressor/draft/on/sine-mono|30.2329|21.5865|-28.599|[-11.3877, -5.9051]|0.001254|faster|
|compressor/draft/off/saw-chords|188.1407|187.7119|-0.228|[-0.8055, -0.0519]|0.4499|not_detected|
|compressor/draft/on/saw-chords|219.1298|197.3973|-9.918|[-55.0262, +11.5610]|1|not_detected|
|compressor/draft/on/slow-pad|297.6885|291.2305|-2.169|[-7.3933, -5.5227]|2.142e-06|faster|
|compressor/draft/on/idle-pad|4.2235|4.1505|-1.730|[-0.1460, -0.0001]|0.5618|not_detected|
|compressor/draft/fx/auto-threshold|278.6589|256.8302|-7.833|[-24.3427, -19.3147]|3.407e-07|faster|
|compressor/draft/fx/auto-makeup|280.4973|258.2578|-7.929|[-23.2385, -21.2406]|8.186e-11|faster|
|compressor/draft/fx/auto-mix|275.3358|255.9784|-7.030|[-21.9398, -16.7749]|1.084e-06|faster|

Limiter u32は第1案に対してSineのOff/Onを約10%短縮し、元draftに対しても約3%短縮した。元draftとの8条件では全て有意な短縮、第1案との比較で有意な悪化はなかった。Compressorの省略は第1案のOn Sineとidleを短縮し、その他の条件では差を検出しなかった。

Limiter first/off/saw-chordsなどには大きい単発の時間差があり、対応差の分布が歪んでいる。観測の除外は行わず、全10対を検定とCIに用いた。探索段階の結果として保持し、最終の統合実装は別の正式回帰で評価する。

音声比較では第1案との17条件が全6秒bit一致。元draftに対する測定4秒の最大RMS比誤差はLimiter −280.42 dB、Compressor −301.18 dB、最大絶対誤差はそれぞれ7.99e-15、9.99e-16。Offはbit一致。u32 wrap直前からの5テストも通過した。

生値: results/raw.jsonl、全統計: results/comparisons.json、音声: audio-audit.json、生成器・凍結指紋: prepare.py / manifest.json。
