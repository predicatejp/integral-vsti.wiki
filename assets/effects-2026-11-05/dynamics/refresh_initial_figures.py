#!/usr/bin/env python3
from pathlib import Path
import json,os
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results'/'initial-audio';os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
j=json.load(open(OUT/'metrics.json'));m=j['cases'];FLOOR=-130.
def db(x):return 20*np.log10(np.maximum(x,1e-30))
methods={'compressor':[(k,k)for k in ['peaklog','peaklinear','rmsiir','rmswindow','gainlinear']],'limiter':[(f'{k}-{d}ms',f'{k}-{d}ms')for k,d in [('instant',0),('box',1),('triangle',1),('compensated',1),('box',5),('triangle',5),('compensated',5)]]}
for group,names in methods.items():
 fig,axs=plt.subplots(1,2,figsize=(12,4))
 for key,label in names:
  rows=[m[f'{"limiter-"if group=="limiter"else""}tone-{freq}-{key}']for freq in [40,80,1000]];values=db(np.array([v['thd_ratio']for v in rows]));line=axs[0].semilogx([40,80,1000],np.maximum(values,FLOOR),'o-',label=label)[0];below=values<FLOOR
  if below.any():axs[0].scatter(np.array([40,80,1000])[below],np.full(below.sum(),FLOOR),marker='v',s=70,color=line.get_color(),zorder=4)
  if group=='compressor':axs[1].semilogx([40,80,1000],[v['steady_gain_ripple_db']for v in rows],'o-',label=label)
  else:
   peaks=[m[f'limiter-tone-{freq}-{key}']['steady_true_peak_16x']for freq in [40,80,1000,19000]];axs[1].semilogx([40,80,1000,19000],db(np.array(peaks))+1,'o-',label=label)
 axs[0].set(xlabel='Sine frequency (Hz)',ylabel='THD (dB relative to fundamental)',title='Harmonic distortion; downward marker = <= -130 dB',ylim=(-135,-30));axs[0].legend(fontsize=7)
 if group=='compressor':axs[1].set(xlabel='Sine frequency (Hz)',ylabel='Gain ripple (dB peak-to-peak)',title='Control-signal ripple')
 else:axs[1].axhline(0,color='k',ls=':');axs[1].set(xlabel='Sine frequency (Hz)',ylabel='Estimated peak above ceiling (dB)',title='Sample ceiling differs from true-peak ceiling')
 for ax in axs:ax.grid(alpha=.2)
 fig.tight_layout();fig.savefig(OUT/f'{group}-tone-distortion.png',dpi=160);plt.close(fig)
# 19 kHz has no 2f harmonic below Nyquist. Report full-band non-carrier residual separately.
rows=[];fig,axs=plt.subplots(1,2,figsize=(12,4),sharey=True)
for ax,(group,names)in zip(axs,methods.items()):
 data=np.load(OUT/f'{group}-tone-19000.npz');labels=[];values=[]
 for key,label in names:
  x=data[key][:,0];s=np.fft.rfft(x);fund=19000;power=2*abs(s)**2;power[[0,-1]]*=.5;carrier=power[fund];power[fund]=0;ratio=float(np.sqrt(power.sum()/carrier));spur=s.copy();spur[fund]=0;spur_db=float(db(abs(spur).max()/abs(s[fund])));v=float(db(ratio));rows.append({'group':group,'method':key,'rate':48000,'frequency':19000,'frames':len(x),'residual_ratio':ratio,'residual_db':v,'largest_noncarrier_bin_db':spur_db,'metric':'all FFT bins except the carrier, including DC; not a harmonic-only THD measure'});labels.append(label);values.append(v)
 ax.bar(np.arange(len(values)),np.maximum(values,FLOOR));below=np.array(values)<FLOOR
 if below.any():ax.scatter(np.flatnonzero(below),np.full(below.sum(),FLOOR),marker='v',c='black')
 ax.set_xticks(np.arange(len(labels)),labels,rotation=30,ha='right');ax.set(title=group.capitalize(),ylim=(-135,-40));ax.grid(axis='y',alpha=.2)
axs[0].set_ylabel('19 kHz non-carrier RMS / carrier RMS (dB)');fig.suptitle('All-band residual after 2 s settling; values <= -130 dB shown at floor');fig.tight_layout();fig.savefig(OUT/'high-tone-residual.png',dpi=160);plt.close(fig)
(OUT/'high-tone-residual.json').write_text(json.dumps({'rows':rows,'interpretation':'Contains folded nonlinear components and finite-precision/settling residue; without a higher-rate processing reference it is not identified solely as alias energy.'},indent=2)+'\n')
for group in methods:
 p=ROOT/'manuscripts'/group/'Experiments.md';text=p.read_text().split('\n## 高音の非基本波残差')[0];text+='''\n## 高音の非基本波残差\n\n19 kHzの2倍以上の高調波は48 kHzのNyquistより上なので、Nyquist未満の倍音だけを足すTHDでは評価できない。別指標として、基本波bin以外の全FFT成分のRMSを基本波RMSで割った値を示す。折り返された非線形成分に加え、過渡の残りと数値誤差も含むため、純粋なエイリアス量とは呼び分ける。\n\n![19kHzの全帯域残差](../../results/initial-audio/high-tone-residual.png)\n\n[全数値](../../results/initial-audio/high-tone-residual.json)、[図の再生成](../../refresh_initial_figures.py)。THD図・残差図は−130dB以下を下向きマーカーで示し、下限より小さい数値もJSONへ保持した。\n''';p.write_text(text)
print(json.dumps(rows))
