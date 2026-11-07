from pathlib import Path
import json
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
HERE=Path(__file__).resolve().parent
assert (HERE/'results/complete.json').exists()
rows=json.loads((HERE/'results/comparisons.json').read_text())
assert len(rows)==34 and all(x['difference_n']==10 for x in rows)
colors={'faster':'#167c55','slower':'#b63b32','not_detected':'#62767b'}
for effect in ['compressor','limiter']:
 data=[x for x in rows if x['name'].startswith(effect+'/')]
 fig,ax=plt.subplots(figsize=(11,8),layout='constrained')
 for i,x in enumerate(data):
  p=x['change_percent'];low=x['ci95_low']/x['before_mean']*100;high=x['ci95_high']/x['before_mean']*100
  ax.errorbar(p,i,xerr=[[max(0,p-low)],[max(0,high-p)]],fmt='o',color=colors[x['classification']],capsize=3,markersize=5)
 ax.set_yticks(range(len(data)),[x['name'].split('/',1)[1] for x in data]);ax.invert_yaxis()
 ax.axvline(0,color='#5a6369',lw=1);ax.grid(axis='x',alpha=.2)
 ax.set_xlabel('Paired mean elapsed-time change (%) — negative is faster')
 ax.set_title(effect.title()+': focused full-synth comparison\n48 kHz / 256 frames / 4 seconds of generated audio')
 handles=[Line2D([0],[0],color=colors[x],marker='o',linestyle='',label={'faster':'Faster (Holm < .05)','slower':'Slower (Holm < .05)','not_detected':'No detected difference'}[x])for x in colors]
 ax.legend(handles=handles,loc='best',fontsize=9)
 fig.supxlabel('N = 10 paired blocks. Bars: pointwise 95% CI for the paired difference / observed baseline mean.\nHolm correction uses all 34 registered comparisons. first = first candidate; draft = original PR.',fontsize=9)
 fig.savefig(HERE/f'{effect}-focused.png',dpi=160);plt.close(fig)
print('focused plots saved')
