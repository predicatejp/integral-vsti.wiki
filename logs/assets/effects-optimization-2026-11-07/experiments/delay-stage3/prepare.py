from pathlib import Path
import argparse,ast,hashlib,json,subprocess
R=Path(__file__).resolve().parent;ROOT=R.parent.parent
p=argparse.ArgumentParser();p.add_argument('--build',action='store_true');a=p.parse_args()
original=(ROOT/'before/delay/src/delay.rs').read_text();first=(ROOT/'round1/source/delay/src/delay.rs').read_text()
variants={'original':original,'first':first,
 'inline-read':first.replace('    fn read_sample(', '    #[inline]\n    fn read_sample('),
 'weighted-read':first.replace('a[ch] + frac * (b[ch] - a[ch])','a[ch] * (1.0 - frac) + b[ch] * frac'),
 'weighted-inline':first.replace('a[ch] + frac * (b[ch] - a[ch])','a[ch] * (1.0 - frac) + b[ch] * frac').replace('    fn read_sample(', '    #[inline]\n    fn read_sample('),
 'inline-time':first.replace('    fn update_time(', '    #[inline]\n    fn update_time(')}
syntax=ast.parse((ROOT/'experiments/delay/build.py').read_text());template=next(ast.literal_eval(n.value) for n in syntax.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='SOURCE' for t in n.targets))
records=[]
for name,source in variants.items():
 d=R/name;d.mkdir(exist_ok=True);(d/'delay.rs').write_text(source)
 (d/'unit.rs').write_text(template.replace('DELAY_SOURCE',str(d/'delay.rs')).replace('FLOAT_SOURCE',str(ROOT/'before/delay/src/float_mode.rs')))
 if a.build:subprocess.run(['rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(d/'unit.rs'),'-o',str(d/'unit')],check=True)
 records.append({'candidate':name,'source_sha256':hashlib.sha256(source.encode()).hexdigest()})
(R/'sources.json').write_text(json.dumps(records,indent=2)+'\n')
rows=[]
for name in variants:
 if name in ['original','first']:continue
 for mode in ['off','fixed','short','tempo','time','feedback','toggle','reset']:
  rows.append({'name':name+'/'+mode,**{side:{'binary':str((R/variant/'unit').relative_to(ROOT)),'args':[mode,'48000','4','{burn}']} for side,variant in [('before','first'),('after',name)]}})
(R/'plan.json').write_text(json.dumps({'purpose':'Third-stage Delay arithmetic and helper inlining candidates, all compared against frozen first candidate. No selection from partial results.','blocks':10,'burn_in_ms':100,'cooldown_seconds':5,'seed':2026110716,'cpu':2,'cases':rows},indent=2)+'\n')
