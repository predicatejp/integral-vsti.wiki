# RV18: 出力crossfadeの入力FFT・履歴共有

2つの固定stereo IR bankを、同じ入力履歴で常時処理する。出力sample時刻nの重みa[n]を用い、`y[n]=(1−a[n])y0[n]+a[n]y1[n]`で混合する。

- Independent: 凍結RV09由来のConvolverを2個所有し、各bankが入力FFT・FDL・積和・逆FFT・OLA状態を持つ。
- Shared: 左右2本の入力FFT・FDLを共用し、4本のIR（bank×channel）、bank別の周波数積和・逆FFT・OLA出力を保持する。FFT planとscratchも共用する。

bank b、入力block mについて `S_b,m[k]=Σ_j H_b,j[k] X_m−j[k]`。Xの生成・履歴はbに依存せず共有できる。各Sの逆FFTと前blockのOLA尾部はbankごとに保持する。これは[Wefers (2015), §4.4.1 pp.95–96](https://publications.rwth-aachen.de/record/466561/files/466561.pdf)の出力crossfadeで入力変換を共用する構成に対応する。同書§5.7 p.142は一様partition方式への適用も説明する。本試作はOLAを使い、bankごとの保存尾部を独立して維持する。

両入口は現在入力を蓄積しながら前partition出力を返し、追加の信号遅延は同じPサンプル。a[n]はその遅延後の出力sample時刻へ適用する。両bankの履歴は最初から進め、IR係数を途中交換したり新bankの履歴を空にしたりしない。同じIR・履歴を別の計算構成で処理する比較である。

## 性能の事前条件

P=64/256/1024、IR長8192/96000の6組、各Independent/Sharedの12ジョブ。左右異なるIRをbankごとに2本用意し、計4IR。f64、48 kHz、256frame callback、2秒準備後の4秒分を生成する。入力は固定seedのprogram、準備中の重み0から測定4秒の全区間で重みを0→1へ線形に変える。重みと入力は準備段階で確保する。両bankは準備中も全測定区間も計算を続ける。

3秒以上の実時間burn-in、10ブロック、5秒cooldown、seed2026110618。全12ジョブを各block内で無作為化し、6対応比較のt検定・個別95%CI・Holm補正を行う。計時内の割当・hash・I/Oはない。全測定区間の出力を保存し、終了後にchecksum/peak/RMSを算出する。所有メモリは構造体・IR係数・FFT plan・FDL・scratch・OLAを含み、共有の入力／重み／出力配列を除く。

## 音響・境界

3rate（44.1/48/96kHz）×P3種×IR2長×同一／別IR×fade開始offset0/31/P−1・長さ0/64/1024の3組×callback1/127/256/511、計432条件。2048frameのprogram後に全IR尾部と3P以上の0入力を含め、全左右sampleのbit一致を確認する。0長fadeは境界での重み切替である。IR96000/P1024は最後のIRpartitionが部分長になる。

独立SciPy参照は各bank・各channelを`fftconvolve`し、Pサンプル遅延後に同じ重みを掛ける。3rate×P3種×IR2長×program／左impulse×2方式、計72出力を全尾部込みで比較する。波形と指標は音量再正規化せず保存する。

## 再現

調査ルートから実行する。

```sh
sh reverb/ir_crossfade_share/build.sh
reverb/ir_crossfade_share/effects validate > reverb/ir_crossfade_share/results/validation.jsonl
python3 reverb/ir_crossfade_share/analyze.py
```

Rust 1.99.1、edition2024、opt-level3、panic=abort、codegen-units16、generic x86-64。Python 3.11、NumPy2.4.6、SciPy1.17.1、Matplotlib3.11.2。

追加枠の環境記録はアーカイブ内の`common/extension-environment.json`を参照する。変更せずに使用した共通runnerが測定JSONへ埋め込む`environment`は初回調査時の記録であり、追加枠の実行時刻・環境と対応付けて読む。

性能は専用の静穏区間で次の共通runnerを実行する。

```sh
python3 common/run_blocks.py reverb/ir_crossfade_share/plan.json reverb/ir_crossfade_share/results/performance.json
python3 reverb/ir_crossfade_share/performance.py
python3 reverb/ir_crossfade_share/report.py
```

保存済みの結果を再生成する場合は共通runnerの行を実行せず、同梱した`results/performance.json`から図表を生成する。独立監査には、取得したアーカイブ自体も`reverb/ir_crossfade_share/results/reproduction.tar.gz`へ置き、`python3 reverb/ir_crossfade_share/audit.py`を実行する。別の一時ディレクトリへ展開し、ソース照合・ビルド・全音響条件・統計の独立再計算・保存した図表と本文の一致を確認する。

入力FFTは4回から2回、bank別の逆FFTは4回のままになる。IR積和・OLA・出力混合も維持する。重みの和が1でも、異なるIR間の相関と位相により混合音の実効値は変わる。入力FFT削減率を全CPU削減率と同一視しない。
