from pathlib import Path
import json,statistics,sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=Path(sys.argv[1]);data=json.loads((r/'effects-e57-compressor-math.json').read_text())
fig,axes=plt.subplots(1,3,figsize=(11,3.7))
for ax,(title,names) in zip(axes,[('Level detector',['detect-log10','detect-log2','detect-ln']),('Compressor gain',['gain-exp2','gain-exp','gain-pow10']),('Distortion gain',['drive-pow10','drive-exp2','drive-exp'])]):
 for target,shift,color in [('linux',-.18,'#247ba0'),('windows',.18,'#d76b27')]:
  values=[[next(x['ns_per_operation'] for x in b['runs'] if x['target']==target and x['case']==case) for b in data['blocks']] for case in names]
  means=[statistics.mean(v) for v in values];sd=[statistics.stdev(v) for v in values]
  ax.bar([i+shift for i in range(3)],means,width=.34,yerr=sd,label=target,color=color,capsize=3)
  for i,value in enumerate(means):ax.annotate(f'{value:.2f}',(i+shift,value),xytext=(0,4),textcoords='offset points',ha='center',fontsize=8)
 ax.set_xticks(range(3),[n.split('-')[1] for n in names]);ax.set_title(title);ax.set_ylim(0,max(means)*1.22 if title!='Level detector' else 5.4);ax.grid(axis='y',alpha=.2);ax.set_axisbelow(True)
axes[0].set_ylabel('ns / operation (mean ± SD)');axes[-1].legend(loc='upper right')
fig.suptitle('Full-precision scalar math: Linux GNU and Windows MSVC / Wine 11')
fig.tight_layout();fig.savefig(r/'effects-e57-compressor-math.svg')
