# 共通配送の第2段階比較

基準はRound1の固定済みfirst実装と標準演奏バイナリ。各候補はSynthの設定配送だけを差し替え、FXのDSP・パラメーター換算はfirstのままとする。

- `verified-split`: 音源0〜33とFX34以降を分け、FXだけの更新ではVoiceへの配送を省く。
- `compact`: FXを先に適用し、音源設定が同じなら必要なときだけ正規化値を保存して`effect_changed`を返す。
- `compact-master`: compactのMaster専用shortcutに限り、比較範囲を14以降から14〜33へ狭める。
- `compact-slice`: compact-masterのFXだけを更新するearly-return内に限り、正規化値の保存を追加FX部分（34以降）のslice copyへ変更する。Master専用fast pathはMaster位置13と追加FX部分だけを保存する。比較済みの不変範囲を再コピーせず、新しい分岐は追加しない。通常配送の末尾にある全配列保存は維持する。

48 kHz、256 frames、2秒の準備演奏と4秒の計測演奏。各FXのOff saw-chords、On saw-chords、On auto-cutoff、On auto-volume、On auto-phase-modの40条件とFX専用automation26条件を維持する。66条件×4候補=264対応比較を同一のHolm familyとする。10ブロック、実時間100 ms以上かつ1完全演奏以上のburn-in、ブロック間5秒、seed=2026110711、CPU6。

`prepare.py`の既定はsource/plan生成だけである。`--build`で初めてコンパイルする。生成された性能用Rustは、firstの標準ソースのSynth参照先1箇所だけが異なる。`source-manifest.json`と`build-manifest.json`へ元ソース・候補・生成ソース・バイナリのSHAを保存する。

音声は全264条件に加え、8FX×4候補×2種=64条件を検証する。追加条件は各FXの先頭の専用automationとMaster（−18〜0 dB、3秒周期）を同時に変更し、2種目ではFXを0.25秒ごとにOn/Offする。音声専用バイナリであり、性能用バイナリへ追加分岐を混ぜない。最初の2秒を含む全6秒と末尾4秒の両方で誤差RMS/参照RMS≤1e−4を検査し、最大絶対差も記録する。常時Offと追加条件のOff区間はbit一致を要求する。波形RAWは検査後に削除し、指紋と誤差を残す。

正式測定の解除後に、task rootから実行する。準備・音声検証を外側の共通ロックで囲み、`paired.py`は自分で同じロックを取得するため外側で二重取得しない。

```sh
flock -x perf.lock taskset -c 6 analysis-env/bin/python experiments/shared/stage2/prepare.py --build
flock -x perf.lock taskset -c 6 analysis-env/bin/python experiments/shared/stage2/audio_audit.py
analysis-env/bin/python harness/paired.py experiments/shared/stage2/plan.json experiments/shared/stage2/results
```

性能測定は`audio-complete.json`の`all_passed`を確認してから開始する。結果の採否は対応比較を用い、初回の音源全体最適化と配送変更の効果量を混同しない。
