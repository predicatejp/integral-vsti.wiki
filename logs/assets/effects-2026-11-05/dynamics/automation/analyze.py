#!/usr/bin/env python3
from pathlib import Path
import hashlib,json,os,subprocess,tempfile
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'results'/'automation';OUT.mkdir(exist_ok=True);os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
FS=48000;START=FS*3//4;FRAMES=FS*3//2;METHODS=['peaklog','peaklinear','rmsiir','rmswindow','gainlinear','decoupled'];BASE=np.array([-18.,4.,6.,10.,100.,-1.,0.,0.]);CHANGES=[('threshold',0,-30.),('ratio',1,1.),('makeup',7,6.)];BIN=ROOT/'stereo-link'/'dynamics-bench';rows=[]
with tempfile.TemporaryDirectory(dir=OUT)as temporary:
 d=Path(temporary);x=np.ones((FRAMES,2));x.astype('<f8').tofile(d/'input')
 for control,index,target in CHANGES:
  stored={'time_seconds':np.arange(FRAMES)/FS}
  fig,axs=plt.subplots(1,3,figsize=(14,4),sharey=True)
  for duration,ax in zip([0,5,50],axs):
   length=round(FS*duration/1000);events=[]
   for n in range(length+1):
    values=BASE.copy();values[index]=target if length==0 else BASE[index]+(target-BASE[index])*n/length
    events.append(','.join(map(str,[START+n,*values])))
   (d/'events.csv').write_text('\n'.join(events)+'\n')
   for method in METHODS:
    link='after'if method.startswith('rms')else'max';case=f'comp.{method}.{link}.automation';cmd=[str(BIN),'render',case,str(FS),str(d/'input'),str(d/'output'),str(d/'gain'),*map(str,BASE),str(d/'events.csv')];meta=json.loads(subprocess.check_output(cmd,text=True));y=np.fromfile(d/'output',dtype='<f8').reshape(-1,2);g=np.fromfile(d/'gain',dtype='<f8').reshape(-1,2);assert np.isfinite(y).all()and np.array_equal(y[:,0],y[:,1]);value=y[:,0].copy();delta=np.diff(value);window=delta[START-1:START+FS//2];stored[f'{method}_{duration}ms']=value
    row={'control':control,'method':method,'ramp_ms':duration,'before':float(BASE[index]),'after':target,'initial_effective_gain':float(value[START-1]),'first_gain_delta':float(delta[START-1]),'maximum_adjacent_gain_delta':float(np.max(np.abs(window))),'maximum_delta_offset_samples':int(np.argmax(np.abs(window))),'gain_500ms_after_change':float(value[START+FS//2]),'minimum_output':float(value.min()),'maximum_output':float(value.max()),**meta};rows.append(row)
    chosen=np.arange(START-FS//100,START+FS//5);ax.plot((chosen-START)/FS*1000,value[chosen],label=method,lw=1.)
   ax.set(title=f'{control}: {duration} ms ramp',xlabel='Time from parameter change (ms)',xlim=(-5,150));ax.grid(alpha=.2)
  axs[0].set_ylabel('Effective gain (output / DC input)');axs[0].legend(fontsize=8);fig.tight_layout();fig.savefig(OUT/f'{control}-response.png',dpi=150);plt.close(fig);np.savez_compressed(OUT/f'{control}.npz',**stored)
fig,axs=plt.subplots(1,3,figsize=(14,4))
for ax,(control,_,_)in zip(axs,CHANGES):
 for method in METHODS:
  selected=[r for r in rows if r['control']==control and r['method']==method];ax.plot([r['ramp_ms']for r in selected],[r['maximum_adjacent_gain_delta']for r in selected],'o-',label=method)
 ax.set(title=control,xlabel='Parameter ramp length (ms)',ylabel='Maximum adjacent effective-gain change',yscale='log');ax.grid(alpha=.2)
axs[0].legend(fontsize=8);fig.tight_layout();fig.savefig(OUT/'adjacent-change.png',dpi=150);plt.close(fig)
result={'cases':rows,'sample_rate':FS,'frames':FRAMES,'start_sample':START,'base_parameters':{'threshold_db':-18,'ratio':4,'knee_db':6,'attack_ms':10,'release_ms':100,'makeup_db':0},'input':'DC 1 in both channels','interpolation':'Linear in the displayed real unit, every sample, both endpoints included; zero-ms change applies target at start_sample.','observation':'First difference is sample at start_sample minus its predecessor; maximum is over first 500ms after change.','binary_sha256':hashlib.sha256(BIN.read_bytes()).hexdigest()};(OUT/'metrics.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({'cases':len(rows)}))
