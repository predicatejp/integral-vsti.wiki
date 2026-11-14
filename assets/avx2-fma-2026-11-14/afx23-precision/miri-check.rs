#![allow(dead_code)]
#[path="../../baseline/src/filter.rs"]mod before;
#[path="../../effects-filter-stereo/src/filter.rs"]mod after;
#[test]
fn packed_stereo_states_preserve_each_channel(){
 let mut a=before::Filter::new();let mut b=after::Filter::new();
 let ta=[before::FilterType::None,before::FilterType::LowPass1,before::FilterType::LowPass2,before::FilterType::HighPass1,before::FilterType::HighPass2,before::FilterType::BandPass1,before::FilterType::BandPass2];
 let tb=[after::FilterType::None,after::FilterType::LowPass1,after::FilterType::LowPass2,after::FilterType::HighPass1,after::FilterType::HighPass2,after::FilterType::BandPass1,after::FilterType::BandPass2];
 for n in 0..128 {let i=(n/8)%7;let x=[[1.,-0.5],[f64::MAX,0.],[0.,f64::MAX],[0.,-0.],[-0.1,0.5],[f64::NAN,0.]][n%6];let rate=[44100.,48000.,0.,96000.][n/11%4];let hz=[20.,20000.,f64::INFINITY,1000.][n/13%4];let q=[0.5,10.,f64::NAN,1.][n/17%4];if n%19==0{a.reset();b.reset();}let x1=a.process_sample(x,ta[i],&before::FilterParameters{cutoff_hz:hz,resonance_q:q},rate);let x2=b.process_sample(x,tb[i],&after::FilterParameters{cutoff_hz:hz,resonance_q:q},rate);assert_eq!(x1.map(f64::to_bits),x2.map(f64::to_bits),"n={n}");}
}
