# 最終音声比較の実行手順

- 固定main `ba12d024181de0270be8b067b2f3d8b894181ebf` と最終treeを比較する。基準はgeneric、最終はAVX2/FMA。シナリオはbaselineの41条件に固定する。
- `build-final-audio.py TREE DESTINATION [--baseline]` はsrcを外部検証ディレクトリへコピーし、同じxoshiro256+生成式の初期seedだけを両側で決定論化する。通常のDSPコードを変更しない。Synth設定APIが借用へ変わった場合は初期設定はfull set、通常automationは既知indexのcandidate bitをset_automated_parametersへ渡す。Pitchは従来経路。coherent-volumeの13/10更新も対応するcandidate bitへ適応し、変換をmetadataへ記録する。canonical harness hashと実際のcompiled harness hashを別々に記録する。
- 実行時の引数はRATE BLOCK SECONDS CASE OUTPUT [index=value ...]。標準/manifest群は準備2秒後の全4秒、coherent専用mainは開始直後からの全4秒を出力し、位相合わせ/時間ずらしを行わない。
- checkerは既存 `wiki/assets/optimization-12h-2026-11-14/V66-final-audio/check-audio-rms.py` を使用。左右別f64/f32 absolute RMS最大≤1e−4を合否とし、peakは併記、無音条件は厳密0を確認する。
- manifestは `wiki/assets/optimization-12h-2026-11-14/reproduction/{stress,effects-slots}-manifest.json`。標準41×3=123、stress116×3=348、effects90×3=270、計741条件。レートは44100/48000/96000。standardのblockはchecker既定256（個別manifestは指定値）。
- ビルドは内部でSH measurement.lock＋EX build.lock、CPU8–15。checkerはNumPy importより前から外側でSH＋CPU8–15を指定する。時間測定は行わない。raw波形はTemporaryDirectoryで削除、reference cacheを使用する場合は最終記録後に削除。
- Windowsでは同じharness/初期seed/sourceコピーをMSVC/静的CRT/AVX2/FMAでコンパイルし、metadataのbinary hashを更新して既存Wine起動wrapperへ渡す。root側のWindowsツール構成を利用する。

```sh
python3 build-final-audio.py baseline final-audio-reference --baseline
python3 build-final-audio.py FINAL_TREE final-audio-candidate
flock -s measurement.lock taskset -c 8-15 <python-venv>/bin/python \
  wiki/assets/optimization-12h-2026-11-14/V66-final-audio/check-audio-rms.py \
  final-audio-reference/audio final-audio-candidate/audio results/final-standard-44100.json --rates 44100
```

stress/effectsでは `--manifest ...` を指定し、1レート・1群ごとに共有lockを解放して速度測定と交互に実行する。coherent-volume90条件は既存の専用main＋manifestを `--audio-main` へ渡して別exportを生成する。metadataのharness hash一致を保つため基準・最終とも同じ専用mainを使用する。
