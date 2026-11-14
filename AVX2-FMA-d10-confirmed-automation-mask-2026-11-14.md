# D10：設定代入と変更判定を一度で行う

改善すべき課題：D08はVSTで値を書き換えた後に同じ候補を再走査し、適用済み設定との比較をやり直している。

D08対比で、重複走査の省略と確定mask配送の費用を検証する。

値の代入と!=比較をVSTの既存ループにまとめ、確定した変更maskをSynthへ渡す。D08の候補再走査を削除し、4ファイルの総行数は8行減る。新しいStateは追加しない。

比較元の値は区間先頭でSynthの適用済み設定から取得し、各サンプルでも設定適用後の同じ配列を持ち回る。Program読込みは全項目比較へ戻すため、プリセットで置換した値を誤って比較元にしない。Pitchは従来どおり設定適用前に処理し、Program/Pitchのbitを除いた134項目だけが確定maskへ入る。COUNTより上のbitはdebug_assertで検査する。!=はNaNを変更、±0を同値とする。

標準ハーネスも同じ代入箇所で比較する。音色・ノート・変更値・変更時刻・生成数は同じ。比較はD08に対する単独変更、標準41ケース・10ブロック・seed614110とする。

Synth22・Parameters17・Effects10の49テストと、製品releaseの既存VST ABI100インスタンス・float32/64を通過。Program/Pitch/通常設定の同位置・別位置、ノート境界、0sampleフラッシュを検査する。

[検証記録](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/preflight.json)、[実装差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/after.patch)、[ハーネスの呼出し差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/harness.patch)。

[調査の索引](AVX2-FMA-2026-11-14)
