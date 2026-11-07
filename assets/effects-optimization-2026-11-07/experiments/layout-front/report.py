# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import json
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
R=Path(__file__).resolve().parent
assert (R/'result/complete.json').exists()
a=json.loads((R/'result/comparisons.json').read_text())
print(a[0]['name'])
variants=list(dict.fromkeys(x['name'].split('/')[1] for x in a));effects=['delay','reverb','chorus','flanger','phaser','eq','compressor','limiter']
fig,axes=plt.subplots(3,1,figsize=(11,9),layout='constrained')
for ax,case in zip(axes,['off/sine-mono','on/sine-mono','off/phase-mod-bell']):
 for j,v in enumerate(variants):
  part=[next(x for x in a if x['name']==f'{fx}/{v}/{case}') for fx in effects]
  pos=np.arange(8)+(j-.5)*.3;mean=np.array([x['change_percent'] for x in part]);lo=np.array([x['ci95_low']/x['before_mean']*100 for x in part]);hi=np.array([x['ci95_high']/x['before_mean']*100 for x in part])
  ax.bar(pos,mean,.28,label=v);ax.errorbar(pos,mean,yerr=np.stack([mean-lo,hi-mean]),fmt='none',ecolor='#333',capsize=2)
  for x,y,row in zip(pos,mean,part):
   if row['classification']!='not_detected':ax.text(x,y+(.2 if y>=0 else -.2),'*',ha='center',va='bottom' if y>=0 else 'top')
 ax.set_xticks(range(8),effects);ax.set_ylabel('Change (%)');ax.axhline(0,color='#333',lw=.7);ax.set_title(case)
axes[0].legend();fig.suptitle('Metadata before Voice array: exploration vs first candidate')
fig.supxlabel(f'N=10 paired blocks. Pointwise 95% CI; * Holm p < 0.05 across all {len(a)} comparisons. Negative=faster.',fontsize=10)
fig.savefig(R/'front-layout-cpu.png',dpi=160)
