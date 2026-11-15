# DX09: 保存済み結果の再現

Rust 1.99.1、Python 3.11、NumPy 2.4.6、SciPy 1.17.1、Matplotlib 3.11.2を使用した。追加枠の実測環境はcommon/extension-environment.json、登録はcommon/dx09-registration.jsonを参照する。

展開したルートで次を実行する。

```sh
sh dynamics/silence_performance/build.sh
python3 dynamics/silence_performance/validate.py
python3 common/audit_dx09.py --metadata-only
python3 dynamics/silence_performance/report.py
```

validate.pyは12条件の準備状態・無音出力・MXCSR復元を確認し、既存Silenceの120秒結果と照合する。検証時の短い計時は統計へ追加せず、validation.jsonに計時値を保存しない。report.pyは保存した全120試行と全6対を使用する。

独立archive監査は、取得したreproduction.tar.gzをdynamics/silence_performance/results/へ置き、`python3 dynamics/silence_performance/audit_package.py`で行う。別ディレクトリへ展開して全member SHAを確認し、再ビルド・状態照合・保存統計の再計算・図表再生成を行う。

性能値を新しく取得する場合は、静穏な専用CPUを確保した上で`common/run_blocks.py`へplan.jsonと新しい結果名を渡す。既存のperformance.jsonは保持する。新しく取得する処理時間と、保存値からの統計再現を区別する。

凍結した処理器は元のSilence試験のbyte一致コピー。入力／出力／準備cloneは計時前に確保し、本計時内には処理呼出しとblack_boxだけを置く。guardは試験のthreadだけのMXCSRを保存し、DSPと状態検査の後、JSON整形前に保存値へ復帰して全bitの一致を検査する。FTZ/DAZの制御bitと、その後の算術でも更新され得る例外status bitを区別する。
