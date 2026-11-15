#[allow(dead_code)] mod reference { include!("reference.rs"); }
#[allow(dead_code)] mod candidate { include!("candidate.rs"); }
fn main() {
let pa=reference::ReverbParameters{enabled:true,decay_seconds:2.,damping_hz:6000.,size:1.,mix:1.};
let pb=candidate::ReverbParameters{enabled:true,decay_seconds:2.,damping_hz:6000.,size:1.,mix:1.};
let mut a=reference::Reverb::new(48000.,pa);let mut b=candidate::Reverb::new(48000.,pb);
let limit:f64=262144.*48000./(3917.*2.);let mut rates=vec![0.,44099.,44100.,48000.,96000.,192000.,384000.,1e9,f64::MAX,f64::INFINITY,f64::NAN];
for factor in [0.125,0.25,0.5,0.75,1.] {let v=limit*factor;for offset in -2_i64..=2{rates.push(f64::from_bits((v.to_bits() as i64+offset) as u64));}}
println!("rate,before_accepted,after_accepted");
for rate in rates {let x=a.prepare(rate);let y=b.prepare(rate);assert_eq!(x,y,"{rate}");println!("{rate},{x},{y}");}
}
