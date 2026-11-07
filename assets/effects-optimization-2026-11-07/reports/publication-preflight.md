# 公開アーカイブの事前確認

対象は2,638ファイル、194,254,152 bytes（185.26 MiB）。実行ファイル・object・製品snapshot・build cacheを除いた選別結果。Git fallback patch、追加登録、licenseコピーは最終作成時に加わる。

|大きい対象ファイル|bytes|
|---|---:|
|experiments/compressor-table-boundary/boundary.csv|33,668,797|
|experiments/compressor-table-boundary/conservative/boundary.csv|19,748,184|
|experiments/compressor-table-boundary/violations.json|15,626,366|
|experiments/compressor-table-boundary/initial/boundary.csv|11,842,954|
|round2/formal/raw.jsonl|6,181,512|
|round1/formal/raw.jsonl|6,181,337|
|round4/formal/raw.jsonl|4,943,460|
|round1/unit-input.f64|4,608,000|
|round2/formal/measurements.csv|3,036,632|
|round1/formal/measurements.csv|3,036,457|

実験rootとX11依存rootを役割へ置換した後の未マップテキストは0件、バイナリ内の機械パスは0件、他プロジェクトへの参照は0件。

追加の外部依存rootがあれば、事前確認と最終アーカイブの両方へ `--path-root ROLE=PATH` を渡す。公開原本には `@ROLE@` を保存し、bootstrapの同名引数で手元の依存rootへ復元する。公開ファイルの指紋と実測ファイルの指紋は別に保持する。

ソースのlicense資料にはLICENSE・COPYRIGHT・THIRD_PARTY_NOTICES.txt・licensesを含める。選別関数とscanの再実行は `python3 harness/preflight_publication.py`。詳細はpublication-preflight.json。
