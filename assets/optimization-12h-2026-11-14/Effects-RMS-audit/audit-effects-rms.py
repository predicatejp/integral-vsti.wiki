from pathlib import Path
import csv,json,math,hashlib,struct
r=Path('<experiment>');d=r/'results';cases=[];sources={}
def read(name):
 p=d/name;sources[name]=hashlib.sha256(p.read_bytes()).hexdigest();return list(csv.DictReader(p.read_text().splitlines()))
def add_csv(experiment,name,predicate=lambda row:True):
 for n,row in enumerate(read(name)):
  if not predicate(row):continue
  rms64=row.get('rms_f64',row.get('rms64',row.get('rms')))
  rms32=row.get('rms_f32',row.get('rms32'))
  peak64=row.get('peak_f64',row.get('peak64',row.get('peak')))
  peak32=row.get('peak_f32',row.get('peak32'))
  case={k:v for k,v in row.items()if k not in ['rms_f64','rms64','rms','rms_f32','rms32','peak_f64','peak64','peak','peak_f32','peak32','coefficient_peak','over_limit_samples','bit_differences','above32','nonfinite']}
  item={'experiment':experiment,'source':name,'source_row':n+2,'condition':case,'rms_f64':float(rms64),'rms_f32':float(rms32)if rms32 is not None else None,'peak_f64':float(peak64),'peak_f32':float(peak32)if peak32 is not None else None}
  cases.append(item)
add_csv('E24 EQ prewarp','effects-e24-eq-prewarp-audio.csv')
add_csv('E55 Gain exp2','effects-e55-drive-exp2-audio.csv')
add_csv('E55 Gain exp2','effects-e58-drive-exp-eq-audio.csv',lambda row:row['method']=='exp2')
add_csv('E58 Gain exp','effects-e58-drive-exp-audio.csv')
add_csv('E58 Gain exp','effects-e58-drive-exp-eq-audio.csv',lambda row:row['method']=='exp')
for number,name,label in [(62,'balanced','E62 Reverb balanced'),(63,'mix','E63 Reverb mix')]:
 for rate in [44100,48000,96000,192000]:add_csv(label,f'effects-e{number}-reverb-{name}-{rate}-audio.csv')
for number,name,label in [(60,'exp','E60 Compressor exp'),(61,'log2','E61 Compressor log2')]:
 for platform in ['linux','windows']:add_csv(label+' '+platform,f'effects-e{number}-compressor-{name}-{platform}-audio.csv')
for platform in ['linux','windows']:add_csv('E64 Phaser exp '+platform,f'effects-e64-phaser-exp-{platform}-audio.csv')
for label,name in [('E60 Compressor exp windows','effects-e73-compressor-chain-wave.csv'),('E61 Compressor log2 linux','effects-e61-compressor-boundary-wave-limited.csv')]:
 rows=read(name);error=[float(a['after'])-float(a['before'])for a in rows]
 def f32(x):return struct.unpack('<f',struct.pack('<f',float(x)))[0]
 error32=[f32(a['after'])-f32(a['before'])for a in rows]
 cases.append({'experiment':label,'source':name,'source_row':'all','condition':{'signal':'known tiny-Knee boundary repeated for96 of128 frames','frames':128},'rms_f64':math.sqrt(sum(x*x for x in error)/len(error)),'rms_f32':math.sqrt(sum(x*x for x in error32)/len(error32)),'peak_f64':max(abs(x)for x in error),'peak_f32':max(abs(x)for x in error32)})
for case in cases:
 for dtype in ['f64','f32']:
  value=case['rms_'+dtype];case['rms_'+dtype+'_passes']=None if value is None else math.isfinite(value)and value<=1e-4
summary=[]
for label in dict.fromkeys(c['experiment']for c in cases):
 group=[c for c in cases if c['experiment']==label];s={'experiment':label,'cases':len(group)}
 for dtype in ['f64','f32']:
  tested=[c for c in group if c['rms_'+dtype]is not None];worst=max(tested,key=lambda c:c['rms_'+dtype])if tested else None
  s[dtype]={'tested_cases':len(tested),'failed_cases':sum(not c['rms_'+dtype+'_passes']for c in tested),'max_absolute_rms':worst['rms_'+dtype]if worst else None,'max_rms_dbfs':20*math.log10(worst['rms_'+dtype])if worst and worst['rms_'+dtype]>0 else None,'worst_case_source':worst['source']if worst else None,'worst_case_row':worst['source_row']if worst else None,'worst_case_condition':worst['condition']if worst else None}
 s['rms_passes']=not(s['f64']['failed_cases']or s['f32']['failed_cases']);summary.append(s)
meta={'kind':'Audit of existing effect precision experiments using absolute RMS','rule':'For this user request, full scale1.0: absolute errorRMS <=1e-4 (-80dBFS) per signal/case, without rescaling reference audio. Peak is diagnostic, not the acceptance gate. Float32 is evaluated only in the source cases that record or reconstruct it.','threshold':1e-4,'sources_sha256':sources,'summary':summary,'cases':cases}
(d/'effects-rms-audit.json').write_text(json.dumps(meta,ensure_ascii=False,indent=2)+'\n')
with(d/'effects-rms-audit-cases.csv').open('w')as f:
 w=csv.writer(f);w.writerow(['experiment','source','source_row','condition','rms_f64','rms_f32','f64_pass','f32_pass','peak_f64','peak_f32'])
 for c in cases:w.writerow([c['experiment'],c['source'],c['source_row'],json.dumps(c['condition'],ensure_ascii=False),c['rms_f64'],c['rms_f32'],c['rms_f64_passes'],c['rms_f32_passes'],c['peak_f64'],c['peak_f32']])
for s in summary:print(s['experiment'],s['cases'],'f64',s['f64']['max_absolute_rms'],s['f64']['failed_cases'],'f32',s['f32']['max_absolute_rms'],s['f32']['failed_cases'])
