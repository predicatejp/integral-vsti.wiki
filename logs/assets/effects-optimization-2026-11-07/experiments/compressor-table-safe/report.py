# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import json
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
R=Path(__file__).resolve().parent
assert (R/'result/complete.json').exists()
a=json.loads((R/'result/comparisons.json').read_text())
variants=['ln','exp','both']; cases=[r['name'].split('/',1)[1] for r in a if r['name'].startswith('ln/')]
fig,ax=plt.subplots(figsize=(13,5),layout='constrained')
v=np.array([[next(r['change_percent'] for r in a if r['name']==f'{x}/{c}') for c in cases] for x in variants])
im=ax.imshow(v,cmap='BrBG_r',vmin=-15,vmax=15,aspect='auto')
for i,x in enumerate(variants):
 for j,c in enumerate(cases):
  r=next(r for r in a if r['name']==f'{x}/{c}');suffix='*' if r['classification']!='not_detected' else ''
  ax.text(j,i,f'{v[i,j]:+.1f}{suffix}',ha='center',va='center',fontsize=10,color='white' if abs(v[i,j])>10 else '#222')
ax.set_xticks(range(len(cases)),[c.replace('standard/','') for c in cases],rotation=38,ha='right');ax.set_yticks(range(3),['ln table','exp2 table','both tables'])
ax.set_title('Compressor tables vs first candidate: research only, not selected')
fig.colorbar(im,ax=ax,label='Time change (%)',extend='both')
fig.supxlabel('N=10 paired blocks; 100 ms burn-in + at least one full render; 5 s cooldown.\n* Holm p < 0.05 across 33 comparisons. Baseline differs from original draft at tiny Knee.',fontsize=10)
fig.savefig(R/'table-cpu.png',dpi=170)
lines=['# テーブル比較の計時結果','', '3案とも元draftとの極小Knee境界の出力一致を満たさないため不採用。以下は初回候補との研究比較であり、最終改善率ではない。','', '| 案・条件 | before ns/frame | after ns/frame | 変化率 | Holm p |','| --- | ---: | ---: | ---: | ---: |']
for r in a: lines.append(f"| `{r['name']}` | {r['before_mean']:.3f} | {r['after_mean']:.3f} | {r['change_percent']:+.2f}% | {r['p_holm']:.3g} |")
lines+=['','lnだけは固定単体で約13%短縮した。一方、exp2を表へ置き換えると補間・整数指数の組立ての費用が増えた。Offの差はエフェクト処理以外の生成コード配置にも依存するため、関数計算の短縮と解釈しない。','']
(R/'RESULTS.md').write_text('\n'.join(lines))
