from pathlib import Path
import json,collections
R=Path(__file__).resolve().parent.parent
rows=json.loads((R/'round1/formal/comparisons.json').read_text())
s=json.loads((R/'round1/formal/permutation-sensitivity.json').read_text())
slow=[r for r in rows if r['classification']=='slower']
nonnormal=sum(r['shapiro_p'] is not None and r['shapiro_p']<.05 for r in rows)
p=R/'report-drafts/Effects-Optimization-2026-11-07.md';text=p.read_text()
section='''## 初回比較で判明した改善と悪化

最初の候補をそのまま最終案にはしなかった。425条件中167条件で短縮、22条件で増加が検出され、236条件は有意差を検出しなかった。特にOffの単音ではReverb +10.40%、Chorus +9.85%、Limiter +7.93%だった。OffではエフェクトDSPを実行しないため、これらをアルゴリズムの処理量だけで説明せず、音源Stateの配置と生成コードを切り分けた。

![初回のOff条件](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/figures/standard-off-heatmap.png)

単体の固定OnではReverb約32%、EQ・Compressor約43%の短縮があった。これらはエフェクト単体の数値であり、音源全体のCPU負荷低減率とは区別する。

![初回の単体固定条件](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/figures/unit-fixed.png)

### 悪化を検出した全条件

| 条件 | 元の平均 ns/frame | 初回候補の平均 | 対応差 ns/frame | 変化率 | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: |
'''
for r in slow:section+=f"| `{r['name']}` | {r['before_mean']:.3f} | {r['after_mean']:.3f} | {r['difference_mean']:+.3f} | {r['change_percent']:+.3f}% | {r['p_holm']:.3g} |\n"
section+='''
### 非正規性に対する感度分析

対応差のShapiro–Wilk検定は305/425条件でp<0.05、ラグ1相関の絶対値が0.5を超えたのは5条件だった。20ブロックのt検定だけに結論を依存させないため、対応を維持した符号反転置換検定を131,071回、固定seedで追加した。これは元の一次判定を都合よく置き換えるための検定ではない。

置換検定でも425条件全体にHolm補正を適用すると、短縮176・差を検出せず223・増加26条件となった。一次判定で増加した22条件はすべて増加のままだった。追加4条件も記録し、悪化の確認対象へ含めた。無作為化とクールタイムは温度・順序の偏りを減らすが、CPUの長時間変動を消す保証ではない。配置や式を探索データで選んだ後は、独立した固定計画で元draftと再比較する。

[初回の全統計](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/formal/measurements.csv) · [感度分析](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/formal/permutation-sensitivity.json)
'''
text=text.replace('<!-- ROOT: 統計の感度分析、最終採否、全データリンク -->',section+'\n<!-- ROOT: 最終採否、全データリンク -->')
p.write_text(text)
print('first formal section',len(slow),'regressions',nonnormal,'Shapiro')
