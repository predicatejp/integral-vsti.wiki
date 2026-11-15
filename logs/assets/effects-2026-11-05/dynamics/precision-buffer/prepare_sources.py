#!/usr/bin/env python3
"""Generate numerical-type variants from frozen, independently implemented cores."""
from pathlib import Path
import hashlib,json
ROOT=Path(__file__).resolve().parents[1];OUT=Path(__file__).resolve().parent
mapping={'compressor':'stereo-link/dynamics.rs','limiter':'inverse-limiter/dynamics.rs'};sources={}
for name,origin in mapping.items():
 p=ROOT/origin;s=p.read_text();s=s.split('#[cfg(test)]')[0];s=s.replace('#[derive(Clone)]','#[derive(Clone, Debug)]');s='#![allow(dead_code)]\n'+s
 if name=='compressor':
  start=s.index('impl Compressor {');at=s.index('    pub fn gains(',start);s=s[:at]+"    pub fn effective_parameters(&self) -> [f64; 9] { [self.parameters.threshold_db,self.parameters.ratio,self.parameters.knee_db,self.parameters.attack_ms,self.parameters.release_ms,self.parameters.makeup_db,self.attack,self.release,self.rms] }\n"+s[at:]
 else:
  start=s.index('impl Limiter {');at=s.index('    pub fn gains(',start);s=s[:at]+"    pub fn effective_parameters(&self) -> [f64; 3] { [self.ceiling,self.input_gain,self.release] }\n"+s[at:]
 sources[origin]=hashlib.sha256(p.read_bytes()).hexdigest()
 for precision in ['f64','f32']:
  dst=OUT/f'{name}_{precision}.rs';dst.write_text(s.replace('f64',precision))
mixed=(OUT/'limiter_f32.rs').read_text()
mixed=mixed.replace('    sum: f32,','    sum: f64,').replace('sum: initial * length.max(1) as f32,','sum: initial as f64 * length.max(1) as f64,').replace('self.state.sum = value * self.state.samples.len() as f32;','self.state.sum = value as f64 * self.state.samples.len() as f64;').replace('self.state.sum += value - old;','self.state.sum += value as f64 - old as f64;').replace('(self.state.sum / self.state.samples.len() as f32).max(0.0)','(self.state.sum / self.state.samples.len() as f64).max(0.0) as f32')
(OUT/'limiter_mixed.rs').write_text(mixed)
(OUT/'sources.json').write_text(json.dumps({'origins':sources,'generated':{p.name:hashlib.sha256(p.read_bytes()).hexdigest()for p in OUT.glob('*.rs')},'transform':'remove source unit tests, derive Debug for state equality, f64 -> f32 textual substitution; arithmetic and control flow unchanged; add readonly effective-parameter metadata getters'},indent=2)+'\n')
