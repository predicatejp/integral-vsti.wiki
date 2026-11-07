from pathlib import Path
import json
p=Path(__file__).resolve().parent
items={}
for fx in ['chorus','flanger','phaser']:
 s=(p/'variants'/f'{fx}_base.rs').read_text();variants={'base':s}
 if fx=='chorus':
  start=s.index('            // 更新済みsine')
  end=s.index('        state.write =',start)
  old=s[start:end]
  new='''        }
        for ch in 0..2 {
            state.sine[ch] += state.epsilon[ch] * state.cosine[ch];
            state.cosine[ch] -= state.epsilon[ch] * state.sine[ch];
        }
'''
  variants['lfo_pair']=s[:start]+new+s[end:]
 if fx in ['chorus','flanger']:
  t=s.replace('buffer: Vec<[f64; 2]>','buffer: Vec<[f32; 2]>')
  if fx=='chorus':
   t=t.replace('state.buffer[state.write] = input;', 'state.buffer[state.write] = input.map(|v| v as f32);')
   t=t.replace('state.buffer[state.write.wrapping_sub(whole) & mask][ch]','f64::from(state.buffer[state.write.wrapping_sub(whole) & mask][ch])').replace('state.buffer[state.write.wrapping_sub(whole + 1) & mask][ch]','f64::from(state.buffer[state.write.wrapping_sub(whole + 1) & mask][ch])')
  else:
   t=t.replace('s.buffer[s.write] = input;', 's.buffer[s.write] = input.map(|v| v as f32);')
   t=t.replace('s.buffer[s.write.wrapping_sub(whole) & mask]','s.buffer[s.write.wrapping_sub(whole) & mask].map(f64::from)').replace('s.buffer[s.write.wrapping_sub(whole + 1) & mask]','s.buffer[s.write.wrapping_sub(whole + 1) & mask].map(f64::from)').replace('s.buffer[s.write][ch] = input[ch] + s.parameters.feedback * wet;', 's.buffer[s.write][ch] = (input[ch] + s.parameters.feedback * wet) as f32;')
  variants['f32_history']=t
 if fx=='phaser':
  t=s.replace('sample_rate: f64,','radians_per_hz: f64,').replace('sample_rate: 44100.0,','radians_per_hz: std::f64::consts::PI / 44100.0,').replace('self.state.sample_rate = sample_rate;','self.state.radians_per_hz = std::f64::consts::PI / sample_rate;').replace('std::f64::consts::PI * s.parameters.rate_hz / s.sample_rate','s.parameters.rate_hz * s.radians_per_hz').replace('std::f64::consts::PI * frequency / s.sample_rate','frequency * s.radians_per_hz')
  variants['frequency_scale']=t
  variants['parameter_exp2']=s
  variants['tan_pade']=s.replace('(std::f64::consts::PI * frequency / s.sample_rate).tan()', '''{
            let x=std::f64::consts::PI * frequency / s.sample_rate;
            let y=x*x;
            x*(135135.0+y*(-17325.0+y*(378.0-y))) /
              (135135.0+y*(-62370.0+y*(3150.0-28.0*y)))
        }''')
  variants['exp2_pade']=s.replace('(s.parameters.depth_cents * s.lfo[0] / 1200.0).exp2()', '''{
            let u=(s.parameters.depth_cents * s.lfo[0] / 1200.0)*(std::f64::consts::LN_2/4.0);
            let uu=u*u;
            let even=120.0+12.0*uu;
            let odd=u*(60.0+uu);
            let e=(even+odd)/(even-odd);
            let square=e*e;
            square*square
        }''')
 for name,body in variants.items():
  if name!='base':(p/'variants'/f'{fx}_{name}.rs').write_text(body)
 items[fx]=list(variants)
(p/'variants-extra.json').write_text(json.dumps(items,indent=2)+'\n')
print(json.dumps(items))
