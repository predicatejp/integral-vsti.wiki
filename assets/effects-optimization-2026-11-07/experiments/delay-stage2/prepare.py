from pathlib import Path
import argparse,ast,hashlib,json,subprocess
R=Path(__file__).resolve().parent;ROOT=R.parent.parent
p=argparse.ArgumentParser();p.add_argument('--build',action='store_true');a=p.parse_args()
original=(ROOT/'before/delay/src/delay.rs').read_text();first=(ROOT/'round1/source/delay/src/delay.rs').read_text()
def local(s):
 s=s.replace('    /// フェード完了後に適用する最新の遅延時間（サンプル単位）。\n    requested: f64,\n','').replace('                requested: 11025.0,\n','')
 s=s.replace('self.state.requested =','let requested =').replace('self.state.requested','requested')
 return s
variants={'original':original,'first':first,
 'nonempty':first.replace('        let mut wet = self.read_sample(self.state.to);','        assert!(!self.state.buffer.is_empty());\n        let mut wet = self.read_sample(self.state.to);'),
 'fade-u32':first.replace('fade: usize,','fade: u32,').replace('fade_length: usize,','fade_length: u32,').replace('self.state.fade_length = (sample_rate * 0.05).round() as usize;','self.state.fade_length = (sample_rate * 0.05).round() as u32;').replace('(self.state.fade - 1) as f64','f64::from(self.state.fade - 1)'),
 'local-time':local(first),
 'weighted-mix':first.replace('input[ch] + p.mix * (wet[ch] - input[ch])','input[ch] * (1.0 - p.mix) + wet[ch] * p.mix')}
s=first.replace('from: (usize, f64),','from: (usize, f64, f64),').replace('to: (usize, f64),','to: (usize, f64, f64),').replace('(11025, 0.0)','(11025, 0.0, 1.0)')
s=s.replace('let position = (whole, self.state.requested - whole as f64);','let fraction = self.state.requested - whole as f64;\n        let position = (whole, fraction, 1.0 - fraction);')
s=s.replace('(whole, frac): (usize, f64)','(whole, frac, complement): (usize, f64, f64)').replace('a[ch] + frac * (b[ch] - a[ch])','a[ch] * complement + b[ch] * frac')
# only experiment unit excludes permanent tests; these expected tuples track source invariants.
s=s.replace('(44100 * 8, 0.0)','(44100 * 8, 0.0, 1.0)').replace('(1, 0.0)','(1, 0.0, 1.0)')
variants['weighted-read']=s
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
(R/'plan.json').write_text(json.dumps({'purpose':'Independent second-stage Delay candidates, all compared against frozen first candidate. No selection from partial results.','blocks':10,'burn_in_ms':100,'cooldown_seconds':5,'seed':2026110710,'cpu':2,'cases':rows},indent=2)+'\n')
