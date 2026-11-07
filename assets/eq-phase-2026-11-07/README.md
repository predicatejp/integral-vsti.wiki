# EQの位相図の再現

現行EQ `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` の `src/eq.rs` を同梱する。Rust実装へ単位インパルスを入力し、解析式からの複素応答と照合してからPNG・SVG・CSVを生成する。

```sh
python3 -m venv env
env/bin/python -m pip install numpy==2.4.6 matplotlib==3.10.8
env/bin/python analyze.py
```

RustがPATHから使用できる環境で実行する。検証時はPython 3.11、Rust 1.99.1。コンパイルした検査プログラムは一時ディレクトリ内で作成・削除する。実行時にネットワークを使用しない。

48 kHz、固定設定。Low/Peak/Highの各単体は基準1 kHz・Gain±12 dB、Peak Q=1。3段合成はLow=120 Hz/+6 dB、Mid=1200 Hz/−8 dB/Q1.2、High=7000 Hz/+4 dB。全Gain=0 dBとOffも検証する。

`phase.csv`は周波数と位相（度）、`impulses.npz`はRust実装からの9条件×131072サンプルのインパルス応答。FFTは矩形窓、レベル正規化なし、20 Hz〜20 kHzを照合する。`validation.json`にソースSHA-256、ライブラリ版、各条件の最大誤差を保存する。PNGとSVGは同じ図。

位相はEQ入力に対するEQ出力の角度。固定設定のLTI応答を扱う。周波数やGainを動かしている最中の応答は時変となるため、図は各設定を保持した場合の特性を示す。
