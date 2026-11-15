# 聴取用比較の再現

`render_listening.py` は `stereo-link/dynamics-bench` と `inverse-limiter/dynamics-bench` を使用する。
各sourceは当該ディレクトリで次の設定から生成する。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 stereo-link/main.rs -o stereo-link/dynamics-bench
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 inverse-limiter/main.rs -o inverse-limiter/dynamics-bench
python3 listening/render_listening.py
```

PythonはNumPyとMatplotlibを使う。出力は`results/listening`。
全WAVは48kHz・stereo・32bit float、3区間の位置とgain補正は`listening.json`に保存する。
Limiterの5msの整数遅延は聴取ファイルだけ先頭を揃え、元の未調整出力とgainをNPZへ保存する。
