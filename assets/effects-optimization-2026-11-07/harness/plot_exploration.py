from pathlib import Path
import json
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
R=Path(__file__).resolve().parent.parent
p=R/'experiments/layout';rows=json.loads((p/'result/comparisons.json').read_text())
assert (p/'result/complete.json').exists() and all(r['difference_n']==10 for r in rows)
effects=['delay','reverb','chorus','flanger','phaser','eq','compressor','limiter']
variants=['hot-order','hot-order-align64','align64']
fig,axes=plt.subplots(3,1,figsize=(12,10),layout='constrained')
colors=['#00695c','#f6ad41','#7553a3']
for ax,case in zip(axes,['off/sine-mono','on/sine-mono','off/idle-pad']):
 for j,variant in enumerate(variants):
  sub=[next(x for x in rows if x['name']==f'{fx}/{variant}/{case}') for fx in effects]
  means=np.array([x['change_percent'] for x in sub]);lo=np.array([x['ci95_low']/x['before_mean']*100 for x in sub]);hi=np.array([x['ci95_high']/x['before_mean']*100 for x in sub])
  pos=np.arange(8)+(j-1)*.25
  ax.bar(pos,means,.23,color=colors[j],label=variant)
  ax.errorbar(pos,means,yerr=np.stack([means-lo,hi-means]),fmt='none',ecolor='#333333',capsize=2,elinewidth=.8)
  for x,y,row in zip(pos,means,sub):
   if row['classification']!='not_detected':ax.text(x,y+(.6 if y>=0 else -.6),'*',ha='center',va='bottom' if y>=0 else 'top',fontsize=10)
 ax.axhline(0,color='#333333',lw=.8);ax.set_xticks(range(8),[x.title() if x!='eq' else 'EQ' for x in effects]);ax.set_title(case);ax.set_ylabel('Change (%)')
axes[0].legend(ncol=3,fontsize=9)
fig.suptitle('State layout exploration vs first candidate; N = 10 paired blocks',fontsize=15)
fig.supxlabel('Negative = faster. Error bars = pointwise 95% CI for paired difference / baseline mean.\n* Holm p < 0.05 across all 222 comparisons. None of these rates are the final comparison.',fontsize=10)
fig.savefig(p/'layout-cpu.png',dpi=160);plt.close(fig)
p=R/'experiments/delay-stage2';rows=json.loads((p/'result/comparisons.json').read_text());assert (p/'result/complete.json').exists()
variants=list(dict.fromkeys(x['name'].split('/')[0] for x in rows));cases=list(dict.fromkeys(x['name'].split('/')[1] for x in rows))
a=np.array([[next(x['change_percent'] for x in rows if x['name']==f'{v}/{c}') for c in cases] for v in variants])
fig,ax=plt.subplots(figsize=(11,5.2),layout='constrained');im=ax.imshow(a,cmap='BrBG_r',vmin=-15,vmax=15,aspect='auto')
ax.set_xticks(range(len(cases)),cases);ax.set_yticks(range(len(variants)),variants)
for i,v in enumerate(variants):
 for j,c in enumerate(cases):
  row=next(x for x in rows if x['name']==f'{v}/{c}');suffix='*' if row['classification']!='not_detected' else ''
  ax.text(j,i,f'{a[i,j]:+.1f}{suffix}',ha='center',va='center',color='white' if abs(a[i,j])>10 else '#222222',fontsize=10)
fig.colorbar(im,ax=ax,label='Change (%)',extend='both')
ax.set_title('Delay second-stage exploration vs first candidate; N = 10 paired blocks')
fig.supxlabel('Negative = faster. Values beyond the color scale retain their numerical labels.\n* Holm p < 0.05 across all 40 comparisons.',fontsize=10)
fig.savefig(p/'delay-stage2-cpu.png',dpi=160);plt.close(fig)
print('saved layout and Delay stage2 figures')
