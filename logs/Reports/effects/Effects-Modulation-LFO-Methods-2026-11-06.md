[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

# DM18: Chorus／Flanger内の正弦LFOの計算方法

同じ意図した位相軌跡を、直接sin・1/4周期LUT・2D rotation・既存の全周期LUTで生成し、エフェクト全体の費用と出力差を比較する。一次資料は Julius O. Smith, *Physical Audio Signal Processing*, [Digital Sinusoid Generators](https://dsprelated.com/freebooks/pasp/Digital_Sinusoid_Generators.html)。同資料の2D rotation（coupled form）に対応する式を独立に記述した。modified coupled formやdirect-form resonatorは別の方式である。

## 式と時刻

- Direct: `v[n]=sin(2πp[n])`、`p[n+1]=(p[n]+Δ[n]) mod 1`。
- LUT: Directと同じf64位相を持ち、象限対称性で1/4周期へ折り返す。1024区間・1025個のf64値を線形補間する。端点は厳密に0と1。表はEffectごとに8,200 B。
- Full LUT: 元DM01と同じ4096区間・4097個のf64値、全周期を線形補間する。32,776 B。
- 2D rotation: `v[n]=s[n]`、`s[n+1]=s[n]cosω+c[n]sinω`、`c[n+1]=c[n]cosω−s[n]sinω`、`ω=2πΔ[n]`。どちらの右辺も更新前の状態を使う。Rate変更でsinω/cosωを再計算し、s/cは保持する。再正規化・位相の周期的リセットは行わない。

すべて現在値を生成してから位相状態を更新する。Rate変更sampleで現在の値は跳ばず、そのsampleの更新から新しい増分が使われる。

## 比較条件

x86_64のMXCSR制御を0x1f80（FTZ/DAZ off、round-to-nearest）へ設定し、終了時に元へ復帰する。

48 kHz・stereo f64・256frame、2秒準備＋4秒測定音声、wall burn-in3秒、10ブロック、5秒間隔。Chorus2/4、Flanger1の3設定×固定／Rate操作×4方式の24jobs。Direct→Quarter、Direct→Rotation、Full→Quarterの18対応比較へHolm補正、初回seed2026110618、完了した再実行DM18-R1のseed20261106180。初期化のsin/cosや表の生成は計時外、Rate操作中の再計算は計時内。入力と全出力は事前確保し、同じ全区間音声とblack_boxを使う。

Chorusは20±2ms、基準0.7Hz、tap比率1/.83/1.19/.67、tap位相k/K、feedback0。Flangerは2.5±2ms、基準0.25Hz、feedback.7。Mixは.5、音声補間は元DM01の4点Lagrange/Farrowを固定する。Rate操作は4秒周期の三角形で基準値の0.5〜2倍、絶対sample番号の64sample境界で更新し次の境界まで保持する。ホストblock分割はこの時刻を動かさない。

4つのLFO slotを全方式で確保する。Direct/LUTの状態は位相と増分、Rotationはsin/cos状態と2係数。`state_bytes`はEffect本体・遅延線・所有LUTを含み、観測用入出力配列を除く。Wetの意図した遅延はエフェクトの設定であり、Dryに追加するlatencyは0。CPUはこの新ハーネス内の対応比較とし、旧DM01の絶対時間と直接引き算しない。

## 音響と長時間

44.1/48/96kHz、既存programと18kHz toneの144出力を10秒生成し、先頭2秒を除いてDirectに対する108差分とQuarter−Fullの36差分を測る。スペクトルは48kHzの最終262144sample、Hann、左ch、片側振幅として表示する。差分は同じ意図したLFOの評価誤差であり、変調による全aliasの指標ではない。

長時間は48kHz・0.1/.7/5Hz・固定／同じRate操作の6条件を1時間進め、毎秒の位相・振幅・波形誤差を保存する。参照は同じ離散増分の補償和で、誤差最大値はチェックポイント上の最大値である。Rotation固有の丸めドリフトとDirectの位相累積丸めを分ける。

```sh
sh delay_modulation/lfo_methods/build.sh
python3 delay_modulation/lfo_methods/analyze.py
python3 common/run_blocks.py delay_modulation/lfo_methods/recovery-plan.json delay_modulation/results/lfo-methods/performance.json
python3 delay_modulation/lfo_methods/report_recovery.py
```

保存済み結果の再現ではCPU計測行を省き、archive中のperformance.jsonからreportを生成する。コンパイラとソース・実測binaryのSHAはmanifestへ保存する。Rustコードと解析コードはAGPL-3.0-only、著作権者Yusuke Oda。元DM01由来部分の指紋はsource-origins.jsonに記録した。
