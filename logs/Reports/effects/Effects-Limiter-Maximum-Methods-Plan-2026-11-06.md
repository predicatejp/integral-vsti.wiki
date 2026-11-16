# DX08: Limiter最大値更新の平均費用と瞬間負荷

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Limiter](Effects-Limiter-2026-11-05)

対象は同じ左右Max共通ゲインのMax＋Box先読みLimiter。入力Gain+6dB、ceiling−1dB、release100ms。変更するのは過去D+1点最大値のデータ構造のみ。既存の単調dequeの処理を保持し、対照を平坦な配列のsegment treeとする。葉を環状に上書きし、毎回根まで更新する。条件に応じて早期終了する処理は入れない。

主性能族を事前固定する。48kHz・stereo・f64、lookahead5/10ms、callback16/64/256frame、music/stressの2入力、2方式で24条件・12比較。10無作為化block、block間5秒、実時間3秒以上かつ準備2秒＋本区間4秒の1周以上burn-in、seed2026110608、CPU0・共通lock。初期化・入力生成・確保・reset・準備・集計・ファイルI/Oを主計時から除く。全出力配列へ書き込み、bypassを差し引かない。

musicは固定seedのノイズ打撃、55Hz低音、220/277.18/329.63Hzの持続音を混合する。stressは512sample周期で510sampleかけて1.4→0.8へ減少し、最後の1sampleで2.0へ上げる。右は左の0.8倍。これはdequeの一括popを起こす人工条件であり、通常の音楽入力と分けて報告する。

主計時は区間全体を1回の時計で囲む。続いてreset＋準備をやり直し、別の診断passで各callbackの前後をInstantで計る。同じ入力・出力領域・black_box・時計呼出しでbypass copyの診断passも行う。callback内の処理時間だけを記録し、duration配列への保存と統計処理は囲まない。全durationをJSONに保存する。mean、nearest-rank p99、observed maximumは診断値であり、主DSP平均と区別する。bypass値は参考表示だけとし、時計費用を単純に差し引かない。観測最大はOS割込み・時計・キャッシュの影響も含み、WCET保証ではない。

診断時間の全字段は `measurement.callback_timing` 配下。音声指紋・パラメータの不変性監査からこの字段だけを除外する。主CPU統計は既存runnerのns_per_frameによる対応t検定・族内Holmとする。callback分布は各試行内を集約し、10個の試行集約を表示する。数千callbackを独立の検定標本へ置き換えない。

操作数は計測外のinstrumented経路で別に数える。dequeのfront/back pop・比較・push、treeの比較・内部node更新を保存する。計測経路ではconst falseによりcounter更新を除く。数値検証は3レート、動的ceiling/Gain/release、可変/零長chunk、reset、最大値の素朴な走査参照、元MaxBoxとの音声/gain、共通Stateの一致を含む。8単体テストを単一test threadで実行する。

最大値の入力は有限・非負に限定する。tree未使用葉は0のまま保持し、ゼロ履歴のmaxと整合させる。浮動小数点の最大値以外のLimiter式と計算順序は両候補で共有する。原型からの抜粋に対する比較用reference.rsは過去の固定sourceのコピーで、製品sourceへ依存しない。

Lemireの論文の比較回数上限は入力列全体の償却費用として読む。各更新の一定回数を意味しない。今回のdequeはその同時min/maxアルゴリズムそのものではなく、独立したmax-only構造である。treeの段数は配列の葉数のlog2に等しく、操作数を直接記録する。時間の上限を理論段数だけで保証しない。

https://arxiv.org/abs/cs/0610046

## 固定資料

[24条件・12比較の登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/performance-plan.json)、[source/binaryのSHA256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/registration.json)、[再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/README.md.txt)、[最大値管理のRust実装](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/maximum.rs)、[共通Limiter](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/limiter.rs)、[入力・計測・診断・テスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/main.rs)、[元MaxBox照合用参照](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/maximum_methods/reference.rs)。

測定前の[音声一致結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/audio-validation.json)、[操作数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/operations.json)、[8テストの記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/maximum-methods/tests.log)を保存した。性能測定の全生値と図表は同じ条件登録に対応させる。
