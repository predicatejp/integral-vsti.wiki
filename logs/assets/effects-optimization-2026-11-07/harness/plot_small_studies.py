# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import json,math
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
R=Path(__file__).resolve().parent.parent
studies=[('experiments/shared/result-v3','FX-first return vs original draft'),('experiments/shared/result-v4','Shared comparisons vs original draft'),('experiments/inline-plain/result','Parameter inline vs original draft'),('experiments/core-inline/result','Core candidates and inline variants vs original draft'),('experiments/time-conversion/result','FX time conversion vs original draft'),('experiments/delay-stage3/result','Delay helpers vs first candidate')]
for folder,title in studies:
 p=R/folder;assert (p/'complete.json').exists();a=json.loads((p/'comparisons.json').read_text());plan=json.loads((p/'plan.json').read_text())
 cols=2 if len(a)>20 else 1;n=math.ceil(len(a)/cols)
 fig,axes=plt.subplots(1,cols,figsize=(8*cols,max(4,.31*n+1.5)),layout='constrained',squeeze=False)
 for j,ax in enumerate(axes[0]):
  part=a[j*n:(j+1)*n]
  for i,row in enumerate(part):
   mean=row['change_percent'];lo=row['ci95_low']/row['before_mean']*100;hi=row['ci95_high']/row['before_mean']*100
   color={'faster':'#168466','slower':'#c95c18','not_detected':'#79838d'}[row['classification']]
   ax.errorbar(mean,i,xerr=[[max(0,mean-lo)],[max(0,hi-mean)]],fmt='o',markersize=4,color=color,markerfacecolor='white' if row['classification']=='not_detected' else color,capsize=2)
  ax.set_yticks(range(len(part)),[x['name'] for x in part],fontsize=9);ax.invert_yaxis();ax.axvline(0,color='#222',lw=.7);ax.grid(axis='x',alpha=.2);ax.set_xlabel('Time change (%)');ax.spines[['top','right']].set_visible(False)
 fig.suptitle(title);fig.supxlabel(f"N={plan['blocks']} paired blocks; negative=faster. Pointwise 95% CI; filled markers: Holm p < 0.05 across {len(a)} comparisons.",fontsize=10)
 fig.savefig(p.parent/(p.name+'-cpu.png'),dpi=160);plt.close(fig)
 print(folder)
