from pathlib import Path
import json,os
os.environ.setdefault('MPLCONFIGDIR', str(Path(__file__).resolve().parent/'matplotlib-cache'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import sys
out=Path(sys.argv[1])
reports=[json.loads((out/folder/'audio.json').read_text())for folder in ['audio','side-audio']]
assert all(r['complete']for r in reports)
rows=[x for r in reports for x in r['cases']];groups={k:v for r in reports for k,v in r['fixtures'].items()}
summary={'comparisons':len(rows),'max_f64':max(x['peak_error']for x in rows),'max_f32':max(x['peak_error_f32']for x in rows),'failed_cases_f64':sum(not x['pass_target']for x in rows),'failed_cases_f32':sum(not x['pass_target_f32']for x in rows),'exceeding_samples_f64':sum(x['exceeding_samples_f64']for x in rows),'exceeding_samples_f32':sum(x['exceeding_samples_f32']for x in rows),'channel_samples':sum(x['compared_channel_samples']for x in rows),'groups':groups,'worst_f64':max(rows,key=lambda x:x['peak_error']),'worst_f32':max(rows,key=lambda x:x['peak_error_f32'])}
(out/'accuracy-summary.json').write_text(json.dumps(summary,indent=2)+'\n')
labels={'standard':'Standard settings','stress':'Rapid changes / overload','coherent':'Coherent resonance','coincident-unison':'Coincident unison','sustain':'10-second sustain','low-coherent':'Low coherent resonance','steep':'Steep non-Sine carrier','filtered-steep':'Steep + resonant filter','unison-steep':'Steep + unison','side-pan':'Pan endpoints'}
fig,axs=plt.subplots(1,2,figsize=(14,7),sharey=True)
for ax,key,title in zip(axs,['peak_error','peak_error_f32'],['float64 samples','After float32 conversion']):
 for i,k in enumerate(groups):
  vals=[max(x[key],1e-15)for x in rows if x['fixture']==k]
  ax.scatter(vals,np.full(len(vals),i),s=16,alpha=.35,color='#398d78')
  peak=max(vals);ax.plot(peak,i,'o',color='#be463b'if peak>=.001 else '#135a48',ms=7)
 ax.axvline(.001,color='#bd3434',ls='--',label='Absolute error target: 0.001')
 ax.set_xscale('log');ax.set_xlim(4e-16,.03);ax.set_title(title);ax.set_xlabel('Maximum absolute sample error (exact at left edge)');ax.grid(axis='x',alpha=.3)
axs[0].set_yticks(range(len(groups)),[f'{labels[k]} (n={v["comparisons"]})'for k,v in groups.items()]);axs[0].invert_yaxis();axs[1].legend(loc='lower left');fig.suptitle('O39: Sine final-carrier moments vs final DSP');fig.tight_layout();fig.savefig(out/'accuracy-error-by-family.png',dpi=160);plt.close(fig)
windows=[json.loads((out/folder/'worst-windows.json').read_text())['f32']for folder in ['audio','side-audio']];w=max(windows,key=lambda x:x['peak']);x=np.array(w['before']);y=np.array(w['after']);ch=w['channel'];time=(np.arange(len(x))+w['start_frame'])/w['rate'];error=y[:,ch]-x[:,ch];error32=y[:,ch].astype(np.float32).astype(np.float64)-x[:,ch].astype(np.float32).astype(np.float64)
fig,axs=plt.subplots(3,1,figsize=(12,8),sharex=True)
axs[0].plot(time,x[:,ch],label='Before',color='#216850');axs[0].plot(time,y[:,ch],ls='--',label='Moments',color='#db8c47');axs[0].set_ylabel('Signal amplitude');axs[0].legend()
axs[1].plot(time,error,color='#216850');axs[1].set_ylabel('float64 difference');axs[1].ticklabel_format(axis='y',style='sci',scilimits=(0,0))
axs[2].step(time,error32,where='mid',color='#bd3434');axs[2].axhline(.001,color='#888',ls='--');axs[2].axhline(-.001,color='#888',ls='--');axs[2].set_ylabel('float32 difference');axs[2].set_xlabel('Time (seconds)')
for ax in axs:ax.grid(alpha=.2)
fig.suptitle(f"Largest float32 difference: {w['case']}, {w['rate']} Hz, channel {ch}");fig.tight_layout();fig.savefig(out/'accuracy-worst-f32.png',dpi=160);plt.close(fig)
print(json.dumps({k:v for k,v in summary.items()if k not in ['groups','worst_f64','worst_f32']},indent=2))
