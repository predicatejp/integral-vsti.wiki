from pathlib import Path
import hashlib,json
here=Path(__file__).resolve().parent
root=here.parents[1]
source_path=root/'round1/source/limiter/src/limiter.rs'
original=source_path.read_text()
source=original
for old,new in [('indices: [u64; QUEUE]','indices: [u32; QUEUE]'),('frame: u64','frame: u32'),('LATENCY as u64','LATENCY as u32')]:
 assert source.count(old)==1,(old,source.count(old))
 source=source.replace(old,new,1)
assert source.count('.wrapping_sub(')==original.count('.wrapping_sub(')
assert source.count('.wrapping_add(')==original.count('.wrapping_add(')
out=here/'limiter-u32';out.mkdir(exist_ok=True)
(out/'limiter.rs').write_text(source)
for name,text,cast in [('reference',original,''),('candidate',source,' as u32')]:
 helper='''\n#[cfg(test)]\nimpl Limiter {\n    pub fn set_frame_for_wrap_test(&mut self, frame: u64) {\n        self.state.frame = frameCAST;\n    }\n}\n'''.replace('CAST',cast)
 (out/(name+'.rs')).write_text(text+helper)
(out/'wrap-test.rs').write_text('''#[path="reference.rs"] mod reference;
#[path="candidate.rs"] mod candidate;

#[test]
fn u32_wrap_preserves_continuous_audio_and_reset() {
    for rate in [44100.0, 48000.0, 96000.0, 192000.0] {
        for pattern in 0..4 {
            for start in [u64::from(u32::MAX)-500, u64::from(u32::MAX)-239, u64::from(u32::MAX)] {
                let mut p=reference::LimiterParameters { enabled:true, ceiling_db:-1.0, release_ms:100.0, input_gain_db:6.0 };
                let mut a=reference::Limiter::new(p,rate);
                let mut b=candidate::Limiter::new(candidate::LimiterParameters { enabled:p.enabled, ceiling_db:p.ceiling_db, release_ms:p.release_ms, input_gain_db:p.input_gain_db },rate);
                a.set_frame_for_wrap_test(start);
                b.set_frame_for_wrap_test(start);
                for n in 0..24000 {
                    if n>4096 && n%127==0 {
                        p.enabled=(n/127)%7!=0;
                        p.ceiling_db=if n%601<300 {-1.0} else {-12.0};
                        p.release_ms=[0.0,100.0,10000.0][(n/127)%3];
                        p.input_gain_db=[0.0,12.0,24.0][(n/127)%3];
                        a.set_parameters(p,rate);
                        b.set_parameters(candidate::LimiterParameters { enabled:p.enabled, ceiling_db:p.ceiling_db, release_ms:p.release_ms, input_gain_db:p.input_gain_db },rate);
                    }
                    let x=match pattern {
                        0=>2.0-(n%1024)as f64/1024.0,
                        1=>(n%1024)as f64/512.0,
                        2=>if n%241==0 {4.0} else {0.0},
                        _=>(n as f64*0.17).sin()*2.0,
                    };
                    let input=[x,-x*0.37];
                    let y=a.process_sample(input,input);
                    let z=b.process_sample(input,input);
                    assert_eq!(y.map(f64::to_bits),z.map(f64::to_bits),"rate={rate},pattern={pattern},start={start},n={n}");
                    assert!(z.into_iter().all(f64::is_finite));
                }
                a.reset();b.reset();
                for n in 0..1000 {
                    let input=[(n as f64*0.07).sin(),0.0];
                    assert_eq!(a.process_sample(input,input).map(f64::to_bits),b.process_sample(input,input).map(f64::to_bits));
                }
            }
        }
    }
}
''')
record={'reference':str(source_path.relative_to(root)),'reference_sha256':hashlib.sha256(source_path.read_bytes()).hexdigest(),'candidate_sha256':hashlib.sha256(source.encode()).hexdigest(),'changes':['indices: u64 to u32','frame: u64 to u32','age threshold cast: u64 to u32'],'window':241,'queue':256,'compile_or_audio_executed':False,'wrap_test_rates':[44100,48000,96000,192000],'wrap_test_starts':['u32::MAX-500','u32::MAX-239','u32::MAX'],'wrap_test_patterns':['descending ramp','ascending ramp','241-frame impulse','sine'],'wrap_test_frames_per_case':24000,'assertion':'bit-identical audio, including post-wrap parameter changes and reset'}
(out/'prepared.json').write_text(json.dumps(record,indent=2)+'\n')
print('prepared u32 candidate and wrap comparison source; no compilation or execution')
