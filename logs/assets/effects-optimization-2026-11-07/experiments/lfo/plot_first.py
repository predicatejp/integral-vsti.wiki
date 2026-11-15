from pathlib import Path
import json, os, tempfile
_cache = tempfile.TemporaryDirectory(prefix="lfo-plot-")
os.environ.setdefault("MPLCONFIGDIR", _cache.name)
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from scipy import stats
p=Path(__file__).resolve().parent
panels=[('Chorus','scaled-bench.json','chorus','scaled',[0,1,2],['Fixed','Depth','Rate']),('Flanger','scaled-bench.json','flanger','scaled',[0,1,2],['Fixed','Feedback','Rate']),('Phaser','phaser-final-bench.json','phaser','final_compact',[0,12,2,13],['Fixed','Center','Rate','Mix'])]
fig,axes=plt.subplots(1,3,figsize=(12,4.1),layout='constrained')
for ax,(title,file,fx,v,cases,labels) in zip(axes,panels):
 d=json.loads((p/file).read_text());before=[];after=[];ci=[];before_ci=[]
 for c in cases:
  a=sorted((r for r in d['runs'] if r['effect']==fx and r['variant']=='base' and r['case']==c),key=lambda r:r['block'])
  b=sorted((r for r in d['runs'] if r['effect']==fx and r['variant']==v and r['case']==c),key=lambda r:r['block'])
  x=np.array([r['ns_per_frame'] for r in a]);y=np.array([r['ns_per_frame'] for r in b]);before.append(x.mean());before_ci.append(stats.sem(x)*stats.t.ppf(.975,9));after.append(y.mean());ci.append(stats.sem(y)*stats.t.ppf(.975,9))
 x=np.arange(len(cases));ax.bar(x-.18,before,.36,color='#9ba5aa',yerr=before_ci,capsize=3,label='Draft baseline');ax.bar(x+.18,after,.36,color='#16856b',yerr=ci,capsize=3,label='First candidate')
 for i,(a,b) in enumerate(zip(before,after)):ax.text(i,before[i]+.5,f'{100*(b/a-1):+.1f}%',ha='center',fontsize=10)
 ax.set_xticks(x,labels);ax.set_title(title);ax.set_ylim(0,max(before)*1.18);ax.set_ylabel('ns / stereo frame');ax.grid(axis='y',alpha=.2);ax.set_axisbelow(True)
axes[0].legend(loc='upper left',fontsize=8)
fig.suptitle('Component screening: 48 kHz, 10 shuffled paired blocks',fontsize=13)
fig.savefig(p/'first-component-cpu.png',dpi=170);plt.close(fig)
# Long-term drift is measured once per second for one generated hour.
d=json.loads((p/'long-first-results.json').read_text())
fig,axes=plt.subplots(1,3,figsize=(12,3.6),layout='constrained')
for ax,metric,title in zip(axes,['max_state_difference','candidate_max_radius_error','candidate_max_phase_error_radians'],['Difference from baseline','Radius error','Phase error (radians)']):
 for fx,color in [('chorus','#16856b'),('flanger','#cb7b19'),('phaser','#5e6ab5')]:
  xs=[44100,48000,96000,192000];ys=[max(r[metric] for r in d['runs'] if r['effect']==fx and r['sample_rate']==fs) for fs in xs]
  ax.plot(np.arange(4),ys,'o-',label=fx.title(),color=color, markersize=8 if fx=='flanger' else 5, markerfacecolor='none' if fx=='flanger' else color)
 ax.set_xticks(np.arange(4),['44.1','48','96','192']);ax.set_xlabel('Sample rate (kHz)');ax.set_yscale('log');ax.set_title(title);ax.grid(alpha=.2)
axes[0].legend(fontsize=8)
fig.suptitle('One-hour f64 LFO verification: worst of fixed and moving Rate',fontsize=13)
fig.savefig(p/'first-lfo-precision.png',dpi=170);plt.close(fig)
