#!/usr/bin/env python3
"""Regenerate the two D19/D20 performance figures from saved paired results."""
import argparse, json, os
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--data',type=Path,default=Path(__file__).resolve().parent);p.add_argument('--study',required=True,choices=['D19','D20']);a=p.parse_args()
os.environ.setdefault('MPLCONFIGDIR',str(a.data/'mplconfig'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
for family in ['standard','holdout']:
 j=json.loads((a.data/(family+'-paired.json')).read_text());names=list(j['cases']);values=j['cases'];changes=np.array([(values[n]['after']['mean']/values[n]['before']['mean']-1)*100 for n in names]);ci=np.array([np.array(values[n]['ci95'])/values[n]['before']['mean']*100 for n in names])
 fig,ax=plt.subplots(figsize=(11,max(4.5,len(names)*.31+1.6)))
 colors=[{'faster':'#25856d','slower':'#bc524d','not_detected':'#929b9f'}[values[n]['status']]for n in names]
 y=np.arange(len(names));ax.barh(y,changes,color=colors,height=.65);ax.errorbar(changes,y,xerr=np.array([changes-ci[:,0],ci[:,1]-changes]),fmt='none',ecolor='#334444',capsize=2)
 ax.axvline(0,color='#384743',linewidth=1);ax.set_yticks(y,names);ax.invert_yaxis();ax.set_xlabel('Change in mean runtime (%) — negative is faster');ax.set_title(f'{a.study}: {family}, {j["conditions"]["blocks"]} paired blocks\nColors: Holm-adjusted decision; error bars: individual 95% CI');ax.grid(axis='x',alpha=.2);fig.tight_layout();fig.savefig(a.data/(family+'-performance.png'),dpi=170);plt.close(fig)
