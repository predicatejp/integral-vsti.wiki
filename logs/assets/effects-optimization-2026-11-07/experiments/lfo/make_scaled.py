from pathlib import Path
import json
p=Path(__file__).resolve().parent
exec((p/'make_combinations.py').read_text().split('catalog={}')[0])
catalog={}
for fx in ['chorus','flanger']:
 s=body(fx,'base');choices={'base':s}
 t=body(fx,'combined_exact') if fx=='chorus' else s
 if fx=='chorus':t=t.replace('''        if parameters == self.state.parameters {
            return;
        }
''','')
 t=t.replace('sample_rate: f64,','sample_rate: f64,\n    rate_scale: f64,').replace('sample_rate: 44100.0,','sample_rate: 44100.0,\n                rate_scale: std::f64::consts::PI / 44100.0,').replace('self.state.sample_rate = sample_rate;','self.state.sample_rate = sample_rate;\n        self.state.rate_scale = std::f64::consts::PI / sample_rate;')
 def scale(t):
  if fx=='chorus':return t.replace('std::f64::consts::PI * p.rate_hz * ratio / self.state.sample_rate','p.rate_hz * ratio * self.state.rate_scale')
  return t.replace('std::f64::consts::PI * s.parameters.rate_hz / s.sample_rate','s.parameters.rate_hz * s.rate_scale')
 choices['scaled']=scale(t)
 choices['scaled_cubic']=scale(changefn(t,body(fx,'cubic_multiply'),'update_rate'))
 choices['scaled_series']=scale(changefn(t,body(fx,'lfo_series'),'update_rate'))
 for v,t in choices.items():
  if v!='base':(p/'variants'/f'{fx}_{v}.rs').write_text(t)
 catalog[fx]=list(choices)
(p/'variants-scaled.json').write_text(json.dumps(catalog,indent=2)+'\n')
r=(p/'run_math.py').read_text().replace('variants-math','variants-scaled').replace('math-','scaled-').replace('harness-math','harness-scaled').replace('20261107083','20261107088')
(p/'run_scaled.py').write_text(r)
