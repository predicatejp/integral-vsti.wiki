from pathlib import Path
import json
p=Path(__file__).resolve().parent
catalog={}
for fx,v in [('chorus','scaled'),('flanger','rate_scale'),('phaser','final_compact')]:
 s=(p/'variants'/f'{fx}_{v}.rs').read_text();choices={'base':None,'first':s}
 for name,functions in [('first_inline_set',['pub fn set_parameters']),('first_inline_rate',['fn update_rate']),('first_inline_sample',['pub fn process_sample']),('first_inline_all',['pub fn set_parameters','fn update_rate','pub fn process_sample'])]:
  t=s
  for f in functions:t=t.replace('    '+f, '    #[inline]\n    '+f)
  choices[name]=t
 for name,t in choices.items():
  if t is not None:(p/'variants'/f'{fx}_{name}.rs').write_text(t)
 catalog[fx]=list(choices)
(p/'variants-inline.json').write_text(json.dumps(catalog,indent=2)+'\n')
r=(p/'run_math.py').read_text().replace('variants-math','variants-inline').replace('math-','inline-').replace('harness-math','harness-inline').replace('20261107083','20261107090')
(p/'run_inline.py').write_text(r)
