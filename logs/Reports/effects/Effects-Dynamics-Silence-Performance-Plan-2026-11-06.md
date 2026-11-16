# DX09: 自然な無音尾部のsubnormalとCPU費用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Compressor](Effects-Compressor-2026-11-05) / [無音状態](Effects-Dynamics-Silence-2026-11-05)

既存のSilence試験は内部値を観測したが、CPU費用を同じ状態で比較していない。DC入力後に自然に到達した無音状態について、gradual underflowとFTZ+DAZの処理時間を比較する。

## 固定条件

- 48 kHz、stereo、256 frame/call、Compressor PeakLog／RmsIir／GainLinear × f64／f32 × gradual／FTZ+DAZの12条件。
- Threshold −18 dB、Ratio 4、Knee 6 dB、Attack 10 ms、Release 100 ms、Makeup 0 dB。RmsIirの検出時定数10 ms。RmsIirは左右別検出後のMax、他は瞬時Max。
- 各プロセスで対象FP modeを設定し、DC1を1秒、無入力を120秒処理して状態を準備する。元の処理器はSilence試験からbyte一致でコピーする。
- 準備した同じ状態をcloneして、4秒分の無入力を反復処理し、実時間3秒以上burn-inする。毎周回の開始状態を揃える。cloneや破棄はこのburn-in経過時間に含む。
- 本計測も同じ準備状態をcloneして4秒分の無入力を処理する。準備、clone、状態検査、出力集計は本計時外。全区間出力へ書き込み、各入力slice・状態・出力をblack_box経由で観測可能にする。
- 10ブロック、全12条件をブロック内無作為化、間隔5秒、seed2026110609。比較は各方式・精度内のgradual→FTZ+DAZの6対のみ。対応t検定と6比較族内Holm補正、個別95%CI。
- CPU0は専用静穏区間で親のrunnerだけが使用する。出力0と準備／終了状態を記録する。callback分布ではなく、4秒分全体の平均ns/stereo-frameを評価する。

FP guardはスレッドのMXCSRを保存し、FTZ/DAZだけ変更し、終了時に全bitを復元する。診断時だけ両方を無効にし、保存subnormalをDAZ付きの型変換・比較で0と誤認しない。診断文字列を作成してから計時用modeへ戻す。

準備stateのcloneは測定用fixtureであり、state_bytesは処理対象Compressor単体の所有領域を記録する。入力・出力・準備state・診断文字列はこの値へ加算しない。

## 解釈

この試験は無入力120秒後の通常の状態遷移に対する費用であり、演奏中全体のCPU短縮率とは区別する。GainLinearはsubnormalを生じなかった対照とする。出力が0であること、内部状態が0であること、通常値の丸め停滞は別の観測として記録する。

[状態の既存結果](Effects-Dynamics-Silence-2026-11-05)・[IntelのFTZ/DAZ説明](https://www.intel.com/content/www/us/en/docs/dpcpp-cpp-compiler/developer-guide-reference/2023-2/set-the-ftz-and-daz-flags.html)

## 事前保存資料

[固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/plan.json)・[ソースとbinaryの凍結指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/frozen-manifest.json)・[測定前source archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/source-reproduction.tar.gz)・[archive指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/source-archive-manifest.json)・[既存120秒状態との12条件一致](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/results/validation.json)・[コピー元の指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/source-origins.json)・[独立した静的レビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/dx09-static-review.json)。

[計測CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/main.rs)・[f64処理器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/compressor_f64.rs)・[f32処理器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/compressor_f32.rs)・[ビルド](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/build.sh)・[状態照合コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/silence_performance/validate.py)。

[共通runner・実行環境登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/dx09-registration.json)、[独立監査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/audit_dx09.py)。
