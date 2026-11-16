# O26：通常波形テーブルの32byte整列

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

AVXによる通常波形の2レーン読出しは、各テーブルから4個のf64係数を32byteずつ取得する。従来の`include_bytes!`だけでは配列の型のアラインメントは1だった。実行ファイルを調べると、このセルがキャッシュラインを跨ぐ配置になっていた。

| 実行形式 | 変更前の先頭VA | mod32 / mod64 | 整列後の先頭VA | mod32 / mod64 |
|---|---|---:|---|---:|
| Linux ELF | 0xac90 | 16 / 16 | 0xaca0 | 0 / 32 |
| Windows PE | 0x1427e5e79 | 25 / 57 | 0x1427e5e80 | 0 / 0 |

![32byteセルの配置](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o26-alignment/cells.svg)

図は64byte境界に対するセル位置を示す。変更前は隣り合うセルの一方が境界を跨ぐ。配列全体を`repr(align(32))`で配列本体を所有する静的領域へ置き、読み出す計算式・Horner順・係数を保持した。全81テーブルのoffsetも32の倍数なので、全ての32byteセルが同じ境界へ揃う。

## 容量と音声値

16,103,200-byteの係数blobを実ELF／PEから検索し、各ファイルに1個だけ存在することと、元のSHA-256に一致することを確認した。静的データの複製は発生しない。ELF全体は62,413,664→62,413,704 bytes（+40）、PEは58,101,760 bytesのままだった。変更は`wavetable.rs`の7行追加・1行削除で、新しいunsafeを加えていない。

Windows Oscillator35テストが成功した。最終sourceの整列assert・全Table端点のMiriも1.53秒で成功し、性能測定候補と最終source全体のhashが一致することを確認した。

## 記録

- [ELF／PEの先頭VA・容量・blob個数・hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o26-alignment/o26-binary-alignment.json)
- [全Table offset](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o26-alignment/o26-table-offsets.json)
- [変更patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o26-alignment/alignment.patch)
- [Windowsテスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o26-alignment/o26-windows-tests.json)、[ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o26-alignment/o26-windows-tests.log)
- [Miri条件と結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o26-alignment/miri-final-4736-alignment.json)、[ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o26-alignment/miri-final-4736-alignment.log)
- [性能候補と最終sourceの同一性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o26-alignment/o26-final-source-identity.json)
- [全体の音声精度検証](AVX2-FMA-final-audio-2026-11-14)

速度は固定mainに対する[Linux](AVX2-FMA-o26-aligned-table-linux-2026-11-14)／[Windows](AVX2-FMA-o26-aligned-table-windows-2026-11-14)の対応30ブロック比較で判定する。
