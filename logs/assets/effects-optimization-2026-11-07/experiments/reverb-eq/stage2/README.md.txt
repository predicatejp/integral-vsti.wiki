# Reverb / EQ 第2候補の単体比較

第1候補へ追加する変更は第1候補を対照とする。高レート比較だけは元の独立8遅延線を対照とする。音声誤差は全て変更前の試作を対照とする。

各比較は10ブロックの対応測定。ブロック内の順序をシャッフルし、各ケースに最低1周・100 msのburn-in、ブロック間に5秒の待機を設けた。数値はステレオ1フレーム当たり。95%信頼区間は比較単位であり、同時信頼区間ではない。Holm補正は各プロファイルを1族として実施した。この探索は統合版の正式回帰判定と区別する。

| 対照群 | 候補 | 条件 | レート | 変更前 ns | 変更後 ns | 変化 | 対応差95%CI (ns/frame) | Holm p |
|---|---|---|---:|---:|---:|---:|---|---:|
| performance | eq-rational-normalization | fixed | 48000 | 4.875 | 4.896 | +0.42% | [-0.046, +0.086] | 1 |
| performance | eq-rational-normalization | frequency | 48000 | 16.045 | 16.342 | +1.85% | [-0.260, +0.855] | 1 |
| performance | eq-rational-normalization | gain | 48000 | 16.621 | 16.861 | +1.44% | [-0.078, +0.557] | 1 |
| performance | eq-rational-normalization | q | 48000 | 15.729 | 16.110 | +2.43% | [+0.039, +0.724] | 0.556 |
| performance | reverb-ring-decay4 | damping | 48000 | 13.381 | 13.287 | -0.70% | [-1.860, +1.673] | 1 |
| performance | reverb-ring-decay4 | decay | 48000 | 13.954 | 12.820 | -8.13% | [-1.605, -0.665] | 0.00719 |
| performance | reverb-ring-decay4 | fixed | 48000 | 6.569 | 6.606 | +0.55% | [-0.136, +0.209] | 1 |
| performance | reverb-ring-length32 | damping | 48000 | 12.793 | 12.963 | +1.33% | [-2.580, +2.921] | 1 |
| performance | reverb-ring-length32 | decay | 48000 | 14.270 | 13.607 | -4.64% | [-1.808, +0.483] | 1 |
| performance | reverb-ring-length32 | fixed | 48000 | 6.606 | 6.533 | -1.11% | [-0.246, +0.100] | 1 |
| performance | reverb-ring-nonempty | damping | 48000 | 13.187 | 12.979 | -1.57% | [-2.709, +2.293] | 1 |
| performance | reverb-ring-nonempty | decay | 48000 | 14.122 | 13.413 | -5.02% | [-1.873, +0.456] | 1 |
| performance | reverb-ring-nonempty | fixed | 48000 | 6.638 | 6.545 | -1.40% | [-0.304, +0.117] | 1 |
| performance | reverb-ring-taylor4 | damping | 48000 | 12.154 | 13.831 | +13.79% | [+0.015, +3.338] | 0.774 |
| performance | reverb-ring-taylor4 | decay | 48000 | 13.763 | 14.665 | +6.55% | [+0.616, +1.188] | 0.00104 |
| performance | reverb-ring-taylor4 | fixed | 48000 | 6.591 | 6.600 | +0.12% | [-0.260, +0.276] | 1 |
| performance | reverb-ring-taylor5 | damping | 48000 | 14.122 | 13.055 | -7.56% | [-3.321, +1.187] | 1 |
| performance | reverb-ring-taylor5 | decay | 48000 | 14.438 | 14.840 | +2.78% | [-1.290, +2.094] | 1 |
| performance | reverb-ring-taylor5 | fixed | 48000 | 6.625 | 6.572 | -0.80% | [-0.249, +0.144] | 1 |
| high-rate | reverb-ring-f32 | fixed | 48000 | 9.920 | 5.812 | -41.41% | [-4.216, -4.000] | 1.76e-13 |
| high-rate | reverb-ring-f32 | fixed | 192000 | 10.067 | 5.864 | -41.76% | [-4.338, -4.070] | 8.6e-13 |
| high-rate | reverb-ring-f32 | fixed | 384000 | 10.312 | 6.098 | -40.86% | [-4.371, -4.056] | 2.28e-12 |
| high-rate | reverb-ring-f64 | fixed | 48000 | 9.975 | 6.366 | -36.18% | [-3.723, -3.494] | 8.6e-13 |
| high-rate | reverb-ring-f64 | fixed | 192000 | 10.120 | 6.687 | -33.92% | [-3.569, -3.297] | 3.11e-12 |
| high-rate | reverb-ring-f64 | fixed | 384000 | 10.172 | 7.180 | -29.41% | [-3.177, -2.806] | 4.27e-11 |
| high-rate | reverb-ring-nonempty | fixed | 48000 | 9.986 | 6.288 | -37.03% | [-3.853, -3.542] | 4.1e-12 |
| high-rate | reverb-ring-nonempty | fixed | 192000 | 10.109 | 6.713 | -33.60% | [-3.506, -3.287] | 8.6e-13 |
| high-rate | reverb-ring-nonempty | fixed | 384000 | 10.329 | 7.159 | -30.69% | [-3.315, -3.025] | 5.56e-12 |

## 元の試作に対する音声精度

| 候補 | 条件数 | 相対RMS最大 dB | 尾部最大 dB | 最大絶対誤差 |
|---|---:|---:|---:|---:|
| eq-rational-normalization | 55 | -163.26 | -163.26 | 3.487e-08 |
| reverb-ring-decay4 | 50 | -117.86 | -114.99 | 2.322e-07 |
| reverb-ring-length32 | 50 | -191.21 | -188.42 | 5.192e-11 |
| reverb-ring-nonempty | 50 | -191.21 | -188.42 | 5.192e-11 |
| reverb-ring-taylor4 | 50 | -139.54 | -137.56 | 2.770e-08 |
| reverb-ring-taylor5 | 50 | -137.79 | -135.26 | 2.735e-08 |
| reverb-ring-decay4 固定設定グリッド | 225 | -114.90 | -112.24 | 3.671e-07 |
| reverb-ring-taylor4 固定設定グリッド | 225 | -135.73 | -133.71 | 3.411e-08 |
| reverb-ring-taylor5 固定設定グリッド | 225 | -134.27 | -131.92 | 3.919e-08 |
