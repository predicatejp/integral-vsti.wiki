# VST3のオートメーション対象をブロックごとに判定する

2026-12-14 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

ブロック先頭にMasterの変更が1点ある場合は平均処理時間が **1.59%**、MasterとPanを同時に補間する場合は **1.20%** 短縮した。5ケースのうち、この2ケースでHolm補正後に有意な短縮を検出した。同時32音を含む残り3ケースでは差を検出できなかった。全5ケースで出力波形が一致した。

## 処理の変更

変更前は、ノートイベントで区切られた区間に入るたびに、全136パラメーターのフラグから変更対象を集め直していた。同時32音の場合は長さ0の区間にもこの処理があり、末尾の区間を含めて1ブロックで33回、計4,488項目を調べていた。

変更後はホストのキューを列挙するときに、最初の有効な変更点を確認したパラメーターのビットを立てる。この情報を同じ `process` 内の全区間で使う。変更点の読み取り位置と補間値は、各サンプルの時刻に従って進む。同じIDのキューが複数ある場合は従来どおり最初のキューを採用し、そのキューに有効な点がなければ対象から外す。

## 測定結果

時間の単位はステレオ1サンプル当たりのns。差はブロックごとの変更後 − 変更前の平均で、負の値が短縮を表す。変化率の分母は変更前の平均。95%信頼区間は各ケースの対応差に対する補正前の区間。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 変更なし | 12.695 | 12.762 | +0.067 | +0.53% | [−0.513, +0.648] | 0.8121 |
| 同時32音 | 306.320 | 298.800 | −7.520 | −2.45% | [−18.425, +3.385] | 0.4956 |
| 先頭1点 | 27.006 | 26.577 | −0.429 | −1.59% | [−0.559, −0.298] | 0.00000751 |
| 複数キュー | 51.929 | 51.304 | −0.625 | −1.20% | [−1.013, −0.237] | 0.01272 |
| 中央で波形切替 | 35.241 | 34.650 | −0.591 | −1.68% | [−2.046, +0.865] | 0.8121 |

![5ケースの処理時間の平均差と95%信頼区間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/vst3-automation-mask-2026-12-14/timing.svg)

同時32音は20組中19組で短縮したが、13組目と15組目の対応差がそれぞれ−73.19 ns、+69.05 nsと大きく、平均差の信頼区間は0をまたいだ。変更なしと波形切替でも差の方向は確定できない。

対応のある両側t検定は、各組の差が独立でおおむね正規分布に従うことを前提とする。先頭1点を除く4ケースでShapiro–Wilk検定のp値が0.001未満となり、波形切替では差のラグ1相関が−0.47だった。複数キューは全20組で短縮した一方、13組目の差が−3.99 nsと大きい。効果の大きさや他の環境での再現性の解釈には注意を要する。

## 条件と再現手順

- 変更前は [main の 1ca5cab](https://github.com/predicatejp/integral-vsti/commit/1ca5cab680b8785dccdc93f855f75c47cbba20d1)、変更後は [9da53a3](https://github.com/predicatejp/integral-vsti/commit/9da53a3f71bd70079efe08c5bcd0eed9c6805fe7)。両方とも作業ツリーにソース変更のない状態で、共通の[計測コード](https://github.com/predicatejp/integral-vsti/blob/9da53a3f71bd70079efe08c5bcd0eed9c6805fe7/benchmarks/vst3.rs)を使用した。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6に固定。Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル、ステレオfloat64。VST3のイベントと変更キューの読み取り、音源処理、出力バッファへの書き込みを含む。音源準備2秒分と演奏4秒分を1周以上処理し、再初期化後の最終準備を含め実時間10 ms以上のウォームアップを経て4秒分を計測した。
- 2026-12-14 00:16:19〜00:18:15（日本時間、ビルドを含む）。20ブロックのそれぞれで5ケース×変更前後の10実行を無作為に並べた。seedは `20261214`、ブロック間は5秒。全200実行を使い、5ケースにHolm補正を適用した。有意水準は5%。
- 測定区間の左右全サンプルで、変更前のRMSに対する誤差RMSの比は全ケースで0（許容上限10⁻⁴）。別途、同条件で各ケースの192,000フレームを出力し、変更前後でバイト単位の一致も確認した。

変更後の作業ツリーで[計測用Python環境](https://github.com/predicatejp/integral-vsti/blob/9da53a3f71bd70079efe08c5bcd0eed9c6805fe7/benchmarks/README.md)を有効にして実行する。

```sh
git worktree add --detach target/perf-before 1ca5cab680b8785dccdc93f855f75c47cbba20d1
python3 scripts/bench-standard.py --before target/perf-before --after . \
  --case vst3- --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 20261214 --cooldown-seconds 5 --burn-in-ms 10 \
  --output target/performance/paired.json
```

[実行順・時刻・測定値・統計量（JSON）](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/vst3-automation-mask-2026-12-14/paired.json) · [図（SVG）](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/vst3-automation-mask-2026-12-14/timing.svg)

JSONのコンパイラー出力先は作業ディレクトリを `<work>` に置換した。各実行の開始・終了時刻は測定開始からの相対時間（ns）。
