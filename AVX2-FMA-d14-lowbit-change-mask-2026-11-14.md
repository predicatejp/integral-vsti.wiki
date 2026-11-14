# D14：取り除く候補bitを再利用する

改善課題：候補走査の可変bitシフトを、既に計算する次のmaskからのXORで省けるか検証する。

候補の最下位bitを取り除く既存処理next=pending & (pending−1)から、取り除いたbitをpending ^ nextで得る。可変bitシフト3か所をXORへ置き換え、入力比較・NaN/±0の意味は保持する。APIとStateは変えない。D13の条件選択表現も含め、D08との比較とする。49試験成功。

同じobjdump --no-show-raw-insn方式でcaller全命令を再集計するとD08=889、D13=896、D14=895命令。stackはいずれも760B、可変シフトはD08/D13の4か所からD14の1か所へ減る（残る1か所は呼出し元の候補mask生成）。総命令数だけで性能は判断せず、標準41ケース・10ブロックで比較する。

[ASMと試験](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d14-lowbit-change-mask/preflight.json)、[比較ループ](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d14-lowbit-change-mask/comparison-loop.asm)、[D08からの差分](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/d14-lowbit-change-mask/after.patch)。

[調査の索引](AVX2-FMA-2026-11-14)

## 判定

標準41ケース・10ブロックの結果はhard-leadのみ約0.182 ns短縮し、40ケースが差未検出、音声は全比較で一致した。対象のオートメーションに改善がなく、不採用とする。
