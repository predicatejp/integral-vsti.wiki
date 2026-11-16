# Limiter：制限値を超える単発インパルスへの応答

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[リミッター調査](Effects-Limiter-2026-11-05) / [試作 PR #78](https://github.com/predicatejp/integral-vsti/pull/78)

## 確認する問い

制限値の2倍の単発インパルスに対して、検出最大値・包絡・移動平均・ゲインがどう変化し、先読み遅延後の出力がどう制限されるかを確認する。Releaseの初期値100 msと0 msを比較する。

対象はコミット [`b38b50366e6b18d84c26bd053df2bfe69b8bd79b`](https://github.com/predicatejp/integral-vsti/commit/b38b50366e6b18d84c26bd053df2bfe69b8bd79b) の [`src/limiter.rs`](https://github.com/predicatejp/integral-vsti/blob/b38b50366e6b18d84c26bd053df2bfe69b8bd79b/src/limiter.rs)。このRustコンポーネントを直接コンパイルし、各 `process_sample` の実際の内部状態と戻り値を記録した。

## 条件

| 項目 | 値 |
| --- | --- |
| サンプルレート | 48,000 Hz |
| Limiter | On |
| Ceiling | −1 dBFS、線形値 `C = 0.8912509381337456` |
| Input Gain | 0 dB（線形倍率1） |
| 入力 L | `n=0` の1 sampleだけ `P=2C=1.782501876267491`（+5.0206 dBFS） |
| 入力 R | `n=0` の1 sampleだけ `C`（Lの半分） |
| それ以外の入力 | 0 |
| Release | 0 ms、100 ms |
| 音声遅延 | `D=240` sample = 5 ms |
| 検出・平均窓 | `W=D+1=241` sample |
| 初期状態 | 全履歴0、その後480 sampleの無音を通して入力 |
| 記録範囲 | `n=-480..14400`、各条件14,881行（−10〜300 ms） |
| 時間原点 | 入力インパルスのsampleを `n=0` とする |

浮動小数点の音声信号として上記振幅を直接入力する。Rは入力時点でCeilingと等しく、左右共通のゲインによって最終的に `C/2` となる。値はLimiterコンポーネントの入出力である。

## 初期12 msの各変数

![入力から出力までの各変数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/limiter-impulse-2026-11-10/impulse-detail.png)

図の紫の縦線は遅延後のインパルスが出る5 msを示す。単発インパルスは点と縦線で表示し、実際の幅は1 sampleである。

1. **入力・瞬時ピーク**：Input Gainが0 dBなので入力と増幅後信号は一致し、`peak=max(abs(L),abs(R))` は `n=0` だけ `P`。
2. **maximum・envelope**：最大値窓はインパルスを `n=0..240` に保持する。包絡は即時に `P` まで上がり、`n=241` からReleaseの係数に従って下降する。0 msでは即時0になる。
3. **sum・平均 A**：実装は包絡の241点の総和 `sum` を保持する。図の左軸は説明用に求めた `A=sum/241`、右軸が実装の `sum`。`n=0` に `P/241` へ上がり、5 msに `P` へ到達する。
4. **gain**：平均 `A` が `C` を超える2.5 msから低下し、5 msに0.5となる。ゲイン自体を線形ランプにする方式ではなく、線形に増加する平均の逆数で減衰する。
5. **遅延 wet**：5 msに元の振幅 `P` のインパルスが現れる。
6. **出力**：同じsampleの `gain=0.5` を掛け、Lは `C`、Rは `C/2` となる。両Releaseで出力は一致する。出力インパルスの幅は1 sampleのままで、その他のsampleは0。

## Releaseによる回復の違い

![包絡・平均・ゲインの回復](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/limiter-impulse-2026-11-10/impulse-recovery.png)

| 事象 | Release 0 ms | Release 100 ms |
| --- | ---: | ---: |
| ゲイン低下開始 | n=120、2.500 ms | n=120、2.500 ms |
| 出力インパルス | n=240、5.000 ms | n=240、5.000 ms |
| 最小ゲイン | 0.5（−6.0206 dB） | 0.5（−6.0206 dB） |
| 出力時の `sum` | 429.5829521804645 | 429.5829521804645 |
| 出力時の平均 `A` | 1.782501876267487 | 1.782501876267487 |
| 出力 L | 0.8912509381337476（−1 dBFS） | 0.8912509381337476（−1 dBFS） |
| 出力 R | 0.4456254690668738 | 0.4456254690668738 |
| 最大値窓が0になる | n=241、5.020833 ms | n=241、5.020833 ms |
| ゲインが1へ戻る | n=361、7.520833 ms | n=3688、76.833333 ms |
| Release係数 `alpha` | 0 | 0.9997916883665486 |

時刻はすべて**入力**インパルスからの経過時間。Release=100 msは包絡の下降時定数であり、入力から100 msでゲインが戻る指定ではない。今回の振幅では平均がCeilingを下回る76.833333 msにゲインが1へ戻る。包絡はその後も減衰を続ける。

Release=0 msでも矩形平均の履歴があるため、出力直後にゲインが1へ戻るわけではない。この入力では7.520833 msに復帰し、平均自体は `n=481`（10.020833 ms）で0になる。実装の総和には丸め誤差程度の残差が生じる。

## 変数と式

`x` は入力、`u` はInput Gain適用後、`p` は左右ピーク、`M` は最大値窓、`E` は包絡、`S` は総和、`A` は説明用の平均、`g` はゲイン、`y` は出力とする。

```text
uL,R[n] = xL,R[n] × input_gain
p[n] = max(abs(uL[n]), abs(uR[n]))
M[n] = max(p[n−240], ..., p[n])
alpha = 0                                  (Release = 0)
alpha = exp(−1000 / (Release_ms × 48000))    (Release > 0)
E[n] = max(M[n], M[n] + alpha × (E[n−1] − M[n]))
old_envelope[n] = E[n−241]
S[n] = S[n−1] + E[n] − old_envelope[n]
A[n] = S[n] / 241
ceiling_sum = 241 × C = 214.7914760902327
g[n] = ceiling_sum / S[n]  (S[n] > ceiling_sum)
g[n] = 1                   (S[n] <= ceiling_sum)
wetL,R[n] = uL,R[n−240]
yL,R[n] = wetL,R[n] × g[n]
```

この入力での厳密式は次のとおり。`E` は `n<0` で0とする。

```text
M[n] = P  (0 <= n <= 240), otherwise 0
E[n] = P  (0 <= n <= 240)
E[n] = P × alpha^(n−240)  (n >= 241)
A[n] = (E[n] + E[n−1] + ... + E[n−240]) / 241
```

`0 <= n <= 240` では `A[n]=P×(n+1)/241`。`P=2C` なので最初に `A>C` となるのは `n=120`、遅延信号が現れる `n=240` には `A=P`、`g=C/P=0.5` となる。

## 数値照合・記録

Rustの実測値を上の厳密式から計算した独立の参照と全sampleで照合した。最大絶対差は、最大値窓0、包絡 `2.89×10⁻¹⁵`、平均 `6.89×10⁻¹⁵`、ゲイン `4.89×10⁻¹⁵`、出力L `2.00×10⁻¹⁵`。出力が非ゼロになるのは `n=240` のみで、左右比1:0.5と `output=delayed×gain` は記録値で完全一致した。

環境はLinux x86_64、Rust 1.99.1、`rustc --edition=2024 -O`。描画・式の照合はPython 3.11.2、NumPy 2.4.6、Matplotlib 3.11.2を使用した。原本のモジュールを独立実行するため文書コメントの形式だけを変更し、処理本体はそのまま使用した。

- [条件・対象ソースのSHA-256・数値結果 JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/limiter-impulse-2026-11-10/results.json)
- [Release 0 ms：全sampleのCSV（gzip、約99 KiB）](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/limiter-impulse-2026-11-10/release-0.csv.gz)
- [Release 100 ms：全sampleのCSV（gzip、約711 KiB）](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/limiter-impulse-2026-11-10/release-100.csv.gz)
- [初期応答 PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/limiter-impulse-2026-11-10/impulse-detail.png)
- [回復応答 PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/limiter-impulse-2026-11-10/impulse-recovery.png)

CSVは `n,time_ms,input_l,input_r,peak,maximum,envelope,old_envelope,sum,mean,gain,delayed_l,delayed_r,output_l,output_r` の順。各行は同じ `n` の処理を表す。`delayed_*` と `old_envelope` はその呼出しでバッファから読み出した旧値、状態値はそのsampleの更新後の値である。CSVは浮動小数点値を復元できる桁数で保存した。
