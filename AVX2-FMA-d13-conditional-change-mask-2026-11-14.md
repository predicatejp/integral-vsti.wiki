# D13：比較結果を条件選択でbitへ反映する

改善すべき課題：f64比較からXMM→整数転送・AND・可変shiftへ続く依存関係を短くする。

D08のu64::from(a != b)によるbit生成を、if a != bでbitを追加する表現へ変更する。本体は+3/−1行で、API・State・ハーネスは同じ。

生成コードでは新しいjumpは増えず、VUCOMISDとCMOVNE/CMOVPへ変わった。bitのshiftが比較より先へ移動し、XMMから整数レジスターへの転送3か所が0になる。NaNを変更、±0を同値とする規則は保持する。callerのstack760Bとstack参照156は同じで、総命令は同じobjdump --no-show-raw-insn方式で889から896へ増える。依存関係の短縮が速度へ反映されるかをD08との標準41ケース・10ブロックで比較する。49テスト成功。

[ASM・試験記録](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d13-conditional-change-mask/preflight.json)、[比較ループ](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d13-conditional-change-mask/comparison-loop.asm)、[変更差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d13-conditional-change-mask/after.patch)。

[調査の索引](AVX2-FMA-2026-11-14)

## 判定

標準41ケース・10ブロックでは全41ケースが差未検出で、全410比較の音声は一致した。生成命令の変化は実測の短縮へ結び付かなかったため採用しない。
