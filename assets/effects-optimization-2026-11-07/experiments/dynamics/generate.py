from pathlib import Path
ROOT=Path(__file__).resolve().parent
TASK=ROOT.parents[1]
for effect in ['compressor','limiter']:
 (ROOT/effect).mkdir(exist_ok=True)
 source=(TASK/'before'/effect/'src'/f'{effect}.rs').read_text()
 (ROOT/effect/'baseline.rs').write_text(source)
 if effect=='compressor':
  exp2=source.replace('10.0_f64.powf(-self.state.reduction_db / 20.0)','(-self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()')
  (ROOT/effect/'exp2.rs').write_text(exp2)
  exp=source.replace('10.0_f64.powf(-self.state.reduction_db / 20.0)','(-self.state.reduction_db * (std::f64::consts::LN_10 / 20.0)).exp()')
  (ROOT/effect/'exp.rs').write_text(exp)
  def cached(s):
   s=s.replace('    lower_gain: f64,','    lower_gain: f64,\n    slope: f64,\n    half_knee: f64,\n    knee_scale: f64,\n    dry_gain: f64,\n    wet_gain: f64,')
   s=s.replace('                lower_gain:', '                slope: 1.0 - 1.0 / parameters.ratio,\n                half_knee: parameters.knee_db * 0.5,\n                knee_scale: if parameters.knee_db > 0.0 { 0.5 / parameters.knee_db } else { 0.0 },\n                dry_gain: 1.0 - parameters.mix,\n                wet_gain: parameters.mix * 10.0_f64.powf(parameters.makeup_db / 20.0),\n                lower_gain:')
   s=s.replace('        if parameters.enabled != old.enabled {','        if parameters.ratio != old.ratio { self.state.slope = 1.0 - 1.0 / parameters.ratio; }\n        if parameters.knee_db != old.knee_db {\n            self.state.half_knee = parameters.knee_db * 0.5;\n            self.state.knee_scale = if parameters.knee_db > 0.0 { 0.5 / parameters.knee_db } else { 0.0 };\n        }\n        if parameters.mix != old.mix || parameters.makeup_db != old.makeup_db {\n            self.state.dry_gain = 1.0 - parameters.mix;\n            self.state.wet_gain = parameters.mix * self.state.makeup_gain;\n        }\n        if parameters.enabled != old.enabled {')
   s=s.replace('p.knee_db * 0.5','self.state.half_knee').replace('/ (2.0 * p.knee_db)','* self.state.knee_scale').replace('curve * (1.0 - 1.0 / p.ratio)','curve * self.state.slope').replace(' * self.state.makeup_gain;\n        let mixed_gain = (1.0 - p.mix) + gain * p.mix;',';\n        let mixed_gain = self.state.dry_gain + gain * self.state.wet_gain;')
   return s
  (ROOT/effect/'cached.rs').write_text(cached(source))
  (ROOT/effect/'cached_exp2.rs').write_text(cached(exp2))
  logfn='''\n#[inline]\nfn log2_positive_normal(x: f64) -> f64 {\n    let bits = x.to_bits();\n    let exponent = ((bits >> 52) & 0x7ff) as i32 - 1023;\n    let mut mantissa = f64::from_bits((bits & ((1_u64 << 52) - 1)) | (1023_u64 << 52));\n    let high = mantissa > std::f64::consts::SQRT_2;\n    mantissa *= if high { 0.5 } else { 1.0 };\n    let z = (mantissa - 1.0) / (mantissa + 1.0);\n    let q = z * z;\n    f64::from(exponent + i32::from(high)) + (2.0 * std::f64::consts::LOG2_E) * z * (1.0 + q * (1.0/3.0 + q * (1.0/5.0 + q/7.0)))\n}\n'''
  for name,s in [('log_poly',source),('cached_exp2_log',cached(exp2))]:
   s=s.replace('20.0 * peak.log10()','(20.0 * std::f64::consts::LOG10_2) * log2_positive_normal(peak)')
   (ROOT/effect/(name+'.rs')).write_text(s+logfn)
 else:
  def queue(s):
   s=s.replace('const WINDOW: usize = LATENCY + 1;', 'const WINDOW: usize = LATENCY + 1;\nconst QUEUE: usize = WINDOW.next_power_of_two();')
   s=s.replace('peaks: [f64; WINDOW]', 'peaks: [f64; QUEUE]').replace('indices: [u64; WINDOW]','indices: [u64; QUEUE]').replace('peaks: [0.0; WINDOW]','peaks: [0.0; QUEUE]').replace('indices: [0; WINDOW]','indices: [0; QUEUE]')
   s=s.replace('(self.state.head + 1) % WINDOW','(self.state.head + 1) & (QUEUE - 1)').replace('(self.state.head + self.state.length - 1) % WINDOW','(self.state.head + self.state.length - 1) & (QUEUE - 1)').replace('(self.state.head + self.state.length) % WINDOW','(self.state.head + self.state.length) & (QUEUE - 1)')
   return s
  def wrap(s):
   s=s.replace('(self.state.delay_position + 1) % LATENCY','if self.state.delay_position + 1 == LATENCY { 0 } else { self.state.delay_position + 1 }').replace('(self.state.mean_position + 1) % WINDOW','if self.state.mean_position + 1 == WINDOW { 0 } else { self.state.mean_position + 1 }')
   return s
  def mean(s):return s.replace('self.state.sum / WINDOW as f64','self.state.sum * (1.0 / WINDOW as f64)')
  def scaled(s):
   s=s.replace('ceiling: 10.0_f64.powf(parameters.ceiling_db / 20.0)','ceiling: 10.0_f64.powf(parameters.ceiling_db / 20.0) * WINDOW as f64')
   s=s.replace('self.state.ceiling = 10.0_f64.powf(parameters.ceiling_db / 20.0);','self.state.ceiling = 10.0_f64.powf(parameters.ceiling_db / 20.0) * WINDOW as f64;')
   return s.replace('self.state.sum / WINDOW as f64','self.state.sum')
  variants={'queue_mask':queue(source),'wrap':wrap(source),'mean_recip':mean(source),'scaled':scaled(source),'queue_wrap':wrap(queue(source)),'queue_wrap_mean':mean(wrap(queue(source))),'queue_wrap_scaled':scaled(wrap(queue(source)))}
  for name,s in variants.items():(ROOT/effect/(name+'.rs')).write_text(s)
print('generated')
