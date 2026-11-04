from pathlib import Path
import os,json,argparse
p=argparse.ArgumentParser();p.add_argument('--directory',type=Path,default=Path(__file__).parent);a=p.parse_args();os.environ.setdefault('MPLCONFIGDIR',str(a.directory/'.mplconfig'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
names=['hard-rational-stress','hard-rational-component','mono-full','hard-final-component','soft-recurrence-wide-component','mono']
titles=['Early Hard formula: high-input synth','Early Hard formula: component','Early channel helper: standard synth','Hard max/min midpoint: component','Soft secant reuse: component','Early channel helper: 4 synth cases']
fig,axes=plt.subplots(3,2,figsize=(17,15))
for ax,name,title in zip(axes.flat,names,titles):
 j=json.loads((a.directory/(name+'-paired.json')).read_text());cases=list(j['cases'])
 for i,c in enumerate(cases):
  r=j['cases'][c];v=r['difference']['mean']/r['before']['mean']*100;lo,hi=[x/r['before']['mean']*100 for x in r['ci95']];color={'faster':'#278276','slower':'#b83434','not_detected':'#8d969b'}[r['status']];ax.errorbar(v,i,xerr=[[v-lo],[hi-v]],fmt='o',color=color,capsize=3,markersize=4)
 ax.axvline(0,color='#555',lw=.8);ax.set_yticks(range(len(cases)),cases,fontsize=8);ax.invert_yaxis();ax.set_title(title,fontsize=11);ax.set_xlabel('Time change (%)');ax.grid(axis='x',alpha=.2)
fig.suptitle('Early Distortion experiments: archived exploratory comparisons',fontsize=17);fig.text(.025,.012,'10 randomized paired blocks per comparison. Bars: paired 95% CI. Green: Holm-significant faster; gray: not detected.',fontsize=10);fig.tight_layout(rect=(0,.025,1,.97));fig.savefig(a.directory/'performance.png',dpi=160);plt.close(fig)
