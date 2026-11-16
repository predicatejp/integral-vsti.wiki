# S1: DSP状態のメモリー量

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と方法

設定キャッシュを整理する最適化が、保持メモリーを増やしていないか確認する。27ecc45と8c9754dを同じRust 1.99.1・Linux x86_64でコンパイルし、各Stateのsize_of/align_ofを読み出した。sizeof取得だけを一時コピーへ加え、本体の型定義は変えない。これは保持状態のサイズであり、プロセス全体のRAM・スタック・共有波形テーブルの合計ではない。

## 結果

32Voiceを内包するSynthesizerStateは141,536→114,408 bytes、27,128 bytes（19.17%）小さくなった。発振器のテーブル記述を静的参照へまとめた効果が大きい。Envelopeは段と入力を保持するため128→136 bytesへ増えるが、全体は縮小した。親のStateには子が含まれるため、表の値を加算しない。

[[logs/assets/optimization-12h-2026-11-04/S1-state-size/state-size.png|alt=各DSPコンポーネントの状態サイズ変化]]

| State | Before bytes | After bytes | Difference bytes | Alignment |
|---|---:|---:|---:|---:|
| synth | 141536 | 114408 | -27128 | 8 |
| voice | 4408 | 3560 | -848 | 8 |
| oscillator | 1144 | 856 | -288 | 8 |
| envelope | 128 | 136 | +8 | 8 |
| filter | 288 | 288 | +0 | 8 |
| distortion | 64 | 64 | +0 | 8 |

## 再現

両checkoutを固定基準へ合わせ、afterにcandidate.patchを適用する。

```sh
python3 measure_state_sizes.py --before before --after after --output sizes
```

- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/S1-state-size/candidate.patch)
- [measure_state_sizes.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/S1-state-size/measure_state_sizes.py)
- [state-sizes.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/S1-state-size/state-sizes.json)
