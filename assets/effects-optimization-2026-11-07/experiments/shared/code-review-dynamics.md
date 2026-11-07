# Dynamicsとunitハーネスの独立ソースレビュー

対象は最適化作業の固定した`before/{compressor,limiter}`と、初回候補の`after/{compressor,limiter}`。正式計時中にソースを読み取り、差分・不変条件・初期化順序を照合した。

## Compressor

`src/compressor.rs`の差分は、線形振幅への累乗をexp2へ、入力レベルのlog10を定数倍のlnへ、時間係数のexpをexp2へ書き換えたもの。

- `20 log10(peak) = 20 log10(e) ln(peak)`、`10^a = 2^(a log2(10))`、`exp(a)=2^(a log2(e))`なので、実数演算上の曲線は同じ。
- `peak <= lower_gain`の無圧縮分岐が先にあり、無音を対数へ渡さない。下端とknee幅から作る`lower_gain`は正である。
- Attack/Releaseの選択は、従来と同じ`target <= reduction_db`。新しいtargetと旧履歴から同じ順序で履歴を更新する。
- Offは入力をそのまま返し、Off/On切替時のreset規約は同じ。Mix=0も元の入力を維持する。
- 時間0は係数0を直接返し、正の時間は非正の指数のexp2となるため係数は0〜1に収まる。
- Threshold/knee、Makeup、Attack/Release、sample rateの係数更新条件と、Stateの所有方法は変わらない。

対数の基数変換により下端付近の判断が数ulp変わる余地はあるが、別の圧縮方式へ変更したものではない。一般の音声誤差と、無音・Off・切替時刻の契約を分けて照合する構成になっている。静的に必須修正は見つからなかった。

## Limiter

`src/limiter.rs`は、単調最大値queueの保存容量を241から256へ丸め、添字をmaskで折り返す。検出窓は`LATENCY + 1 = 241`のまま。

- 期限切れ条件は引き続き`frame.wrapping_sub(index) > 240`。各呼出しでframeが1進むため、前回まで有効なqueueから新たに期限切れになる要素は最大1個。
- queueの値は減少順で、末尾の小さい値と同値を除いてから現在値を追加する。残る時刻は直近241個に限定され、有効要素数は241以下。256個の保存領域を越えない。
- `head + length - 1`は`length > 0`のwhile内だけで使い、空queueで減算しない。maskによる保存位置の変更は、検出対象となる時刻や値を変えない。
- 音声遅延は240、平均履歴は241のまま。剰余を末尾判定へ置き換えた更新も、位置が常に0〜N−1である不変条件から等価。
- OffでもDry/Wet遅延と検出履歴を進め、Off/On切替で信号の時刻を変えない。resetの対象と呼出し条件も同じ。
- release係数は同じ指数のexp2表現。時間0は係数0、正の時間では0〜1となり、最大値を下回らない包絡の更新式を維持する。

### Ceilingの契約

元の`ceiling / (sum / WINDOW)`を`(ceiling × WINDOW) / sum`へ変え、比較も総和の単位へ揃えている。これは一般の音声近似とは別に、上限の契約を確認する必要がある。

出力時刻nのWet音声は入力時刻n−240の値。平均する包絡の241個は、それぞれの検出窓にこの値を含み、包絡は検出最大値以上に保たれる。従って実数演算では`sum >= 241 × abs(wet)`となり、`gain = min(1, ceiling × 241 / sum)`から`abs(output) <= ceiling`が得られる。queueの保存容量変更はこの証明に使う窓長を変えない。

浮動小数点では総和・基数変換・除算の丸めがあり、bit単位で厳密な不等式とは区別する。既存の上限テストは`ceiling + 1e-10`を限度としており、一般音声の相対RMS許容−80 dBへこの契約を緩和しない。ソース上はこの検査が維持され、減衰の省略や出力クリップへの置換もない。

## 新FXの時間パラメータ換算

Compressorはindex 37/38（Attack/Release）、Limiterはindex 36（Release）だけをexp2へ切り替える。0ms・1msまでの専用区間、正規化値1での10,000ms、上限min、整数tickへの往復は維持している。数ulpの換算差を検証するテストは、従来の絶対差判定に追加時間項目限定の相対差2×10⁻¹⁵を加えており、既存音源パラメータの検査全体を緩めていない。

`else { if ... }`は最終clippy時に`else if`へ揃えられる表現だが、DSPの動作や今回の計時条件には影響しない。

## Delay/Reverbのunitハーネス

`harness/unit.py`をconstructor・prepare・パラメータ換算・burn-in・計時区間まで照合した。

- Reverbは`new(48000, p)`後の同一レートprepare、Delayは`new()`→prepare(48000)→set_parameters(p)で準備される。
- Delay Off/Free/Syncは正規化値0/0.5/1に対応する。Syncはconstructorの120 BPM、Division=2（0.5拍）なので250msとなる。Freeも250msの設定。
- 全入力は48kHz・6秒のステレオf64を読込み、長さと有限性を検査する。ファイル読込み・準備・確保は計時前。
- 各burn-in周回はreset→2秒warm→4秒演奏。少なくとも1周を完了し、指定実時間に達した後も最後にreset→2秒warmを行う。
- 本計時はその最終warm直後の4秒だけ。最終状態と出力はblack_boxへ渡し、RAWの書出しと指紋計算は計時終了後。
- RAWは最後のwarm出力2秒と、そこから連続して処理した計時出力4秒を結合するため、状態がつながった6秒となる。
- 256フレーム単位のFloatModeガードは変更前後で同じ。計時中の動的確保は追加しない。

Delay/Reverbのハーネスに必須修正は見つからなかった。報告時のSync条件は120 BPMと明記する。
