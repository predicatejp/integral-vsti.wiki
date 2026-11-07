from pathlib import Path
import json
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
R=Path(__file__).resolve().parent
rows=json.loads((R/'comparison-summary.json').read_text())['performance']
for effect,name,modes in [('reverb','reverb-ring-f64',['fixed','decay','damping']),('eq','eq-gain-exp2',['fixed','frequency','gain','q'])]:
    selected=[next(x for x in rows if x['variant']==name and x['mode']==mode) for mode in modes]
    figure,axes=plt.subplots(1,2,figsize=(9,3.7),gridspec_kw={'width_ratios':[1.3,1]})
    y=np.arange(len(modes));a=np.array([x['before_mean_ns'] for x in selected]);b=np.array([x['after_mean_ns'] for x in selected])
    axes[0].barh(y-.17,a,.32,label='Baseline',color='#708caa');axes[0].barh(y+.17,b,.32,label='Candidate',color='#299275')
    for i,x in enumerate(selected):axes[0].text(max(a[i],b[i])+.8,i,f"{x['percent']:+.1f}%",va='center',fontsize=9)
    axes[0].set_xlim(0,max(a.max(),b.max())*1.24);axes[0].set_yticks(y,modes);axes[0].invert_yaxis();axes[0].set_xlabel('Mean ns / stereo frame');axes[0].legend(loc='lower right',fontsize=9);axes[0].grid(axis='x',alpha=.2)
    d=np.array([x['delta_ns'] for x in selected]);ci=np.array([x['delta_ci95'] for x in selected])
    axes[1].errorbar(d,y,xerr=np.vstack([d-ci[:,0],ci[:,1]-d]),fmt='o',color='#235f50',capsize=4);axes[1].axvline(0,color='gray',lw=1);axes[1].set_yticks(y,modes);axes[1].invert_yaxis();axes[1].set_xlabel('Paired difference, ns / stereo frame\n(pointwise 95% CI; lower is faster)');axes[1].grid(axis='x',alpha=.2)
    figure.suptitle(f'{effect.title()} component: exploratory 10-block comparison',fontsize=12)
    figure.tight_layout();figure.savefig(R/(effect+'-screen.png'),dpi=160);figure.savefig(R/(effect+'-screen.svg'));plt.close(figure)
