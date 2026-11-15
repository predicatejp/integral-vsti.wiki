from pathlib import Path
r=Path(__file__).parent
for tree,side in [('baseline','before'),('effects-envelope-series-explicit','after')]:
 s=(r/tree/'src/envelope.rs').read_text()
 s+='\nimpl Envelope { pub fn force_clock(&mut self, elapsed:u64, off:Option<u64>) { self.state.elapsed_samples=elapsed; self.state.note_off_sample=off; self.state.remaining=0; } }\n'
 (r/f'envelope-series-explicit-{side}.rs').write_text(s)
