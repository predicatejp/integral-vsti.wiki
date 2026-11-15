from pathlib import Path
import json
import numpy as np
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
a=Path(__file__).resolve().parent
d=json.load(open(a/'performance.json'))
plt.rcParams.update({'font.size':9,'axes.spines.top':False,'axes.spines.right':False})
ks=list(d['cases']);xs=[d['cases'][k]['difference']['mean']/d['cases'][k]['before']['mean']*100 for k in ks];err=[[((d['cases'][k]['difference']['mean']-d['cases'][k]['ci95'][0]) if row==0 else (d['cases'][k]['ci95'][1]-d['cases'][k]['difference']['mean']))/d['cases'][k]['before']['mean']*100 for k in ks] for row in range(2)]
fig,ax=plt.subplots(figsize=(9,7),layout='constrained');ax.barh(range(len(ks)),xs,color=['#34795e' if k in ['soft-bass','auto-drive','auto-mix'] else '#9aafb9' for k in ks]);ax.errorbar(xs,range(len(ks)),xerr=err,fmt='none',color='black',capsize=2,linewidth=.7);ax.set_yticks(range(len(ks)),[k+(' *' if d['cases'][k]['p_holm']<.05 else '') for k in ks]);ax.invert_yaxis();ax.axvline(0,color='black',linewidth=.6);ax.set_xlabel('Elapsed-time change (%); individual paired 95% CI');ax.set_title('Fine linear + one division vs 861639c\n20 paired blocks; * Holm p < 0.05');fig.savefig(a/'performance.png',dpi=150);plt.close(fig)
fig,ax=plt.subplots(figsize=(7,4),layout='constrained');kinds=['standard','stress','coherent'];x=np.arange(3)
for j,key in enumerate(['peak_error','peak_error_f32']):
 values=[max(c[key] for c in json.load(open(a/f'{k}-audio.json'))['cases']) for k in kinds];ax.bar(x+(j-.5)*.3,values,.29,label=['f64','f32'][j],color=['#34795e','#7ca9c4'][j])
ax.set_yscale('log');ax.axhline(.001,color='#b73535',linestyle='--',label='0.001 target');ax.set_xticks(x,['Standard\n57 conditions','Stress\n12 conditions','32 coherent voices\n18 conditions']);ax.set_ylabel('Maximum absolute sample difference');ax.legend();ax.set_title('Accuracy at 44.1 / 48 / 96 kHz');fig.savefig(a/'accuracy.png',dpi=150);plt.close(fig)
