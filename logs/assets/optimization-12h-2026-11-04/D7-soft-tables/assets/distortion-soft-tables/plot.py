from pathlib import Path
import json, math
import numpy as np
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
a = Path(__file__).resolve().parent
variants=[('linear','Linear 1/128',32),('linear-fine','Linear 1/256',64),('hermite-coarse','Hermite 1/32',10)]
plt.rcParams.update({'font.size':10,'axes.spines.top':False,'axes.spines.right':False})
cases=['soft-bass','auto-drive','auto-mix','hard-lead'];cols=['#34795e','#ab6a2f','#5275aa']
fig,ax=plt.subplots(figsize=(9,4),layout='constrained')
for j,(p,l,_) in enumerate(variants):
 d=json.load(open(a/f'{p}-paired.json'))['cases'];y=np.array([d[k]['difference']['mean']/d[k]['before']['mean']*100 for k in cases]);e=np.array([[(d[k]['difference']['mean']-d[k]['ci95'][0])/d[k]['before']['mean']*100 for k in cases],[(d[k]['ci95'][1]-d[k]['difference']['mean'])/d[k]['before']['mean']*100 for k in cases]])
 ax.bar(np.arange(4)+(j-1)*.24,y,.23,label=l,color=cols[j]);ax.errorbar(np.arange(4)+(j-1)*.24,y,yerr=e,fmt='none',color='black',capsize=2,linewidth=.7)
ax.axhline(0,color='black',linewidth=.7);ax.set_xticks(range(4),cases);ax.set_ylabel('Change in elapsed time (%)');ax.legend();ax.set_title('Soft table variants vs baseline (10 paired blocks; individual 95% CI)');fig.savefig(a/'timing.png',dpi=150);plt.close(fig)
fig,ax=plt.subplots(figsize=(8,4),layout='constrained')
y=[]
for p,l,kib in variants:
 d=json.load(open(a/f'{p}-coherent-audio.json'));y.append(max(x['peak_error'] for x in d['cases']))
ax.bar([l+'\n'+str(k)+' KiB' for _,l,k in variants],y,color=cols);ax.set_yscale('log');ax.axhline(.001,color='#b73535',linestyle='--',label='0.001 target');ax.set_ylabel('Maximum absolute output error');ax.set_title('32 coherent voices, Master +12 dB; 18 comparisons');ax.legend()
for i,v in enumerate(y):ax.annotate(f'{v:.3g}\n{20*math.log10(v):.2f} dBFS',(i,v),ha='center',va='bottom')
ax.set_ylim(1e-5,.002);fig.savefig(a/'accuracy.png',dpi=150);plt.close(fig)
fig,axs=plt.subplots(1,2,figsize=(11,4),layout='constrained');labels=['Baseline','Hermite 1/32','Linear 1/256'];prefixes=['baseline','hermite-coarse','linear-fine'];keys=['second_tail','same_cell','small_quadrature','wide'];colors=['#b8cbd5','#82b095','#debd80','#355f79']
for ax,case in zip(axs,['soft-bass','soft-stereo-high-gain']):
 if case=='soft-stereo-high-gain':
  dd=json.load(open(a/'profile-stereo-baseline.json'))['cases'];case='soft-stereo-drive'
 for j,p in enumerate(prefixes):
  f=f'profile-{p}.json' if case=='soft-bass' else f'profile-stereo-{p}.json';d=json.load(open(a/f))['cases'][case];bottom=0
  for key,color in zip(keys,colors):
   v=d[key]/d['second']*100;ax.bar(j,v,bottom=bottom,color=color,label=key if j==0 else None);bottom+=v
 ax.set_xticks(range(3),labels,rotation=12);ax.set_ylim(0,100);ax.set_title(case);ax.set_ylabel('Share of ADAA2 calls (%)')
axs[1].legend(loc='lower right');fig.savefig(a/'paths.png',dpi=150);plt.close(fig)
d=json.load(open(a/'range8-drive-paired.json'))['cases'];fig,ax=plt.subplots(figsize=(9,4),layout='constrained')
ks=list(d);ys=[d[k]['difference']['mean']/d[k]['before']['mean']*100 for k in ks];err=[[((d[k]['difference']['mean']-d[k]['ci95'][0]) if row==0 else (d[k]['ci95'][1]-d[k]['difference']['mean']))/d[k]['before']['mean']*100 for k in ks] for row in range(2)]
ax.bar(range(8),ys,color='#34795e');ax.errorbar(range(8),ys,yerr=err,fmt='none',color='black',capsize=3);ax.axhline(0,color='black',linewidth=.7);ax.set_xticks(range(8),[k.replace('-','\n') for k in ks]);ax.set_ylabel('Change in elapsed time (%)');ax.set_title('Saturation threshold 16 → 8; original Hermite table');fig.savefig(a/'range8-drive.png',dpi=150);plt.close(fig)
