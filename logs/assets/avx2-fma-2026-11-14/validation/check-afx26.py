from pathlib import Path
import subprocess,fcntl,hashlib,json,time
r=Path('.');source=r/'afx26-integer-validation/src/filter.rs'
probe=r/'afx26-validation-probe.rs';binary=r/'afx26-validation-probe'
test=r'''
#[test]
#[allow(deprecated)]
fn packed_validation_matches_scalar_for_boundaries_and_random_bits() {
    use std::arch::x86_64::{_mm_getcsr, _mm_setcsr};
    let saved = unsafe { _mm_getcsr() };
    let values = [0.0, -0.0, 0.5, 1.0, 10.0, 44100.0, 48000.0, -44100.0,
      f64::MIN_POSITIVE, f64::from_bits(1), f64::MAX, -f64::MAX,
      f64::INFINITY, f64::NEG_INFINITY, f64::NAN, f64::from_bits(0xfff0000000000001)];
    for mode in [saved & !0x8040, saved | 0x8040] {
      unsafe { _mm_setcsr(mode); }
      for &left in &values { for &right in &values { for &hz in &values {
        for &q in &values { for &rate in &values {
          let p=FilterParameters {cutoff_hz:hz,resonance_q:q};
          assert_eq!(valid_stereo_input([left,right],&p,rate), valid_input(left,&p,rate) & right.is_finite());
        }}
      }}}
      let mut state=1_u64;
      for _ in 0..1_000_000 {
        let mut next=|| {state ^= state<<13;state ^= state>>7;state ^= state<<17; f64::from_bits(state)};
        let left=next();let right=next();let p=FilterParameters{cutoff_hz:next(),resonance_q:next()};let rate=next();
        assert_eq!(valid_stereo_input([left,right],&p,rate),valid_input(left,&p,rate) & right.is_finite());
      }
    }
    unsafe { _mm_setcsr(saved); }
}
'''
with (r/'measurement.lock').open('a') as g:
 fcntl.flock(g,fcntl.LOCK_SH)
 probe.write_text(source.read_text()+test)
 with (r/'build.lock').open('a') as b:
  fcntl.flock(b,fcntl.LOCK_EX)
  subprocess.run(['taskset','-c','8-15','rustc','--edition','2024','--test','-C','opt-level=3','-C','target-feature=+avx2,+fma',str(probe),'-o',str(binary)],check=True)
 start=time.monotonic();done=subprocess.run(['taskset','-c','8-15',str(binary),'--test-threads=1'],capture_output=True,text=True)
 (r/'results/afx26-validation.json').write_text(json.dumps(dict(source_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),elapsed=time.monotonic()-start,returncode=done.returncode,stdout=done.stdout,stderr=done.stderr),indent=2))
 print(done.stdout,flush=True);done.check_returncode()
