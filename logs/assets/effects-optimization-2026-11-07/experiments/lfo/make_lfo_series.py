from pathlib import Path
import json
p=Path(__file__).resolve().parent
catalog={}
for fx in ['chorus','flanger','phaser']:
 s=(p/'variants'/f'{fx}_base.rs').read_text()
 t=(p/'variants'/f'{fx}_cubic_multiply.rs').read_text()
 t=t.replace('let g = (1.0 - h * h).sqrt();','let hh = h * h;\n        let g = 1.0 - hh * (0.5 + hh * 0.125);')
 if fx=='chorus':
  t=t.replace('let physical_cosine = (self.state.cosine[i] + self.state.sine[i] * old[0]) / old[1];','let old_hh = old[0] * old[0];\n            let physical_cosine = (self.state.cosine[i] + self.state.sine[i] * old[0]) * (1.0 + old_hh * (0.5 + old_hh * 0.375));')
 else:
  for name in ['physical_cosine','cosine']:
   t=t.replace(f'let {name} = (s.lfo[1] + s.lfo[0] * s.half[0]) / s.half[1];',f'let old_hh = s.half[0] * s.half[0];\n        let {name} = (s.lfo[1] + s.lfo[0] * s.half[0]) * (1.0 + old_hh * (0.5 + old_hh * 0.375));')
 (p/'variants'/f'{fx}_lfo_series.rs').write_text(t)
 catalog[fx]=['base','lfo_series']
(p/'variants-series.json').write_text(json.dumps(catalog,indent=2)+'\n')
r=(p/'run_math.py').read_text().replace('variants-math','variants-series').replace('math-','series-').replace('harness-math','harness-series').replace('20261107083','20261107085')
(p/'run_series.py').write_text(r)
