from pathlib import Path
import csv,hashlib,json,subprocess
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=Path('<experiment>');d=r/'results';meta={'build':json.loads((d/'effects-e62-e63-build.metadata.json').read_text()),'experiments':{}}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def source(name):
 p=r/name;h=hashlib.sha256()
 for f in sorted((p/'src').rglob('*')):
  if f.is_file():h.update(f.relative_to(p).as_posix().encode()+b'\0');h.update(f.read_bytes())
 return {'tree':name,'commit':subprocess.check_output(['git','-C',str(p),'rev-parse','HEAD'],text=True).strip(),'source_sha256':h.hexdigest()}
meta['baseline']=source('snapshots/c23-delay-feedback')
fig,axes=plt.subplots(2,3,figsize=(12,7),layout='constrained')
for row,(n,name)in enumerate([(62,'balanced'),(63,'mix')]):
 rows=[];files={}
 for rate in [44100,48000,96000,192000]:
  p=d/f'effects-e{n}-reverb-{name}-{rate}-audio.csv';rows+=list(csv.DictReader(p.open()));files[p.name]=sha(p)
 info={'candidate':source(f'effects-c23-reverb-{name}'),'probe':f'reverb-{name}-audio-check.rs','probe_sha256':sha(r/f'reverb-{name}-audio-check.rs'),'data':files,'cases':len(rows),'frames':sum(int(a['frames'])for a in rows),'by_group':{}}
 labels=[]
 for amp in [1,100000]:
  for eq in ['false','true']:
   group=[a for a in rows if float(a['amplitude'])==amp and a['eq']==eq];key=f'amp{amp}-eq{eq}';labels.append(f'{amp:g}\nEQ {eq}')
   info['by_group'][key]={metric:max(float(a[metric])for a in group)for metric in ['output_peak','peak_f64','rms_f64','peak_f32','rms_f32']}
   info['by_group'][key]['over_limit_samples']=sum(int(a['over_limit_samples'])for a in group)
 for col,metric in enumerate(['peak_f64','peak_f32','rms_f32']):
  ax=axes[row,col];values=[a[metric]for a in info['by_group'].values()];ax.bar(range(4),[max(v,1e-16)for v in values],color=['#4379a7','#8ab1d0','#bf7835','#dfb27e']);ax.set_yscale('log');ax.set_ylim(1e-16,1e-2);ax.axhline(1e-4,color='#bd3333',ls='--');ax.set_xticks(range(4),labels);ax.set_title(f'E{n} {name}: {metric}');ax.set_ylabel('Maximum error across group');ax.grid(axis='y',alpha=.2)
  for i,v in enumerate(values):ax.annotate('0' if v==0 else f'{v:.2g}',(i,max(v,1e-16)),xytext=(0,4),textcoords='offset points',ha='center',fontsize=8)
 meta['experiments'][f'E{n}']=info
fig.suptitle('Reverb arithmetic: 20-second tail, Decay=10 s, four sample rates')
fig.savefig(d/'effects-e62-e63-reverb-arithmetic.svg')
meta['figure_sha256']=sha(d/'effects-e62-e63-reverb-arithmetic.svg');(d/'effects-e62-e63-audio.metadata.json').write_text(json.dumps(meta,indent=2)+'\n')
for name,info in meta['experiments'].items():print(name,info['candidate']['commit'],info['cases'],info['frames'],info['by_group'])
