import argparse,json,os
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--runtime',type=Path,required=True);p.add_argument('--specialized',type=Path,required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--title',required=True);a=p.parse_args();os.environ.setdefault('MPLCONFIGDIR',str(a.output.parent/'.mplconfig'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
js=[json.loads(x.read_text())for x in [a.runtime,a.specialized]];names=list(js[0]['cases']);fig,axes=plt.subplots(1,2,figsize=(16,10 if len(names)>20 else 8),sharey=True,gridspec_kw={'width_ratios':[3,1]})
for k,j in enumerate(js):
 for i,name in enumerate(names):
  c=j['cases'][name];value=100*c['difference']['mean']/c['before']['mean'];lo,hi=[100*x/c['before']['mean']for x in c['ci95']];color={'faster':'#26887e','slower':'#b73535','not_detected':'#a0a6a8'}[c['status']]
  for ax in axes:ax.errorbar(value,i+(k-.5)*.25,xerr=[[value-lo],[hi-value]],fmt=['o','s'][k],color=color,capsize=3,markersize=5)
axes[0].set_yticks(range(len(names)),names);axes[0].invert_yaxis();axes[0].set_xlim((-2,8)if len(names)>20 else(-12,24));axes[0].set_title('Central range');axes[1].set_title('Full confidence intervals');
for ax in axes:ax.axvline(0,color='#444',lw=1);ax.set_xlabel('Time change (%)');ax.grid(axis='x',alpha=.2)
fig.suptitle(a.title,fontsize=15);ax=axes[0]
ax.legend(handles=[Line2D([],[],marker='o',color='#444',linestyle='',label='Runtime gate'),Line2D([],[],marker='s',color='#444',linestyle='',label='Entry specialization'),Line2D([],[],marker='o',color='#26887e',linestyle='',label='Holm-significant faster'),Line2D([],[],marker='o',color='#b73535',linestyle='',label='Holm-significant slower')],loc='lower right')
fig.text(.02,.012,'Each candidate vs the same baseline, 10 randomized paired blocks. Left: fixed zoom; right: full paired 95% CI.',fontsize=9);fig.tight_layout(rect=(0,.035,1,.95));fig.savefig(a.output,dpi=160);plt.close(fig)
