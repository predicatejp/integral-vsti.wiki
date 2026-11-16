# Dryを保存した9通りの比較：x1/x2/x4 × ADAAなし/1次/2次（2026-11-01）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

**全方式の総遅延を69ホストサンプルへ統一し、Dryを独立した純粋な整数遅延経路にした条件で比較した。1次ADAAにはWetだけに2点平均を追加し、半内部サンプルの遅延を整合させた。**

対象DSPは `5d4e93ac9fef0513c23b2a2db9ea85764272fbaa`、ADAAは[1次LUT試作](Distortion-ADAA-LUT-2026-11-01)と[2次LUT／区間積分試作](Distortion-ADAA2-2026-11-01)を利用。検証コードはリポジトリ外の一時ディレクトリへ置いた。

## 処理経路

```
入力 ─┬─ Dry: ホストレートで69サンプルの純遅延 ────────────┐
      │                                                  ├─ 最終Mix
      └─ Wet: 補間 → Gain/Clip/ADAA → 遅延整合 → 間引き ──┘
```

Mixはホストレートの最後段で `(1−Mix)*Dry+Mix*Wet`。DryはGain、補間、ADAA、平均化、間引きFIRを一切通らない。ADAAなしはSoft/Hardを直接評価する意味であり、Clipper Noneではない。

既存の補間・間引き・倍率ごとの補助遅延は合計68ホストサンプル。その上に次の処理を加える。Rはオーバーサンプリング倍率。

| ADAA | Wetの追加処理 | 合計追加遅延 |
| --- | --- | ---: |
| なし | 間引き後に1ホストサンプルの純遅延 | 1ホストサンプル |
| 1次 | ADAAの半内部サンプル＋2点平均の半内部サンプル＋R−1内部サンプルの純遅延 | 1ホストサンプル |
| 2次 | ADAAの1内部サンプル＋R−1内部サンプルの純遅延 | 1ホストサンプル |

これは1次の小数遅延を整合する方式として、前回検討した追加の2点平均を採用した比較。他の小数遅延フィルタを選べば、その周波数特性に応じて結果も変わる。

## エイリアス特性

48 kHz、単一正弦波RMS 0.5、Wet 100%、Soft/Hard、Gain +12/+48 dB、9方式。入力は約80 Hz〜20 kHzの69周波数、32768点FFTの最寄り奇数ビンを使用。256サンプルの初期過渡を除去した。計2,484条件。

縦軸は20 Hz〜20 kHz内の正規奇数次高調波以外のFFT電力を、出力基本波電力に対するdBcで表示する。低いほどエイリアスが少ない。正規高調波と同じビンへ重なる折り返しは計測から除外される。基本波が零点近傍で減衰するとdBcも大きくなるため、全測定CSVには基本波の振幅とエイリアス自体のRMS dBFSも保存した。図の下限は−150 dBc。

灰=x1、青=x2、橙=x4。点線=ADAAなし、破線=1次＋整合用平均、実線=2次。

[[logs/assets/adaa-nine-2026-11-01/alias-nine.png|alt=9通りのエイリアス]]

[拡大用SVG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-nine-2026-11-01/alias-nine.svg)

約10,000.488 Hz・x4の代表値：

| 設定 | ADAAなし | 1次＋整合 | 2次＋整合 |
| --- | ---: | ---: | ---: |
| Soft +12 dB | -85.81 dBc | -92.82 dBc | -94.75 dBc |
| Soft +48 dB | -21.15 dBc | -47.27 dBc | -68.50 dBc |
| Hard +12 dB | -42.26 dBc | -65.37 dBc | -86.05 dBc |
| Hard +48 dB | -20.99 dBc | -47.24 dBc | -68.47 dBc |

## Wetの平均化と周波数特性

上段は平均化部分の理論値、下段は実際の補間・間引きFIRも含めたWet経路の測定値。赤の一点鎖線は全方式に共通するDryの0 dB特性。各列で縦軸の範囲が異なる。

Wetは非線形処理なので、この周波数応答は線形域について定義する。下段の測定にはHard・入力ピーク1e−4・Gain 0 dBを使用した。20 Hz〜20 kHzの304周波数、9方式で計2,736条件。

内部角周波数 `ω=2πf/(R*48000)`、内部1サンプル遅延をz^-1とすると、純遅延を除いた平均化部分は以下。

| ADAA | 線形域の平均化フィルタ | 振幅 |
| --- | --- | --- |
| なし | 1 | 1 |
| 1次＋整合用平均 | `(1+z^-1)²/4` | `cos²(ω/2)` |
| 2次 | `(1+z^-1+z^-2)/3` | `abs(1+2*cos(ω))/3` |

1次の行はADAA自身の2点平均相当の特性に、遅延整合用の2点平均を直列接続したもの。2次の零点は内部サンプルレートの1/3に位置し、x1では16 kHz、その上で符号が反転する。遅延を揃えてもこの符号反転は残る。

[[logs/assets/adaa-nine-2026-11-01/wet-response.png|alt=Wetの平均化と全経路の応答]]

[拡大用SVG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-nine-2026-11-01/wet-response.svg)

約20 kHzのWet全経路の測定値：

| 倍率 | ADAAなし | 1次＋整合 | 2次＋整合 | Dry（全方式） |
| --- | ---: | ---: | ---: | ---: |
| x1 | 0.000 dB | -23.478 dB | -12.252 dB | 0 dB |
| x2 | -0.008 dB | -4.029 dB | -5.927 dB | 0 dB |
| x4 | -0.002 dB | -0.949 dB | -1.289 dB | 0 dB |

## DryとMixの検証

Soft/Hard、約1/10/20 kHz、9方式の54条件で、Mix 0%出力が69サンプル遅延した原信号とサンプル単位で完全一致した。Gain +48 dBでも最大絶対差0。基準は同じ生成信号をx1・非クリップ・69サンプル遅延で出力したもの。

Mix 50%出力も、別途生成したDryとWetを0.5ずつ加算した値と完全一致した。Dry自体の特性が保たれていても、Wetの減衰や符号反転により混合後の周波数特性は変わる。

## データ

- [alias.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-nine-2026-11-01/alias.csv)
- [averaging.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-nine-2026-11-01/averaging.csv)
- [linear.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-nine-2026-11-01/linear.csv)
- [dry-validation.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-nine-2026-11-01/dry-validation.csv)

## 実装版の検証と速度

対象: `3788554b2b64e5b091a26bf0a0fb57ccbd6ff14e`。Sample／ADAAを独立したVST3パラメーターとして公開し、9通りを実装した。Dryは69ホストサンプルの純遅延、Mixは出力時点の値で適用する。

Core i9-14900K・Linux x86_64・Rust 1.99.1、CPU 0へ固定。`opt-level=3`、`panic=abort`、`codegen-units=16`。48 kHz、Saw、Unison 7、Detune 25 cent、LP2、Cutoff +1200 cent、Q=1、Phase Zero、Width 100%、Gain +12 dB、Mix 100%。ノート48からVoice数分を同時発音。2000サンプルのウォームアップ後、24,000サンプル×5回の中央値を取った。

32 Voice、1ホストサンプル（ステレオ）当たりの時間。単位はµs。

| Sample | ADAA | Soft | Hard |
| --- | --- | ---: | ---: |
| x1 | None | 2.749 | 1.888 |
| x1 | 1st | 2.489 | 2.127 |
| x1 | 2nd | 2.948 | 2.335 |
| x2 | None | 3.926 | 2.756 |
| x2 | 1st | 3.899 | 3.133 |
| x2 | 2nd | 4.519 | 3.319 |
| x4 | None | 4.863 | 3.150 |
| x4 | 1st | 5.240 | 3.556 |
| x4 | 2nd | 6.486 | 3.872 |

Clipper=Noneは全選択で1.655〜1.671 µs。Sample／ADAA変更で出力が変化せず、フェードも起こらないことを回帰テストで確認した。

CSVは1／32 Voice、None／Soft／Hard、9方式、定常／オートメーションの108条件を含む。オートメーション条件では960サンプル周期の三角波でDetune=5〜75 cent、Q=1.45〜8.1、Gain=4.8〜24 dB、Mix=25〜100%を毎サンプル更新し、既知のGainの次境界を内部時刻へ補間した。

2次ADAAの原始関数を70桁精度で評価した独立参照との比較は、近接・同値・クリップ境界・テーブル境界・±100万を含む601ケース。最大絶対誤差はSoft=3.875×10⁻⁸、Hard=2.220×10⁻¹⁶。全出力が有限だった。

Rust 1.95／1.99の88テスト、SDK ABIの100インスタンスとGUI実入力、SDK Validatorの47項目が成功。9方式でDryのサンプル単位の一致、可変Mix、共有処理とVoice別処理の一致、切替時のDry連続性を検証した。VST3経由でfloat32／64・44.1／48／96 kHz・実時間／オフライン・可変ブロックの出力一致を確認した。

- [実装版の速度CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-nine-2026-11-01/production-performance.csv)
- [実装版の精度JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-nine-2026-11-01/production-validation.json)
