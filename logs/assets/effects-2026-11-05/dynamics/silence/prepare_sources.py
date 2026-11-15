from pathlib import Path
import hashlib,json
ROOT=Path(__file__).resolve().parents[1];OUT=Path(__file__).resolve().parent
hashes={}
for name in ['compressor_f64','compressor_f32','limiter_f64','limiter_mixed']:
 origin=ROOT/'precision-buffer'/f'{name}.rs';s=origin.read_text();hashes[str(origin.relative_to(ROOT))]=hashlib.sha256(origin.read_bytes()).hexdigest()
 if name.startswith('compressor'):
  fields=['self.state.detector[0]','self.state.detector[1]','self.state.reduction_db[0]','self.state.reduction_db[1]','self.state.gain[0]','self.state.gain[1]','self.averages[0].state.sum','self.averages[1].state.sum'];component='Compressor'
 else:
  fields=['self.state.envelope[0]','self.state.envelope[1]','self.state.gain[0]','self.state.gain[1]','self.average[0][0].state.sum','self.average[0][1].state.sum','self.average[1][0].state.sum','self.average[1][1].state.sum'];component='Limiter'
 s+='\nimpl '+component+' { pub fn diagnostic_state(&self) -> ([f64;8],[bool;8]) { (['+','.join(f'{v} as f64'for v in fields)+'],['+','.join(f'{v}.is_subnormal()'for v in fields)+']) } }\n'
 (OUT/f'{name}.rs').write_text(s)
(OUT/'sources.json').write_text(json.dumps({'fixed_origins':hashes,'transformation':'Append readonly diagnostic_state; arithmetic and processing code unchanged.'},indent=2)+'\n')
