# D08：既知の変更候補から数値差分を確定する

改善すべき課題：VSTが持つautomation項目をSynthへ伝えず、全134値を毎sample再走査している。

単独比較を計画し、既知情報を再利用する効果と入口分離の費用を測る。

VST3の処理側が既に持つ変更候補maskをSynthesizerへ渡し、その候補内だけ実際の数値差を確定する。新しい状態を追加せず、共通の設定適用処理へ渡す。候補外は既存値から変わらないという内部契約とし、初期設定・ブロック先頭・Program読込みは全134項目比較を継続する。ProgramとPitchを処理する順序は同じ。

比較はD07参照API版に対する単独変更。標準ハーネスも既存automation.parameterから候補maskを組み立てる。これは製品側にもある情報であり、音色・ノート・変更時刻・サンプル数は変えない。引数情報の違いをharness差分として記録する。

Synth 22・Parameters 17・Effects 10の49テスト、および製品releaseによる既存VST3 ABI（100 instances、float32/64、Program/Pitch・通常設定の同位置/別位置変更）を通過。追加試験では全134位置と3word跨ぎの複数変更、Poly拡大、ノート、変更のない呼出しの音声を全項目比較と照合した。候補内のNaN/±0比較は全比較と一致する。

生成ASMでは既知候補の判定が呼出し側へ展開され、毎sampleの経路は全配列比較用set_parametersを通らずapply_parametersへ進む。全比較入口は初期設定に残る。

[検証記録](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d08-known-automation-mask/preflight.json)、[実装差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d08-known-automation-mask/after.patch)、[共通ハーネスのAPI適応差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d08-known-automation-mask/harness.patch)。

[調査の索引](AVX2-FMA-2026-11-14)
