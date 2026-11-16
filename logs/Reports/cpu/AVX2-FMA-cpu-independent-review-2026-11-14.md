# AVX2/FMA 起動境界の独立レビュー

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

対象は `cpu-gate` の a4b32e68dea2d222cd495cdde29d994061ce7429 と同じ `src/cpu.rs` / `src/lib.rs`。公開作業ツリーの両ファイルとも SHA256 が一致した。レビューにより修正を要求する問題は見つからなかった。

## CPU/OS と呼出し順

`ModuleEntry` / `InitDll` は整数命令の検出関数へ直接ジャンプする。`GetPluginFactory` も裸関数で検出を先に呼び、成功後だけ普通のRust関数へ入る。FactoryをModuleEntryより先に呼んでも同じ拒否が働く。失敗経路はEAX全体を0にするため、boolとしてのfalseだけでなくFactoryから返す64bitのnullも成立する。

CPUID leaf 0でleaf 7の存在を確認し、leaf 1ではAVX/FMA/XSAVE/OSXSAVEとコンパイル時依存のSSE3/SSSE3/SSE4.1/SSE4.2を確認する。XGETBVはこの確認後だけ実行し、XCR0のXMM/YMMを共に要求する。最後にleaf 7のAVX2を確認する。マスク0x1c181201と要求bitの対応を照合した。

Rustの通常のfeature検出macroはコンパイル時に有効なfeatureをtrueへ置き換え得るので、拒否の根拠にはしない。裸関数の本体が指定した命令だけとなる点は、Rustの[裸関数の仕様](https://doc.rust-lang.org/reference/attributes/codegen.html#the-naked-attribute)と[global assemblyへ変換する実装の説明](https://blog.rust-lang.org/2025/07/03/stabilizing-naked-functions/)に対応する。要求featureでコンパイルした通常Rust実装へ入るのは成功後だけである。

## ABI と巻戻し

CPUIDが破壊するRBXはpush/popで保存し、他に変更するEAX/ECX/EDXはLinux/Windowsともcaller-saved。Windows Factoryはshadow space32 byteとalignment用8 byteの合計40 byteを確保する。Linux Factoryは8 byteの調整でcall直前の16 byte alignmentを満たす。末尾ジャンプのModuleEntry/InitDllは独自のstack frameやnonvolatile変更を持たない。

Factoryのstack確保と検出関数のRBX保存にはSEH/CFIがあり、エピローグは復元してretする。Windowsの[呼出規約](https://learn.microsoft.com/en-us/cpp/build/x64-calling-convention?view=msvc-170)と[プロローグ/エピローグ](https://learn.microsoft.com/en-us/cpp/build/prolog-and-epilog?view=msvc-170)、Rustの[裸関数の巻戻し規則](https://doc.rust-lang.org/reference/inline-assembly.html#rules-for-naked-inline-assembly)に照らして整合している。通常Rust側のFactory作成はextern system境界であり、今回の変更でRust panicをホストへ流す経路を導入していない。

## 実行証拠との照合

Linux generic/globalの13 CPU条件ずつ計26結果、Windows stable/MSRVの各8結果、Windows ABI stable/MSRVの各2結果のreturncodeは全て0。Windowsの各ビルドで20命令位置のRtlVirtualUnwind検査が通過している。ELFのFactory FDEはCFA16→8、検出関数はRBX=cfa−16とpop後restoreを持つ。PEのstack allocation40 byte、RBX pushも対応するUNWIND_INFOにある。

起動前のELF/PE初期化も検査対象に含まれている。ELF初期化の抜粋はbaseline整数命令で、PE TLS callbackは0件。実ライブラリ全体の負例ロード成功を、入口だけの逆アセンブルとは区別して確認した。依存、Rust、linker、起動境界の変更後には同じ製品全体のロード試験を再度行うという運用が適切である。

検査データのSHA256と個別returncodeは [証拠のhash一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/cpu-independent-review/cpu-startup-independent-evidence.json) に記録した。

[レビュー対象のhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/cpu-independent-review/cpu-startup-independent-review.json)・[起動ゲートの実装・実行結果](AVX2-FMA-cpu-startup-2026-11-14)・[調査索引](AVX2-FMA-2026-11-14)
