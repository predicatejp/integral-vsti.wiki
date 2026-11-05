#!/usr/bin/env python3
from pathlib import Path
import os,json
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results/precision-buffer';os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results/mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
j=json.load(open(ROOT/'results/precision-buffer-long-check-mixed.json'))
fig,axs=plt.subplots(2,2,figsize=(12,7),sharex=True)
for col,m in enumerate(['box','invbox']):
 for r in [v for v in j['cases']if v['method']==m]:
  w=r['one_second_windows'];t=np.array([v['second']for v in w])/60;err=[v['maximum_absolute_error']for v in w];over=[max(0,v['peak_f32']/r['sample_ceiling']-1)*100 for v in w];axs[0,col].semilogy(t,err,label=r['policy']);axs[1,col].plot(t,over,label=r['policy'])
 axs[0,col].set_title(m);axs[0,col].set_ylabel('Maximum absolute difference / 1 s');axs[1,col].set(xlabel='Elapsed minutes',ylabel='Sample ceiling excess (%)')
for ax in axs.flat:ax.legend();ax.grid(alpha=.2)
fig.suptitle('10-minute continuous input: f32 moving sum drifts; f64 sum stays bounded in this test');fig.tight_layout();fig.savefig(OUT/'long-drift.png',dpi=160);plt.close(fig)
fig,axs=plt.subplots(2,2,figsize=(12,7))
for ax,r in zip(axs.flat,j['cases']):
 w=np.array(r['worst_window']);t=(np.arange(len(w))+r['worst_window_start_frame']-r['worst_frame'])/r['rate']*1000;ax.plot(t,w[:,2],label='f64 L');ax.plot(t,w[:,4],ls='--',label=r['policy']+' L');ax.plot(t,w[:,3],alpha=.5,label='f64 R');ax.plot(t,w[:,5],ls='--',alpha=.5,label=r['policy']+' R');ax.set(xlabel='Time from maximum error (ms)',ylabel='Output amplitude',title=f"{r['method']} / {r['policy']} / t={r['worst_frame']/r['rate']:.3f}s");ax.legend(fontsize=8);ax.grid(alpha=.2)
fig.tight_layout();fig.savefig(OUT/'long-worst-waveforms.png',dpi=160);plt.close(fig)
# Equality of source-preserving output-buffer variants is independent of speed.
checks=json.load(open(ROOT/'results/precision-buffer-state-check-mixed.json'));assert len(checks['cases'])==90 and all(r['audio_bits_equal']and r['final_state_equal']for r in checks['cases'])
