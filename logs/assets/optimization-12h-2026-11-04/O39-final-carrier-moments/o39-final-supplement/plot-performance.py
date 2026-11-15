#!/usr/bin/env python3
import json,sys,os
from pathlib import Path
os.environ.setdefault('MPLCONFIGDIR',str(Path(__file__).resolve().parent/'matplotlib-cache'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=json.loads(Path(sys.argv[1]).read_text());out=Path(sys.argv[2]);out.mkdir(parents=True,exist_ok=True)
items=list(r['cases'].items());names=[n for n,v in items];y=list(range(len(items)))
ratios=[100*v['after']['mean']/v['before']['mean'] for n,v in items]
colors=['#ca4e45' if v['status']=='slower' else '#27866b' if v['status']=='faster' else '#6c7c8a' for n,v in items]
fig,axs=plt.subplots(1,2,figsize=(15,max(5,len(items)*.35)),sharey=True)
axs[0].barh(y,ratios,color=colors);axs[0].axvline(100,color='black',ls='--',lw=1,label='Baseline');axs[0].set_yticks(y,names);axs[0].set_xlabel('After CPU time / before (%)');axs[0].legend()
for i,(n,v) in enumerate(items):
 delta=v['difference']['mean'];ci=v['ci95'] or [delta,delta];axs[1].errorbar(delta,i,xerr=[[max(0,delta-ci[0])],[max(0,ci[1]-delta)]],fmt='o',color=colors[i],capsize=3)
axs[1].axvline(0,color='black',lw=1);axs[1].set_xlabel('After - before (ns/stereo frame), paired mean and 95% CI');axs[0].invert_yaxis()
for ax in axs:ax.grid(axis='x',alpha=.2)
fig.suptitle('Randomized paired blocks: green=faster, red=slower, gray=no detected change (Holm)');fig.tight_layout();fig.savefig(out/'performance.png',dpi=160);plt.close(fig)
lines=['| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Harness checksum equal |','| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |']
for n,v in items:
    ci=v['ci95']
    lines.append(f'| {n} | {v["blocks"]} | {v["before"]["mean"]:.3f} ± {v["before"]["sd"]:.3f} | {v["after"]["mean"]:.3f} ± {v["after"]["sd"]:.3f} | {v["difference"]["mean"]:.3f} ± {v["difference"]["sd"]:.3f} | {ci[0]:.3f} … {ci[1]:.3f} | {v["t"]:.4g} ({v["df"]}) | {v["p"]:.4g} | {v["p_holm"]:.4g} | {v["audio_same"]} |')
(out/'statistics.md').write_text('\n'.join(lines)+'\n')
