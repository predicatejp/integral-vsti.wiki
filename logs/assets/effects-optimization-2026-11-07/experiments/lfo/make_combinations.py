from pathlib import Path
import json
p=Path(__file__).resolve().parent

def body(fx,v):return (p/'variants'/f'{fx}_{v}.rs').read_text()
def function(s,name):
 start=s.index('    fn '+name+'(');op=s.index('{',start);depth=1;i=op+1
 while depth:
  depth+=(s[i]=='{')-(s[i]=='}');i+=1
 return s[start:i]
def changefn(s,t,name):return s.replace(function(s,name),function(t,name))
def signed(s):return s.replace('let whole = delay as usize;','let integral = delay as i32;\n            let whole = integral as usize;').replace('let fraction = delay - whole as f64;','let fraction = delay - f64::from(integral);')
def boundary(s):return s.replace('if self.state.remaining == 0 {\n            self.state.target','if self.state.remaining == 0 {\n            self.state.coefficient = self.state.target;\n            self.state.target').replace('''s.coefficient = if s.remaining == 0 {
            s.target
        } else {
            std::array::from_fn(|i| s.coefficient[i] + s.step[i])
        };''','''s.coefficient = std::array::from_fn(|i| s.coefficient[i] + s.step[i]);''')
catalog={}
for fx in ['chorus','flanger','phaser']:
 s=body(fx,'base');choices={'base':s}
 if fx=='chorus':
  t=signed(body(fx,'lfo_pair'));choices['combined_exact']=t
 elif fx=='flanger':
  t=signed(s);choices['combined_exact']=t
  choices['combined_single']=t.replace('        s.buffer[s.write] = input;\n','')
 else:
  t=boundary(body(fx,'scalar_stereo'));choices['combined_exact']=t
 if fx=='phaser':
  t=t.replace('sample_rate: f64,','radians_per_hz: f64,').replace('sample_rate: 44100.0,','radians_per_hz: std::f64::consts::PI / 44100.0,').replace('self.state.sample_rate = sample_rate;','self.state.radians_per_hz = std::f64::consts::PI / sample_rate;').replace('std::f64::consts::PI * s.parameters.rate_hz / s.sample_rate','s.parameters.rate_hz * s.radians_per_hz').replace('std::f64::consts::PI * frequency / s.sample_rate','frequency * s.radians_per_hz')
  t=t.replace('s.parameters.depth_cents * s.lfo[0] / 1200.0','s.parameters.depth_cents * s.lfo[0] * (1.0 / 1200.0)')
  choices['combined_scale']=t
  cubic=changefn(t,body(fx,'cubic_multiply'),'update_rate').replace('std::f64::consts::PI * s.parameters.rate_hz / s.sample_rate','s.parameters.rate_hz * s.radians_per_hz')
  series=changefn(t,body(fx,'lfo_series'),'update_rate').replace('std::f64::consts::PI * s.parameters.rate_hz / s.sample_rate','s.parameters.rate_hz * s.radians_per_hz')
 else:
  cubic=changefn(t,body(fx,'cubic_multiply'),'update_rate');series=changefn(t,body(fx,'lfo_series'),'update_rate')
 choices['combined_cubic']=cubic;choices['combined_series']=series
 for v,t in choices.items():
  if v!='base':(p/'variants'/f'{fx}_{v}.rs').write_text(t)
 catalog[fx]=list(choices)
(p/'variants-combined.json').write_text(json.dumps(catalog,indent=2)+'\n')
r=(p/'run_math.py').read_text().replace('variants-math','variants-combined').replace('math-','combined-').replace('harness-math','harness-combined').replace('20261107083','20261107086')
(p/'run_combined.py').write_text(r)
