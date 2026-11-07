# 第2回正式比較の独立再計算と残存悪化の照合

全17,000生値、425条件、各20ブロックから平均・標本SD・中央値・min/max、対応差、両側t、自由度19のCI、全425件Holmを独立に再計算した。平均の最大差2.28e−13 ns、t値5.69e−14、Holm p値2.11e−15以内で、集計の丸め差として整合している。符号反転結果の425件Holmも再構成して一致した。

一次判定は183短縮・20悪化・222未検出、符号反転は191短縮・22悪化・212未検出。一次の判定を感度分析へ差し替えない。両者の分類不一致20件と、初回22悪化からの推移は `round2-independent-statistics.json` に列挙した。初回悪化の11件が残存、9件は新たな一次検出、旧11件は今回一次では検出しなかった。

Shapiro p<.05は313/425、|lag1|>.5は7/425。クールタイムと対応付けだけで分布の独立性・正規性を保証したとは扱わない。

## Reverb/EQの追跡

|条件|元draft ns/frame|第2候補 ns/frame|対応差 ns/frame|変化率|一次Holm p|
|---|---:|---:|---:|---:|---:|
|standard/reverb/48000/off/sine-mono|13.0479|13.9441|+0.8963|+6.869%|8.526e-08|
|standard/reverb/48000/off/square-lead|33.2791|33.4455|+0.1664|+0.500%|3.485e-05|
|standard/reverb/48000/off/slow-pad|280.8885|281.8280|+0.9395|+0.334%|2.885e-06|
|standard/reverb/48000/off/idle-pad|0.7833|0.7697|-0.0135|-1.727%|1|
|standard/eq/48000/off/idle-pad|0.7891|0.7815|-0.0076|-0.969%|1|
|standard/eq/48000/off/auto-width|241.3715|245.8099|+4.4384|+1.839%|0.02338|

Reverb Off hard-leadは一次では差未検出だが符号反転では悪化。EQ Off phase-mod-bellは初回の約+0.408%に対して今回も点推定+0.401%だが、今回一次では差未検出となった。これらを改善した証拠にはしない。

## 既存の配置探索との照合

初回候補を対照としたhot-order探索では、Reverb Off sine−1.533 ns、idle−0.184 ns、square−0.289 nsを得た。第2回で元draftを対照にした値はそれぞれ+0.896、−0.014、+0.166 nsとなった。対照・生成binary・実施時刻が異なるので、旧差と新差を単純に合算して「配置で解消した」とは説明できない。

`experiments/layout/review.md` のコード確認は状態オフセット・整列の変化を示すが、ヒープの実アドレスやcache missを測った資料ではない。実行順をシャッフルしても、binaryに固定されたコード位置や生成命令列の影響を無作為化したことにはならない。OffではReverbのサンプル処理を呼ばないため、Padé近似やリング演算数がOff悪化の直接の原因とはいえない。

EQ Off auto-widthは初回のlayout候補計画に含まれていなかった。今回の+4.438 nsを、旧layoutのOn/off代表ケースの結果だけで説明・容認しない。自担当2本のSynth差分はrepr(C)とFX末尾移動だけであり、Width配送の処理本文自体は元draftと同じだった。

## 小さい追加候補の優先順

1. **EQだけSynthの配置を元へ戻す**：EQ DSPのSoA・Peak式・係数近似を維持して、repr(C)とFX末尾移動だけを戻す。Off auto-widthを含め配置の効果を独立に確認でき、状態数や新しい抽象化は増えない。
2. **Reverb finish_sampleのインライン境界**：現在すでに`#[inline]`を持つため、属性削除と`#[inline(always)]`を各1案にする。処理式を変えず、generate_samples/1sampleの生成コード境界だけを検査する。単なる属性変更でもOnの呼出し費用や別ケースの生成コードへ影響するため、Offだけの最良値で選ばない。
3. **Reverbの元8遅延線Stateを維持する保守案**：共通リングを戻して、状態量を増やさないPadé[3/3]/4・出力射影だけを残す。固定時の約30%の単体利益を失う可能性と、Decay操作の大きい短縮を分けて比較する。既存`reverb-pade-projection`は元の状態配置を保つ近い候補だが、その以前の計時値を新案の結果として転用しない。

EQのprocess_sample/set_parametersへの追加inlineは既存core-inlineのOffで約+1.99%/+2.26%があり、優先度を下げる。64 bytes整列だけの案もEQ Off Sineで+10.69%、front配置はReverb/ EQのSineで悪化したため、一律の整列拡大や新しいpaddingを推奨しない。

この追加案は原因候補を切り分ける提案で、短縮を確認した実装ではない。新しい計時を行う場合は元draft・第2候補・追加候補を同じブロックへ固定し、全条件の悪化を別の利益で相殺しない。今回の独立確認では新しい速度測定を行っていない。

## 根拠

- `round2/formal/{raw.jsonl,comparisons.json,statistics.json,permutation-sensitivity.json}`
- `experiments/layout/{candidates.py,review.md,result/comparisons.json}`
- `experiments/layout-front/{candidates.py,result/comparisons.json}`
- `experiments/core-inline/{plan.json,result/comparisons.json}`
- `reports/round2-independent-statistics.json`
