from pathlib import Path
import json
p=Path(__file__).resolve().parent
catalog={}
for fx in ['chorus','flanger','phaser']:
 s=(p/'variants'/f'{fx}_base.rs').read_text();choices={'base':s}
 cubic=(p/'variants'/f'{fx}_lfo_cubic.rs').read_text()
 choices['cubic_multiply']=cubic.replace('angle * angle / 6.0','angle * angle * (1.0 / 6.0)')
 choices['sqrt_series']=s.replace('let g = (1.0 - h * h).sqrt();','let hh = h * h;\n        let g = 1.0 - hh * (0.5 + hh * 0.125);')
 if fx in ['chorus','flanger']:
  choices['signed_fraction']=s.replace('let whole = delay as usize;\n', 'let integral = delay as i32;\n            let whole = integral as usize;\n').replace('let fraction = delay - whole as f64;', 'let fraction = delay - f64::from(integral);')
  t=s.replace('sample_rate: f64,','sample_rate: f64,\n    rate_scale: f64,').replace('sample_rate: 44100.0,','sample_rate: 44100.0,\n                rate_scale: std::f64::consts::PI / 44100.0,').replace('self.state.sample_rate = sample_rate;','self.state.sample_rate = sample_rate;\n        self.state.rate_scale = std::f64::consts::PI / sample_rate;')
  if fx=='chorus':t=t.replace('std::f64::consts::PI * p.rate_hz * ratio / self.state.sample_rate','p.rate_hz * ratio * self.state.rate_scale')
  else:t=t.replace('std::f64::consts::PI * s.parameters.rate_hz / s.sample_rate','s.parameters.rate_hz * s.rate_scale')
  choices['rate_scale']=t
 else:
  choices['depth_reciprocal']=s.replace('s.parameters.depth_cents * s.lfo[0] / 1200.0','s.parameters.depth_cents * s.lfo[0] * (1.0 / 1200.0)')
 for v,t in choices.items():
  if v!='base':(p/'variants'/f'{fx}_{v}.rs').write_text(t)
 catalog[fx]=list(choices)
(p/'variants-math.json').write_text(json.dumps(catalog,indent=2)+'\n')
print(json.dumps(catalog))
