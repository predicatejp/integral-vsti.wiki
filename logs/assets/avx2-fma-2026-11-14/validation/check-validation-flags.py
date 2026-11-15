from pathlib import Path
import subprocess,fcntl,json
r=Path('.')
suffix=r'''
#[allow(deprecated)]
fn main() {
 use std::arch::x86_64::{_mm_getcsr, _mm_setcsr};
 use std::hint::black_box;
 let saved=unsafe{_mm_getcsr()};
 let clear=(saved | 0x1f80) & !0x3f;
 let samples=black_box([f64::from_bits(0x7ff0000000000001),1.0]);
 let p=black_box(FilterParameters{cutoff_hz:1000.0,resonance_q:1.0});
 let rate=black_box(48000.0);
 unsafe{_mm_setcsr(clear)};
 let before=black_box(valid_input(samples[0],&p,rate) & samples[1].is_finite());
 let before_flags=unsafe{_mm_getcsr()} & 0x3f;
 unsafe{_mm_setcsr(clear)};
 let after=black_box(valid_stereo_input(samples,&p,rate));
 let after_flags=unsafe{_mm_getcsr()} & 0x3f;
 unsafe{_mm_setcsr(saved)};
 println!("scalar={before} flags={before_flags} packed={after} flags={after_flags}");
 assert!(!before && !after);
}
'''
records=[]
with (r/'measurement.lock').open('a') as g,(r/'build.lock').open('a') as b:
 fcntl.flock(g,fcntl.LOCK_SH);fcntl.flock(b,fcntl.LOCK_EX)
 for name in ['afx25-packed-validation','afx26-integer-validation']:
  p=r/(name+'-flags.rs');binary=p.with_suffix('')
  p.write_text((r/name/'src/filter.rs').read_text()+suffix)
  subprocess.run(['taskset','-c','8-15','rustc','--edition','2024','-C','opt-level=3','-C','target-feature=+avx2,+fma',str(p),'-o',str(binary)],check=True)
  result=subprocess.run(['taskset','-c','8-15',str(binary)],capture_output=True,text=True,check=True)
  records.append(dict(candidate=name,stdout=result.stdout));print(name,result.stdout,flush=True)
(r/'results/validation-flags.json').write_text(json.dumps(records,indent=2))
