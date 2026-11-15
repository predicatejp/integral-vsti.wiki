from pathlib import Path
import json
p=Path(__file__).resolve().parent
exec((p/'make_combinations.py').read_text().split('catalog={}')[0])
s=body('phaser','scalar_stereo')
s=s.replace('sample_rate: f64,','radians_per_hz: f64,').replace('sample_rate: 44100.0,','radians_per_hz: std::f64::consts::PI / 44100.0,').replace('self.state.sample_rate = sample_rate;','self.state.radians_per_hz = std::f64::consts::PI / sample_rate;').replace('std::f64::consts::PI * s.parameters.rate_hz / s.sample_rate','s.parameters.rate_hz * s.radians_per_hz').replace('std::f64::consts::PI * frequency / s.sample_rate','frequency * s.radians_per_hz')
choices={'base':body('phaser','base'),'final_compact':s}
for name,v in [('final_cubic','cubic_multiply'),('final_series','lfo_series')]:choices[name]=changefn(s,body('phaser',v),'update_rate').replace('std::f64::consts::PI * s.parameters.rate_hz / s.sample_rate','s.parameters.rate_hz * s.radians_per_hz')
for v,s in choices.items():
 if v!='base':(p/'variants'/f'phaser_{v}.rs').write_text(s)
(p/'variants-phaser-final.json').write_text(json.dumps({'phaser':list(choices)},indent=2)+'\n')
r=(p/'run_extra.py').read_text().replace('variants-extra','variants-phaser-final').replace('extra-','phaser-final-').replace('harness-extra','harness-phaser-final').replace('20261107082','20261107089')
(p/'run_phaser_final.py').write_text(r)
g=(p/'make_harness.py').read_text().replace("v=='parameter_exp2'","(v=='parameter_exp2' or v.startswith('final_'))")
g=g.replace("'variants.json'","'variants-phaser-final.json'").replace("'harness.rs'","'harness-phaser-final.rs'")
(p/'make_harness_final.py').write_text(g)
