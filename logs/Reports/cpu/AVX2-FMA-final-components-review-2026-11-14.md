# 最終Filter・Envelopeの独立レビュー

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

対象は最適化候補commit `4736ce6233de8d27d269f9c83d611aadffd61627`、比較基準はmain `ba12d024181de0270be8b067b2f3d8b894181ebf`。FilterとEnvelopeの実装、初期化・設定変更時の状態遷移、配列境界と低水準アクセスを点検し、修正が必要な問題は見つからなかった。

| 対象 | 本体差分 | 状態容量（前→後） | 最終変更 |
|---|---|---:|---|
| Filter | +97/−41行 | 256→112 byte | 左右を連続配置し、全段の係数cacheを1個にする |
| 単体Svf | Filterと同じファイル | 64→64 byte | 単体の係数再利用と1chの処理を維持 |
| Envelope | +1/−0行 | 136→136 byte | Linuxのupdate_sampleへinline(always)を指定 |

Filterは32Voiceで合計4.5KiB減る。所有するのは実際に処理するステレオ2段と係数cacheであり、各コンポーネントがStateを保持する。単体Svfも入力検証と無音判定を担当し、積分器の処理と係数再利用を行う。

FilterのNoneでは元の入力を返し、初回のバイパス移行で履歴とcacheを消去する。resetは積分器を消去し、設定に対応した係数は再利用する。1段へ切り替えた際は二段目を0へ戻し、2段へ戻したときに古い履歴を復活させない。左右の履歴は独立し、共用するのはHz・Q・レートに対応する係数だけである。有限性・Q・レートの検証、20〜20,000Hzの内部クランプ、積分器オーバーフロー時の左右ごとの消去、および低い残響値を維持する条件は元の契約に対応している。

低水準の読み書きは各2要素配列内のunaligned SSE2 load/storeで、型と借用によって有効な領域を持つ。左右の配置変更以外は同じ演算順である。最終filter.rsは270条件・16,929,000ステレオframeでbit一致を確認したAFX24のソースとbyte一致する。Envelopeはinline属性の1行を除いて基準とbyte一致する。

## 最終ソースのMiri

専用cloneを `3e802dc0d967a1955db3d4e48cefe51feb1890c3` に固定し、nightly-2026-10-18、`RUSTFLAGS=-C target-feature=+avx2,+fma`、`MIRIFLAGS=-Zmiri-no-extra-rounding-error`で実行した。CPU8〜15を使い、性能測定との共有lockとビルド用lockで分離した。最終commit `4736ce6233de8d27d269f9c83d611aadffd61627` のfilter.rs・envelope.rsは、実際にMiriを実行した両ファイルとSHA-256が一致するため、同じ検証結果を最終版へ適用する。

| 検査 | 条件 | 結果 |
|---|---|---|
| Filterの左右・状態境界 | 7タイプ、reset、符号付き0、通常入力・最大有限値・NaN、44.1/48/96kHzと不正レート、cutoff/Q端点、128frame | 成功・基準とbit一致 |
| Envelopeの状態変更 | Note On/Off/Stop、時間0・極小・0.1/10/10000ms、設定・レート変更と復帰、256step | 成功・基準とbit一致 |

[条件・source/probe SHA・実行時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-components/metadata.json)、[最終差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-components/candidate.patch)、[Miri driver](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-components/lib.rs)、[manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-components/Cargo.toml)、[準備スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-components/prepare.py)、[Filterログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-components/packed_stereo_states_preserve_each_channel.log)、[Envelopeログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-components/envelope_state_changes_match_scalar.log)。

再現時は基準を`baseline`、最終版を`candidate`へ取得し、driver・manifest・prepare.pyを同じディレクトリへ置く。

```sh
python3 prepare.py
RUSTFLAGS='-C target-feature=+avx2,+fma' MIRIFLAGS='-Zmiri-no-extra-rounding-error' cargo +nightly-2026-10-18 miri test packed_stereo_states_preserve_each_channel -- --exact
RUSTFLAGS='-C target-feature=+avx2,+fma' MIRIFLAGS='-Zmiri-no-extra-rounding-error' cargo +nightly-2026-10-18 miri test envelope_state_changes_match_scalar -- --exact
```

[Filterの精度・状態配置の比較](AVX2-FMA-afx24-precision-2026-11-14)・[調査の索引](AVX2-FMA-2026-11-14)
