import argparse,json,os
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--input',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args();os.environ.setdefault('MPLCONFIGDIR',str(a.output.parent/'.mplconfig'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
j=json.loads(a.input.read_text());names=list(j['cases']);rows=[j['cases'][n]for n in names]
values=[100*c['difference']['mean']/c['before']['mean']for c in rows];errors=[[100*(c['difference']['mean']-c['ci95'][0])/c['before']['mean']for c in rows],[100*(c['ci95'][1]-c['difference']['mean'])/c['before']['mean']for c in rows]]
fig,ax=plt.subplots(figsize=(11,9));ax.errorbar(values,range(len(names)),xerr=errors,fmt='o',color='#48636d',ecolor='#95a9ae',capsize=3);ax.axvline(0,color='#444',lw=1);ax.set_yticks(range(len(names)),names);ax.invert_yaxis();ax.set_xlabel('Execution time change (%) — negative is faster');ax.set_title('Remove redundant requested Clipper state\n23 cases × 10 randomized paired blocks; no Holm-significant difference');ax.grid(axis='x',alpha=.2);fig.text(.02,.01,'Bars: unadjusted paired 95% CI normalized by the baseline mean. Holm adjustment is used for significance.',fontsize=9);fig.tight_layout(rect=(0,.03,1,1));fig.savefig(a.output,dpi=160);plt.close(fig)
