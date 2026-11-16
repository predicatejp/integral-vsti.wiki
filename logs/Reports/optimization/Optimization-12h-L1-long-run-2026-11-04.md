# L1: 30分の連続演奏での差分検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題

短い固定音色の比較だけでなく、発音・release・stop・再発音、設定変更を長時間繰り返しても波形誤差が増大しないかを確認する。比較元27ecc45、統合候補21db175。C4へHardクリッパーの積分簡略化を加えたもの。

## 条件

48 kHzで30分、86,400,000ステレオフレームを連続生成した。30秒ごとに全波形、全FilterとClipper、1/4/8/16/32 Polyphony、1/3/7 Unison、Keep/Zero/Random、最大10秒のAHDSR、Mod 0〜200%などの組合せを切り替える。127サンプルごとにCutoff・Resonance・Amount・Pan・Mod・Gain・Mixのいずれかを変更する。ノートは0〜127から固定seedで選び、601秒ごとにstopも挟む。3OscとMasterの最大+12 dB、Q=10、Clipper Gain=48 dBを含む。

左右の内部f64出力と、それぞれをf32へ換算した出力をサンプル位置のまま比較し、位相・時間・振幅の位置合わせをしない。NoiseとRandom位相の初期seedだけを前後で同じ決定的系列に置き換える。DSP算術はそのままとし、サブノーマルの扱いも通常のprocessと同じFTZ/DAZとする。前後のコンポーネントは別のRustモジュールとして同じ一時検証プログラムへ組み込んだ。

## 結果

最大絶対誤差は1.43808×10⁻⁷（−136.84 dBFS）、誤差RMSは1.26587×10⁻¹⁰。比較元のRMSは3.28746。f32出力の最大絶対誤差は3.81470×10⁻⁶（−108.37 dBFS）。全サンプルが有限で、両精度とも絶対誤差0.001未満の目標を満たした。

[[logs/assets/optimization-12h-2026-11-04/L1-long-run/error.png|alt=1秒区間ごとの最大絶対誤差]]

## 再現

同じリポジトリの27ecc45を `before` と `after` に展開し、`after` にcandidate.patchを適用する。下記2つの検証ソースを同じディレクトリへ保存する。

```sh
python3 build_long_compare.py --before before --after after --output comparison
comparison/compare 48000 1800 output
```

実験記録・検証コード:

- [build_long_compare.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L1-long-run/build_long_compare.py)
- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L1-long-run/candidate.patch)
- [error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L1-long-run/error.csv)
- [long-differential.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L1-long-run/long-differential.rs)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L1-long-run/metadata.json)
- [result.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L1-long-run/result.json)
- [worst.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/L1-long-run/worst.txt)
