from pathlib import Path
import subprocess,json
R=Path(__file__).resolve().parent
OUT=R/'ring-boundary';OUT.mkdir(exist_ok=True)
for name in ['reverb-pade-projection','reverb-ring-f64']:
    s=(R/'variants'/(name+'.rs')).read_text().replace('//!','//')
    if name=='reverb-ring-f64':
        s+='\npub fn dimensions(e:&Reverb)->(usize,usize,usize){(e.state.ring.len(),e.state.lengths[7],e.state.valid)}\n'
    (OUT/(name+'.rs')).write_text(s)
s='''#[allow(dead_code)] mod reference {include!("reverb-pade-projection.rs");}
#[allow(dead_code)] mod candidate {include!("reverb-ring-f64.rs");}
fn main(){let mut count=0;let mut peak=0_f64;
for power in [13,14,15,16] {let capacity=1_usize<<power;let rate=capacity as f64*48000./(3917.*2.);
 let mut pa=reference::ReverbParameters{enabled:true,decay_seconds:10.,damping_hz:20000.,size:2.,mix:1.};
 let mut pb=candidate::ReverbParameters{enabled:true,decay_seconds:10.,damping_hz:20000.,size:2.,mix:1.};
 let mut a=reference::Reverb::new(rate,pa);let mut b=candidate::Reverb::new(rate,pb);
 assert_eq!(candidate::dimensions(&b).0,capacity);assert_eq!(candidate::dimensions(&b).1,capacity);
 for size in [2.,0.5,1.,2.] {pa.size=size;pb.size=size;a.set_parameters(pa);b.set_parameters(pb);
 for n in 0..capacity*3 {let x=if n<capacity {[((n as f64)*0.13).sin(),((n as f64)*0.17).cos()]} else {[0.;2]};let y=a.process_sample(x);let z=b.process_sample(x);for ch in 0..2 {let e=(y[ch]-z[ch]).abs();peak=peak.max(e);assert_eq!(y[ch],z[ch]);}count+=1;}
 assert_eq!(candidate::dimensions(&b).2,capacity);
 }
 for rate in [0.,44099.,f64::NAN,f64::INFINITY,1e9,f64::MAX] {assert!(!a.prepare(rate));assert!(!b.prepare(rate));}
 for _ in 0..capacity {assert_eq!(a.process_sample([0.;2]),b.process_sample([0.;2]));count+=1;}
}
println!("{{\\\"frames\\\":{},\\\"max_absolute\\\":{},\\\"bit_equal\\\":true}}",count,peak);}
'''
(OUT/'main.rs').write_text(s)
subprocess.run(['rustc','--edition=2024','-D','warnings','-C','opt-level=3',str(OUT/'main.rs'),'-o',str(OUT/'run')],check=True)
r=subprocess.check_output(['taskset','-c','18',str(OUT/'run')],text=True)
(R/'ring-boundary.json').write_text(r);print(r)
