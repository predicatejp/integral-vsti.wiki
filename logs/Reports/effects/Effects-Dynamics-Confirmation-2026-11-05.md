# Dynamics: 3秒burn-inによる確認測定

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](https://github.com/predicatejp/integral-vsti/wiki/Effects-2026-11-05) / [Compressor](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-2026-11-05) / [Limiter](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-2026-11-05)

初回探索の10ms以上のburn-inを、実時間3秒以上へ延ばした別の確認実験で比較した。方式・入力・設定・比較組・実行ファイルを固定し、順序だけ新しいseedで無作為化した。初回と確認を混ぜて平均せず、各実験の対応差と検定を別々に保存する。実施時刻も異なるため、両実験の平均値の変化をburn-in時間だけの因果効果とは扱わない。

## 事前登録

DynamicsではDX01/03/04/05/06/07の6族を、結果を見て追加・除外しない方針で登録した。DX02のInput Gainの異なる条件は、設定を揃えたDX07へ置き換えている。全体の[固定登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/registration.json)と[共通規約](Effects-Protocol-2026-11-05)に条件を保存した。

各族10block、block間5秒、CPU0、準備2秒＋測定4秒分、caseごとのburn-in3秒以上かつ1周以上。全caseをblock内でshuffleし、block対応の両側t検定と、登録比較族内のHolm補正を使う。

現在掲載する完了族: DX01, DX03, DX04, DX05, DX06, DX07。

## 初回との対応

[[logs/assets/effects-2026-11-05/dynamics/results/confirmation/effect-replication.png|alt=比較効果量の対応]]

各点は同じ族の1つの登録比較で、横軸は初回、縦軸は3秒確認のcandidate/reference平均比。対角線に近いほど観測した効果量が近い。これは異なる実験の要約値を図示したもので、初回と確認の各試行を新たなペアとして検定した図ではない。

| 族 | 条件数 | 比較数 | seed | 初回Holm有意 | 確認Holm有意 | 判定が変化 | 平均差の符号が変化 |
|---|---:|---:|---:|---:|---:|---:|---:|
| DX01 | 39 | 42 | 202611056118 | 42 | 42 | 0 | 0 |
| DX03 | 27 | 24 | 202611056119 | 24 | 24 | 0 | 0 |
| DX04 | 27 | 18 | 202611056120 | 16 | 17 | 1 | 1 |
| DX05 | 27 | 18 | 202611056121 | 12 | 11 | 9 | 0 |
| DX06 | 36 | 40 | 202611056122 | 29 | 34 | 9 | 1 |
| DX07 | 15 | 6 | 202611056123 | 6 | 6 | 0 | 0 |

「有意」は短縮・増加の両方を含む。判定の変化がなくても効果量が完全に一致するという意味ではない。差を検出しないことも同等性の証明とはしない。95%CIは個別比較の区間で、Holm補正した同時信頼区間ではない。検定の標本は各族10個のブロック内対応差とする。

## 変化した比較

| 族・比較 | 初回差 ns/frame | 確認差 ns/frame | 確認差95%CI | 初回Holm p | 確認Holm p |
|---|---:|---:|---|---:|---:|
| DX04 comp.rmsiir.max.pad → comp.rmsiir.after.pad | -0.034274 | +0.088488 | [-0.008805, +0.185780] | 0.62974 | 0.069769 |
| DX04 comp.rmsiir.max.drums → comp.rmsiir.after.drums | +0.085185 | +0.094835 | [+0.026108, +0.163562] | 0.068209 | 0.024578 |
| DX05 limit.box.max.1.bass → limit.invbox.max.1.bass | +0.224747 | +0.166933 | [-0.028472, +0.362339] | 0.00014703 | 0.17065 |
| DX05 limit.triangle.max.1.bass → limit.invtriangle.max.1.bass | +1.669534 | +0.144952 | [+0.077701, +0.212202] | 0.45478 | 0.0070111 |
| DX05 limit.invbox.max.1.bass → limit.invtriangle.max.1.bass | +2.141392 | +0.553351 | [+0.384169, +0.722533] | 0.45478 | 0.0006162 |
| DX05 limit.box.max.5.bass → limit.invbox.max.5.bass | +0.177688 | +0.152981 | [+0.039711, +0.266251] | 0.0018717 | 0.075991 |
| DX05 limit.triangle.max.5.bass → limit.invtriangle.max.5.bass | +0.202427 | +0.221035 | [+0.125182, +0.316888] | 0.057319 | 0.0049659 |
| DX05 limit.box.max.5.pad → limit.invbox.max.5.pad | +0.106341 | +0.204320 | [+0.135723, +0.272916] | 0.11344 | 0.0011023 |
| DX05 limit.box.max.1.drums → limit.invbox.max.1.drums | +0.183427 | +0.166868 | [-0.136450, +0.470185] | 0.0012854 | 0.24475 |
| DX05 limit.triangle.max.1.drums → limit.invtriangle.max.1.drums | +0.192167 | +0.159634 | [+0.007394, +0.311874] | 0.018094 | 0.15208 |
| DX05 limit.box.max.5.drums → limit.invbox.max.5.drums | +0.221126 | +0.151920 | [+0.044913, +0.258926] | 0.0018717 | 0.074416 |
| DX06 f64.full.decoupled.b256 → f64.reuse.decoupled.b256 | +0.076797 | +0.169361 | [+0.093930, +0.244792] | 0.60026 | 0.007964 |
| DX06 f32.reuse.decoupled.b256 → f32.reuse.decoupled.b32 | +0.069692 | +0.052171 | [+0.023889, +0.080453] | 0.067465 | 0.024013 |
| DX06 f64.full.rmsafter.b256 → f64.reuse.rmsafter.b256 | +0.102940 | +0.246975 | [+0.184225, +0.309725] | 0.2561 | 0.00014919 |
| DX06 f64.reuse.rmsafter.b256 → f64.reuse.rmsafter.b32 | +0.104113 | +0.094958 | [+0.037144, +0.152773] | 0.10395 | 0.035816 |
| DX06 f32.full.rmsafter.b256 → f32.reuse.rmsafter.b256 | +0.119935 | +0.196545 | [+0.094682, +0.298407] | 0.2561 | 0.019916 |
| DX06 f32.reuse.rmsafter.b256 → f32.reuse.rmsafter.b32 | +0.113165 | +0.097744 | [+0.023596, +0.171893] | 0.0022092 | 0.082253 |
| DX06 f64.full.box.b256 → f64.reuse.box.b256 | -0.105519 | -0.249412 | [-0.339635, -0.159189] | 0.37817 | 0.0020862 |
| DX06 f32.full.box.b256 → f32.reuse.box.b256 | +0.120846 | +0.074735 | [+0.000218, +0.149252] | 0.040186 | 0.14838 |
| DX06 f64.full.invbox.b256 → f64.reuse.invbox.b256 | +0.027156 | -0.143021 | [-0.226588, -0.059454] | 0.61816 | 0.034018 |

DX04ではIIR RMSのDrumsで、検出後Maxの追加費用が確認実験で有意となった。Padでは平均差の符号が変わったが、初回・確認ともHolm補正後に差を検出しておらず、速度順位の逆転を示す結果とは扱わない。

DX05で判定が変化した9比較は、初回・確認の平均差がいずれも正である。約0.15〜0.22 ns/frameの小さい追加費用では、ばらつきと多重比較補正により検出の有無が変わった。初回のInverse Triangle・1ms・Bassにあった大きい1試行も含め、各実験で固定した全10試行を保持する。平均差が小さくなり有意になった比較もあり、p値の変化を効果量の増大や速度の逆転とは読み替えない。

DX06ではCompressorのf32化が22.76〜25.81%、Limiterの移動和だけf64にするmixedがf64比7.67〜12.08%短縮し、該当する全比較でHolm補正後も差を検出した。全f32 Limiterの速度差と、10分の音声試験で生じた移動和の累積誤差は別の判断材料とし、[精度・出力バッファ比較](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Precision-Buffer-2026-11-05)へ記録している。

DX06の分類変化9件は出力領域再利用とブロック長の比較に集中した。f64のInverse Boxでfull→reuse256の平均差が初回+0.027 ns/frame（Holm p=0.618）から確認−0.143 ns/frame（p=0.0340）へ変わったが、初回には差を検出していないため、確立した速度順位が逆転したとは扱わない。他の分類変化は平均差の符号を維持した小差であり、出力再利用が全方式で一律に高速になる結果でもない。

DX07は両方式のInput Gainを+6 dBへ揃えた比較で、6比較すべて初回と同方向かつHolm有意だった。ITUの4倍補間検出を使うLimiterはsample peak方式の2.463〜2.637倍のCPU時間となった。これはこの入力群・設定・実装の比較であり、検出精度と追加6サンプル遅延の音響上の違いを[同条件比較](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-TruePeak-Matched-2026-11-05)と併せて判断する。

## 再現資料

[初回・確認の全統計を対応付けたJSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/confirmation/comparison-summary.json)、[図と本文の生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/confirmation_summary.py)、[完了後監査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/audit_confirmations.py)。

- DX01: [3秒確認の全試行](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX01-performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX01-plan.json)、[初回結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX01-performance.json)
- DX03: [3秒確認の全試行](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX03-performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX03-plan.json)、[初回結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX03-performance.json)
- DX04: [3秒確認の全試行](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX04-performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX04-plan.json)、[初回結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX04-performance.json)
- DX05: [3秒確認の全試行](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX05-performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX05-plan.json)、[初回結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX05-performance.json)
- DX06: [3秒確認の全試行](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX06-performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX06-plan.json)、[初回結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX06-performance.json)
- DX07: [3秒確認の全試行](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX07-performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/confirmation/DX07-plan.json)、[初回結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX07-performance.json)
