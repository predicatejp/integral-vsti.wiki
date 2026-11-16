# 初回30ブロック比較の独立レビュー

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

[調査の索引](AVX2-FMA-2026-11-14)

固定main `ba12d02` と候補 `3e802dc` の最初の48kHz比較を、生の測定結果から独立に再計算した。対応t検定、df=29、平均・標準偏差・中央値・95%信頼区間、41ケースを1族とするHolm補正、および判定は保存結果と一致した。

| OS | 短縮 | 差未検出 | 悪化 | 候補の最大平均ns | 200ns以内 |
| --- | ---: | ---: | ---: | ---: | ---: |
| linux | 40 | 1 | 0 | 242.996 | 34/41 |
| windows | 36 | 3 | 2 | 241.207 | 34/41 |

各OSは30完全ブロック、1ブロック82実行、計2,460実行。seedから全シャッフル順を再現し、欠測・重複がないことを確認した。ブロック間の29休止は全て5秒以上、全実行でburn-inは10ms以上かつ完全scenarioを1回以上通る。2秒分の準備音声と4秒分の測定音声、48kHz・256frameブロック、CPU0固定も照合した。時刻区間は単調で、ns/frameは計測nsを192,000frameで割った値と一致する。

実binary/harness/sourceのhashを再計算し、DSP sourceは指定したmain/候補commitの内容と一致した。音色・ノート・オートメーション・計測部分の内容も共通。ハーネスのAPI適応にソース表記差があったため、後述の共通ハーネスによる再構築で実行命令と定数が一致することも確認した。

WindowsではSquare Leadが+1.797ns（Holm p=.02377）、Hard Leadが+3.617ns（p=5.08×10⁻⁷）悪化した。どちらもbefore/afterの先行回数は15対15。任意の1ブロックを除いた30通り全てでも、対応t検定/Holmの悪化判定が残った。参考の符号検定/HolmはHard Leadを悪化（26/30ブロックで遅く、p=.000297）、Square Leadを差未検出とする。符号検定は中央値方向の別の検定であり、既存の平均差による主判定を置き換えない。

![Windowsのブロック内時間差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/initial30-review/windows-paired-differences.svg)

点は各ブロックの対応差、菱形は平均、横線はケースごとの95%信頼区間。正は候補が遅い。図の信頼区間はHolm同時区間ではなく、主判定は補正p値による。

C09 Windowsと候補の`.text`は配置を含めて完全一致した（raw 376,832 bytes、SHA256 `470f79bc1a1296992c37f0466c1c6b6f686d797337ce6c208694f7e98f96e6dc`）。`.data/.pdata/.gfids/.tls/_RDATA/.reloc`も一致する。`.rdata`の29byte差はpanic Locationの行番号18byteとPE Debug Directory/CodeView識別情報11byteで、波形定数の差ではない。ソースのLinux限定inline指定、test内の端点変更、benchmarkが使わないCPU入口はWindowsの測定命令を変えていない。

C09の10ブロックでもSquare Leadの平均差は+4.341nsだったが、Holm p=.0653で差未検出だった。差未検出は同等性の証明ではない。最初の30ブロックで判定が変わったことを、候補へ新しい命令差が入った証拠としては扱わない。Hard LeadはC09の+0.643nsから今回の+3.617nsへ変わったが、その原因を命令差とは特定できない。

旧mainのハーネスと候補の恒久cfgアダプターにはソース表記差がある。これを確認するため、同じ恒久ハーネスをmainへ`owned_parameter_api`付きでコンパイルした。旧mainの測定binaryと比較すると両OSとも`.text`は完全一致し、Linuxの`.rodata`も一致した。残る差はpanic Location行番号18byteと、WindowsのPE時刻/PDB識別情報11byteだけだった。命令・音色定数・計測定数の変更はないため、この表記差を理由に初回30ブロックを無効にせず、全測定値と悪化判定を実装対策の根拠として保持する。

分布の診断ではShapiro p<.05がLinux31/41、Windows26/41にあり、差の最大絶対lag-1相関は各.536/.551だった。5秒休止だけで独立性を証明したとは扱わず、主判定に加えて符号・1ブロック除外の結果を併記する。参考診断を用いて既存の判定基準を変更していない。

[統計・条件・hashレビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/initial30-review/final-statistical-review.json)、[独立計算ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/initial30-review/review-final-statistics.py.txt)、[Windowsの生成コード比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/initial30-review/final-windows-c09-code-review.json)、[rdata全差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/initial30-review/final-windows-c09-rdata-diff.json)、[2音色の元分布](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/initial30-review/final-windows-c09-timing-distribution.json)。[パス表記の対応](AVX2-FMA-Reproduction-Paths-2026-11-14)。

[共通ハーネスによるmain再構築の全セクション比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/initial30-review/canonical-baseline-code-review.json)、[そのデータ差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/initial30-review/canonical-baseline-data-diff.json)。
