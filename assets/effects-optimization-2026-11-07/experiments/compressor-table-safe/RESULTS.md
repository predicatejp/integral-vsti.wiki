# テーブル比較の計時結果

3案とも元draftとの極小Knee境界の出力一致を満たさないため不採用。以下は初回候補との研究比較であり、最終改善率ではない。

| 案・条件 | before ns/frame | after ns/frame | 変化率 | Holm p |
| --- | ---: | ---: | ---: | ---: |
| `ln/standard/off/sine-mono` | 14.365 | 13.002 | -9.48% | 0.000184 |
| `ln/standard/on/sine-mono` | 22.563 | 20.610 | -8.66% | 7.52e-12 |
| `ln/standard/off/saw-chords` | 188.291 | 187.563 | -0.39% | 0.0246 |
| `ln/standard/on/saw-chords` | 197.278 | 196.028 | -0.63% | 0.00262 |
| `ln/standard/on/slow-pad` | 291.005 | 290.117 | -0.31% | 0.0415 |
| `ln/standard/on/idle-pad` | 4.234 | 4.263 | +0.70% | 0.222 |
| `ln/standard/fx/auto-threshold` | 255.508 | 255.196 | -0.12% | 1 |
| `ln/standard/fx/auto-makeup` | 255.985 | 256.321 | +0.13% | 1 |
| `ln/standard/fx/auto-mix` | 254.362 | 253.926 | -0.17% | 1 |
| `ln/unit/off` | 0.526 | 0.583 | +11.02% | 0.201 |
| `ln/unit/fixed` | 9.304 | 8.051 | -13.46% | 1.01e-14 |
| `exp/standard/off/sine-mono` | 14.365 | 13.044 | -9.20% | 9.15e-05 |
| `exp/standard/on/sine-mono` | 22.674 | 23.661 | +4.35% | 1.49e-05 |
| `exp/standard/off/saw-chords` | 189.066 | 187.849 | -0.64% | 1 |
| `exp/standard/on/saw-chords` | 197.275 | 199.648 | +1.20% | 4.5e-05 |
| `exp/standard/on/slow-pad` | 291.489 | 295.165 | +1.26% | 0.222 |
| `exp/standard/on/idle-pad` | 4.245 | 6.049 | +42.48% | 3.54e-14 |
| `exp/standard/fx/auto-threshold` | 254.534 | 263.102 | +3.37% | 4.35e-05 |
| `exp/standard/fx/auto-makeup` | 256.540 | 265.789 | +3.61% | 4.35e-05 |
| `exp/standard/fx/auto-mix` | 253.657 | 263.893 | +4.04% | 2.67e-07 |
| `exp/unit/off` | 0.545 | 0.490 | -10.04% | 0.107 |
| `exp/unit/fixed` | 9.279 | 11.488 | +23.80% | 3.27e-13 |
| `both/standard/off/sine-mono` | 14.449 | 14.234 | -1.49% | 0.124 |
| `both/standard/on/sine-mono` | 22.632 | 23.500 | +3.84% | 9.53e-05 |
| `both/standard/off/saw-chords` | 188.208 | 188.146 | -0.03% | 1 |
| `both/standard/on/saw-chords` | 198.436 | 197.964 | -0.24% | 1 |
| `both/standard/on/slow-pad` | 291.304 | 292.213 | +0.31% | 0.83 |
| `both/standard/on/idle-pad` | 4.249 | 6.086 | +43.23% | 2.15e-11 |
| `both/standard/fx/auto-threshold` | 255.813 | 258.444 | +1.03% | 0.201 |
| `both/standard/fx/auto-makeup` | 256.023 | 262.213 | +2.42% | 0.0553 |
| `both/standard/fx/auto-mix` | 253.783 | 258.399 | +1.82% | 0.000108 |
| `both/unit/off` | 0.570 | 1.575 | +176.24% | 3.66e-12 |
| `both/unit/fixed` | 9.301 | 10.048 | +8.03% | 7.66e-11 |

lnだけは固定単体で約13%短縮した。一方、exp2を表へ置き換えると補間・整数指数の組立ての費用が増えた。Offの差はエフェクト処理以外の生成コード配置にも依存するため、関数計算の短縮と解釈しない。
