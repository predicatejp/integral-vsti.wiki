# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import json,math
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
R=Path(__file__).resolve().parent
assert (R/'result/complete.json').exists()
a=json.loads((R/'result/comparisons.json').read_text())
plan=json.loads((R/'plan.json').read_text());assert len(a)==66 and plan['blocks']==10
labels={x['name']:x['original_case'].replace('standard/','').replace('/48000','') for x in plan['cases']}
for key in ['voice','effect']:
 rows=[x for x in a if ('/fx/' in x['name'])==(key=='effect')];n=math.ceil(len(rows)/2)
 fig,axes=plt.subplots(1,2,figsize=(15,max(4,.32*n+1.5)),layout='constrained')
 for j,ax in enumerate(axes):
  part=rows[j*n:(j+1)*n]
  for i,r in enumerate(part):
   m=r['change_percent'];lo=r['ci95_low']/r['before_mean']*100;hi=r['ci95_high']/r['before_mean']*100;c={'faster':'#168466','slower':'#c95c18','not_detected':'#79838d'}[r['classification']]
   ax.errorbar(m,i,xerr=[[max(0,m-lo)],[max(0,hi-m)]],fmt='o',markersize=4,color=c,markerfacecolor='white' if r['classification']=='not_detected' else c,capsize=2)
  ax.set_yticks(range(len(part)),[labels[r['name']] for r in part],fontsize=9);ax.invert_yaxis();ax.axvline(0,color='#333',lw=.8);ax.set_xlabel('Time change (%)');ax.grid(axis='x',alpha=.2)
 fig.suptitle('Conditional source comparison vs first candidate: '+key+' settings');fig.supxlabel('N=10 paired blocks. Pointwise 95% CI; filled markers: Holm p < 0.05 across all 66 comparisons.',fontsize=10);fig.savefig(R/(key+'-cpu.png'),dpi=160);plt.close(fig)
text=['# guarded配送の比較','', '| 条件 | before | after (ns/frame) | 変化率 | Holm p |','| --- | ---: | ---: | ---: | ---: |']
for r in a:text.append(f"| `{labels[r['name']]}` | {r['before_mean']:.3f} | {r['after_mean']:.3f} | {r['change_percent']:+.3f}% | {r['p_holm']:.3g} |")
(R/'RESULTS.md').write_text('\n'.join(text)+'\n')
for fx in ['delay','reverb','chorus','flanger','phaser','eq','compressor','limiter']:
 rs=[x for x in a if '/'+fx+'/' in x['name']]
 print(fx,{c:sum(r['classification']==c for r in rs) for c in ['faster','not_detected','slower']})
 for r in rs: print(labels[r['name']],round(r['change_percent'],3),r['classification'],round(r['p_holm'],5))
