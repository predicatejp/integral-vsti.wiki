# 波形テーブル読出しの境界・Miri検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

f64事前展開（O09）と、そのセル範囲検証を生成済みデータの不変条件へ移した案（O19）について、実際のAVX2読出しをMiriで検証した。各案の2項目すべてが成功した。

| 候補 | 検証 | 結果 | 実行時間 | 詳細 |
|---|---|---|---:|---|
| O09 | 全Tableの最大セルと端点 | 成功 | 1.64 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o09-generated_table_positions_fit_fast_integer_conversion.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o09-generated_table_positions_fit_fast_integer_conversion.log) |
| O09 | 2lane/単独読出し・帯域境界 | 成功 | 7.78 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o09-paired_unison_matches_scalar_cells_and_crossfades.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o09-paired_unison_matches_scalar_cells_and_crossfades.log) |
| O19 | 全Tableの最大セルと端点 | 成功 | 1.30 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o19-generated_table_positions_fit_fast_integer_conversion.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o19-generated_table_positions_fit_fast_integer_conversion.log) |
| O19 | 2lane/単独読出し・帯域境界 | 成功 | 7.67 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o19-paired_unison_matches_scalar_cells_and_crossfades.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o19-paired_unison_matches_scalar_cells_and_crossfades.log) |

## 安全性の前提

Tableのoffset/lengthはprivateな静的生成値だけから構成する。ホストパラメーターは帯域の選択へ使い、offsetを直接指定しない。保持位相の有限値[0,1]を波形対称性で[0,0.5]または[0,0.25]へ折り返す。最大length=131072なので、セル添字は0〜65536に収まる。生成器は最大位置の端点セルまで含める。

O19の`get_unchecked`はscalarの1セルとpairの2セルの取得だけに使用する。releaseの範囲検査を省き、debug_assertを残す。全Tableに対し、`offset + (endpoint + 1) × cell_bytes <= bin.len()`を検証する。pairの256bit unaligned loadは各32byteセル内で行い、書込みは行わない。

## 条件と再現

nightly-2026-10-18、Linux x86_64、`RUSTFLAGS=-C target-feature=+avx2,+fma`、`MIRIFLAGS=-Zmiri-no-extra-rounding-error`、test-threads=1。既存のpaired試験はMiriのときだけ5位相とし、全帯域・クロスフェード区間を照合する。通常のnativeテストは1025位相を維持する。

O09は`595c4516231a1db6455c5dd28bb444e5af7be739`、O19は各記録に示したコミットを使用した。[O09の再現手順](AVX2-FMA-o09-tables-2026-11-14)と[O19の追加差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o19-bounds.patch)で候補を構成できる。依存なしの一時Cargo packageを用意し、`[lib] path="../candidate/benchmarks/standard.rs"`で候補の既存試験を直接読み込む。

```sh
RUSTFLAGS='-C target-feature=+avx2,+fma' \
MIRIFLAGS=-Zmiri-no-extra-rounding-error \
cargo +nightly-2026-10-18 miri test --manifest-path verification/Cargo.toml \
  oscillator::wavetable::tests::generated_table_positions_fit_fast_integer_conversion \
  -- --exact --test-threads=1
```

もう一つの対象は`oscillator::wavetable::tests::paired_unison_matches_scalar_cells_and_crossfades`。Miriの記録には対象コミット、コマンド、フラグ、開始終了時刻を含める。

## 追加の低水準処理

同じMiri設定で次の6項目を検証した。性能の採否とメモリ安全性の判定は分けて記録する。

| 候補 | 検証 | 結果 | 実行時間 | 詳細 |
|---|---|---|---:|---|
| O20 | 位相4→2→1更新・count 0〜7・未使用lane保持 | 成功 | 2.81 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o20-vector_phase_updates_preserve_used_and_unused_lanes.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o20-vector_phase_updates_preserve_used_and_unused_lanes.log) |
| O21 | 4声以上のAVX2補間・帯域/周期端点・未使用lane保持 | 成功 | 8.07 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o21-wide_band_generation_matches_scalar_samples.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o21-wide_band_generation_matches_scalar_samples.log) |
| O23 | 非混合帯域の特殊化・2lane/単独/全Table端点 | 成功 | 9.70 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o23-paired_unison_matches_scalar_cells_and_crossfades.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-o23-paired_unison_matches_scalar_cells_and_crossfades.log) |
| V06 | ADAAの全原始関数テーブル端点 | 成功 | 1.61 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-v06-all_primitive_tables_include_the_endpoint_cell.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-v06-all_primitive_tables_include_the_endpoint_cell.log) |
| V06 | ADAAの位相端点・対称折返し | 成功 | 1.23 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-v06-folded_lookup_covers_valid_phase_endpoints.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-v06-folded_lookup_covers_valid_phase_endpoints.log) |
| SINE-ENDPOINT | Sineの位相1を含む象限端点 | 成功 | 1.21 s | [記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-sine-endpoint-table_endpoints_and_quadrant_edges_are_continuous.json)・[出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-sine-endpoint-table_endpoints_and_quadrant_edges_are_continuous.log) |

O20は発音数が4以上なら4lane、残り2laneと1要素を処理する。各load/storeは発音中の固定長配列の範囲内とし、未使用要素のNaN payloadも維持する。0〜7声、位相0/1と隣接浮動小数点値、8回の周期更新をscalar式とbit比較した。速度は5条件短縮・30条件差未検出・6条件悪化となり、採用しない。[O14からの差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o20-phase-update.patch)。

O21は4声以上の全生成だけを独立helperへ分け、4セルのf64係数をAVX2で転置して読む。Miriでは4〜7声、3波形、6周波数、周期の端点と隣接値をscalarとbit比較した。全41速度は短縮0・差未検出23・悪化18で採用しない。[追加差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o21-wide-band.patch)。

O23は全有効Selectionでmix=0/gain=1が成立することを準備時に保持し、その場合だけ混合と倍率1を省く。既存の全Table試験に通常経路とのbit比較を加え、同じMiri条件で成功した。全41速度は短縮0・差未検出35・悪化6で採用しない。[追加差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o23-unmixed.patch)。

V06はADAAの2階原始関数の48 byteセル読出しだけを範囲検査から生成済みテーブルの不変条件へ移す。全Tableの端点セルの存在と、折返し後の位置をそれぞれ検証した。[候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v06-adaa-bounds.patch)。対象`adaa.rs`のSHA-256は`3cc9140b5237370b8cacc96746b873181db524c7ec14e6b153cbd87bb285cf72`で、性能測定snapshotと一致する。記録には基点コミットに加えて、対象ファイルのhashと追加差分を保存した。

Sineの保持位相は更新時の丸めで1を取り得るため、既存の象限端点試験へ1を追加した。整数化の入力範囲は0〜4であり、範囲外変換は生じない。[テスト差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/sine-endpoint.patch)。nativeとMiriで対象試験が成功した。
