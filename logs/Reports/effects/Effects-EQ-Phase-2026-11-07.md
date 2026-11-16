# 現行EQの位相周波数特性

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[EQ試作](Effect-Prototypes-EQ-2026-11-06) · [方式比較](Effects-EQ-2026-11-05)

現行の[EQ実装](https://github.com/predicatejp/integral-vsti/blob/5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d/src/eq.rs)について、**EQ入力に対するEQ出力の位相**を示す。サンプルレート48 kHz、各パラメータを固定した応答。横軸は周波数、縦軸は度数で、正は位相の進み、負は遅れ。

![EQ単独の位相周波数特性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/eq-phase.png)

[PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/eq-phase.png) · [SVG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/eq-phase.svg) · [曲線のCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/phase.csv)

## 各帯域の読み方

左上・右上・左下はそれぞれLow shelf・Peak・High shelf単独。基準周波数1 kHz、Gainは±12 dB、Peak Q=1、棚型の傾斜は実装の固定値とする。

| Gain=＋12 dB | 位相の特徴 | 代表値 |
| --- | --- | ---: |
| Low shelf | 基準周波数付近で遅れる | 1 kHzで−52.967° |
| Peak | 中心より下で進み、上で遅れる | 618.58 Hzで＋36.761°、中心で0°、1614.31 Hzで−36.761° |
| High shelf | 基準周波数付近で進む | 1 kHzで＋52.967° |

同じ絶対値のマイナスGainでは位相の符号が反転する。全Gain=0 dBではEQ全体の位相は全周波数で0°となる。Qを高くするとPeakの位相変化は中心周辺へ集中する。

右下はLow=120 Hz/＋6 dB、Mid=1200 Hz/−8 dB/Q1.2、High=7000 Hz/＋4 dBの例。破線は各帯域、黒線は3段合成であり、直列接続の位相は各段の和になる。合成の位相は120 Hzで−31.832°、1,200 Hzで＋0.224°、2,000 Hzで＋28.434°、7,000 Hzで＋25.370°。

## 位相方式と計算

固定設定では最小位相IIRとなる。各段の極と零点は安定側にあり、振幅の増減に伴って位相も変わる。位相が0°の点でも、その周辺で位相が変化していれば群遅延は0とは限らない。群遅延は位相の傾きから求める量である。

実装の帯域別係数をそのまま使い、$s=j\tan(\pi f/f_s)/g$ として次の複素応答を計算した。

$$
H(f)=\frac{m_0s^2+(m_0k+m_1)s+(m_0+m_2)}{s^2+ks+1}
$$

位相は $\arg H(f)$、3帯域の応答は各 $H(f)$ の積。$g,k,m_0,m_1,m_2$ の設計式は[試作の係数表](Effect-Prototypes-EQ-2026-11-06#処理配置と方式)に対応する。

## 実装との照合

現行Rustソースを直接コンパイルし、6つの単帯域設定・3段合成・全Gain=0 dB・Offの計9条件で131,072サンプルのインパルス応答を生成した。矩形窓のFFTで20 Hz〜20 kHzの複素応答を照合し、解析式との差は最大8.30×10⁻¹⁵、位相差は最大1.27×10⁻¹³度だった。左右は一致し、全Gain=0 dBとOffは単位インパルスそのものに一致した。

[照合結果と条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/validation.json) · [再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/README.md.txt) · [生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/analyze.py) · [Rust検査プログラム](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/probe.rs) · [インパルスの数値データ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/impulses.npz) · [ファイルのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-phase-2026-11-07/manifest.json)
