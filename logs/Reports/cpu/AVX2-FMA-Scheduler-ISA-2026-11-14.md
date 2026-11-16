# CPUモデル指定のISA監査

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

[調査の索引](AVX2-FMA-2026-11-14)

A11/Haswell、A12/Skylake、A13/Zen 2について、「同じISAだけのスケジューラ比較」という説明を撤回する。3候補はCPUモデル別コード生成の参考測定として保存し、配布候補はgenericの`+avx2,+fma`を維持する。

測定済みバイナリのmetadataから実コンパイル引数を取り出し、stable 1.99.1とMSRV 1.95.0、Linux/Windowsの各targetで照合した。BMI1/2、F16C、MOVBE等は明示無効化されており、Rustの`--print cfg`に出るfeature集合はA01の範囲内だった。Linuxは同一、Windowsは既定の`cmpxchg16b`が3候補で無効となる差があった。

このcfg一覧だけではLLVM専用featureを列挙できない。生成IRには`target-cpu=haswell/skylake/znver2`が残り、そのCPUモデルの既定機能が有効になる。公式の[LLVM X86定義](https://github.com/llvm/llvm-project/blob/main/llvm/lib/Target/X86/X86.td)では、SkylakeのPRFCHW/CLFLUSHOPT、Zen 2のPRFCHW/CLZERO/MWAITX等がモデルに含まれる。今回の明示無効化一覧はこれらを覆っていない。

同じ書込みprefetchを小さな独立ソースから生成すると、実際のコンパイラーでも次の命令差が現れた。このprobeのintrinsic使用だけに`RUSTC_BOOTSTRAP=1`を設定し、製品や速度測定のビルド設定は変更しない。

| Toolchain | 設定 | 生成命令 |
| --- | --- | --- |
| stable | a01-avx2-fma | prefetcht0 |
| stable | a11-tune-haswell | prefetcht0 |
| stable | a12-tune-skylake | prefetchw |
| stable | a13-tune-znver2 | prefetchw |
| 1.95.0 | a01-avx2-fma | prefetcht0 |
| 1.95.0 | a11-tune-haswell | prefetcht0 |
| 1.95.0 | a12-tune-skylake | prefetchw |
| 1.95.0 | a13-tune-znver2 | prefetchw |

現在のDSPにこのprefetchを追加したわけではない。CPUモデルの指定が追加命令を許可することを、抽象的なcfg比較から分けて確認した。命令集合が固定されていないため、性能差を純粋なスケジューラ差と解釈せず、現行CPU起動ゲートの配布設定としても採用しない。

[cfg全16条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/scheduler-isa/scheduler-target-features.json)、[生成IR属性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/scheduler-isa/scheduler-llvm-features.json)、[prefetchのコマンドとASM](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/scheduler-isa/scheduler-prefetch-proof.json)、[probeソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/scheduler-isa/prefetch.rs.txt)。

[記録中のパス表記](AVX2-FMA-Reproduction-Paths-2026-11-14)。
