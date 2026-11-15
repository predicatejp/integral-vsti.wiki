from pathlib import Path
import csv,json,hashlib,subprocess,math
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=Path('<experiment>');rows=list(csv.DictReader((r/'results/effects-e58-drive-exp-eq-audio.csv').open()))
fig,axes=plt.subplots(1,3,figsize=(11,3.8),sharey=True)
labels=['Separated bands','Overlapping shelves','Same frequency']
for ax,metric,title in zip(axes,['peak_f64','peak_f32','rms_f32'],['Peak error (f64)','Peak error (f32)','RMS error (f32)']):
 for method,color in [('exp2','#247ba0'),('exp','#d76b27')]:
  worst=[max(float(v[metric]) for v in rows if v['method']==method and int(v['eq_shape'])==shape) for shape in range(3)]
  ax.plot(range(3),[20*math.log10(max(v,1e-20)) for v in worst],marker='o',label=method,color=color)
 ax.axhline(-80,color='#555555',linestyle='--',linewidth=1)
 ax.set_xticks(range(3),labels,rotation=22,ha='right');ax.set_title(title);ax.grid(axis='y',alpha=.2);ax.set_ylim(-185,-60)
axes[0].set_ylabel('Absolute error (dBFS)');axes[-1].legend(loc='lower right')
fig.suptitle('Soft clipper gain conversion followed by +18 dB EQ bands and +12 dB Master')
fig.tight_layout();fig.savefig(r/'results/effects-e58-drive-exp-eq-audio.svg')
def source_hash(tree):
 h=hashlib.sha256()
 for p in sorted((tree/'src').rglob('*')):
  if p.is_file():h.update(p.relative_to(tree).as_posix().encode()+b'\0');h.update(p.read_bytes())
 return h.hexdigest()
meta={'comparison':'C23 pow10 vs exp2/exp gain, identical Soft/EQ/Master arithmetic','baseline_commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=r/'snapshots/c23-delay-feedback',text=True).strip(),'baseline_source_sha256':source_hash(r/'snapshots/c23-delay-feedback'),'candidate_commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=r/'effects-c23-drive-exp',text=True).strip(),'candidate_source_sha256':source_hash(r/'effects-c23-drive-exp'),'rustc':subprocess.check_output(['rustc','-Vv'],text=True),'flags':['--edition=2024','-O'],'cases':len(rows),'stereo_frames':sum(int(v['frames']) for v in rows),'artifacts':{}}
for n in ['distortion-gain-exp-check.rs','distortion-gain-exp-check','distortion-gain-eq-check.rs','distortion-gain-eq-check','results/effects-e58-drive-exp-audio.csv','results/effects-e58-drive-exp-eq-audio.csv']:
 meta['artifacts'][n]={'sha256':hashlib.sha256((r/n).read_bytes()).hexdigest(),'bytes':(r/n).stat().st_size}
(r/'results/effects-e58-drive-exp-audio.metadata.json').write_text(json.dumps(meta,indent=2)+'\n')
