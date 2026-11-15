import os,json,subprocess,tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'analysis/.mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
OUT=ROOT/'results/modulation-controls';OUT.mkdir(exist_ok=True)
rate=48000;seconds=4;n=np.arange(rate*seconds);t=n/rate;event=rate*2;ramp_samples=960
source=np.column_stack([.25*np.sin(2*np.pi*997*t),.25*np.sin(2*np.pi*997*t+.3)])
params={'Depth':(1,.002*rate),'Rate':(2,2.0),'Mix':(4,.8),'Feedback':(3,.7)}
methods=['linear','lagrange3','sinc32'];rows=[];windows={};traces={};interval=slice(event-480,event+3841)
with tempfile.TemporaryDirectory()as td:
 temp=Path(td);ip=temp/'input.raw';source.astype('<f8').tofile(ip)
 def render(trajectory,method):
  tp=temp/'trajectory.raw';op=temp/'output.raw';trace=temp/'trace.raw';trajectory.astype('<f8').tofile(tp)
  subprocess.run([str(ROOT/'analysis/modulation-probe'),method,'sine',str(ip),str(tp),str(op),str(trace),str(rate)],check=True)
  return np.fromfile(op,dtype='<f8').reshape(-1,2),np.fromfile(trace,dtype='<f8').reshape(-1,4)
 for effect in ['chorus','flanger']:
  base=np.empty((len(t),8));base[:]=[rate*(.020 if effect=='chorus'else .0025),rate*.001,.7,.2,.5,1,2 if effect=='chorus'else 1,0]
  for method in methods:
   control,control_trace=render(base,method)
   for name,(column,target) in params.items():
    for transition in ['step','ramp20']:
     trajectory=base.copy();alpha=(n>=event).astype(float)if transition=='step'else np.clip((n-event)/ramp_samples,0,1)
     trajectory[:,column]=base[:,column]+alpha*(target-base[:,column])
     output,trace=render(trajectory,method);residual=output-control;norm=np.max(np.abs(residual),axis=1);changed=np.flatnonzero(norm>1e-12)
     first=int(changed[0]-event)if len(changed)else None
     key=f'{effect}_{name}_{method}_{transition}';windows[key]=residual[interval];traces[key]=trace[interval,0]-control_trace[interval,0]
     rows.append(dict(effect=effect,parameter=name,method=method,transition=transition,initial=float(base[0,column]),target=target,first_changed_sample_from_event=first,first_changed_ms_from_event=first/rate*1000 if first is not None else None,max_abs_difference_first_sample=float(norm[event]),max_residual_increment_first_5ms=float(np.max(np.abs(np.diff(residual[event-1:event+240],axis=0)))),max_residual_increment_first_50ms=float(np.max(np.abs(np.diff(residual[event-1:event+2400],axis=0)))),delay_offset_at_event=float(trace[event,0]-control_trace[event,0]),delay_offset_next_sample=float(trace[event+1,0]-control_trace[event+1,0]),peak=float(np.max(np.abs(output)))))
np.savez_compressed(OUT/'residual-windows.npz',time_ms=(n[interval]-event)/rate*1000,**windows)
np.savez_compressed(OUT/'delay-windows.npz',time_ms=(n[interval]-event)/rate*1000,**traces)
(OUT/'metrics.json').write_text(json.dumps({'rate':rate,'seconds':seconds,'event_frame':event,'ramp_samples':ramp_samples,'input':'997 Hz stereo sine, amplitude .25, right phase .3 rad','base_depth_ms':1,'base_lfo_hz':.7,'base_feedback':.2,'base_mix':.5,'first_difference_threshold':1e-12,'conditions':len(rows),'rows':rows},indent=2)+'\n')
fig,axes=plt.subplots(2,4,figsize=(15,6),sharex=True)
for i,effect in enumerate(['chorus','flanger']):
 for j,name in enumerate(params):
  ax=axes[i,j]
  for mode,color in [('step','#ac684a'),('ramp20','#487b5d')]:
   key=f'{effect}_{name}_lagrange3_{mode}';res=windows[key];ax.plot((n[interval]-event)/rate*1000,res[:,0],color=color,label=mode,linewidth=1)
  ax.axvline(0,color='#777777',linestyle=':',linewidth=1);ax.set_xlim(-2,30);ax.grid(alpha=.2);ax.set_title(f'{effect}: {name}')
  if i==1:ax.set_xlabel('ms after parameter event')
  if j==0:ax.set_ylabel('Output minus unchanged control')
axes[0,0].legend();fig.suptitle('DM13: parameter changes have different causal paths\nLagrange3; 997 Hz input; the LFO phase is retained when Rate changes')
fig.tight_layout();fig.savefig(OUT/'control-changes.png',dpi=160);plt.close(fig)
for r in rows:
 if r['method']=='lagrange3'and r['transition']=='step':print(r['effect'],r['parameter'],r['first_changed_sample_from_event'],r['first_changed_ms_from_event'],r['max_abs_difference_first_sample'])
