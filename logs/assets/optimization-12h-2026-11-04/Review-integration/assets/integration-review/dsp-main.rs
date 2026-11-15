fn random(seed:&mut u64)->u64{*seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);*seed}
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();let mut frames=0_u64;let mut max=0.0_f64;let mut signed_zero=0_u64;
 for test in 0..12 {
  let mut seed=749129+test;let mut a=synth::Synthesizer::new();let mut p=parameters::sine_preset();p[8]=parameters::to_normalized(8,8.);p[29]=parameters::to_normalized(29,83.);p[30]=parameters::to_normalized(30,121.);a.set_parameters(p);let mut b=a.clone();
  for step in 0..6000 {
   if step%31==0 {let rate=[44100.,44100.5,48000.,48000.25,96000.,192000.,1e10][(random(&mut seed)%7)as usize];a.set_sample_rate(rate);b.set_sample_rate(rate);}
   for _ in 0..(random(&mut seed)%4){let i=(random(&mut seed)%parameters::COUNT as u64)as usize;let value=match random(&mut seed)%5 {0=>0.,1=>1.,_=>((random(&mut seed)>>11)as f64)/9007199254740992.};p[i]=parameters::canonical(i,value);}
   a.set_parameters(p);b.set_parameters(p);
   for _ in 0..(random(&mut seed)%5){
    let id=match random(&mut seed)%5{0=>-1,_=>(random(&mut seed)%48)as i32};let channel=(random(&mut seed)%4)as i16;let pitch=(random(&mut seed)%128)as i16;let note=Note{id,channel,pitch};
    match random(&mut seed)%8 {
     0=>{a.stop();b.stop();},
     1..=4=>{let velocity=match random(&mut seed)%13{0=>f32::NAN,1=>-1.,2=>2.,_=>((random(&mut seed)%1000)as f32)/999.};let tuning=match random(&mut seed)%100{0=>f32::INFINITY,1=>f32::NAN,2=>f32::MAX,3=>f32::MIN,_=>((random(&mut seed)%24001)as f32-12000.)/100.};assert_eq!(a.note_on(note,tuning,velocity),b.note_on(note,tuning,velocity));},
     _=>{a.note_off(note);b.note_off(note);}
    }
   }
   let len=[0,1,2,3,7,15,31,32,33,63,64,65,127,128,129,256][(random(&mut seed)%16)as usize];let mut output=[[f64::NAN;2];256];b.generate_samples(&mut output[..len]);
   for(index,out)in output[..len].iter().enumerate(){let expected=a.generate_sample();for ch in 0..2{assert!(out[ch].is_finite()&&expected[ch].is_finite(),"nonfinite test={test} step={step} index={index}: {out:?} {expected:?}");let error=(out[ch]-expected[ch]).abs();max=max.max(error);if out[ch].to_bits()!=expected[ch].to_bits(){if error==0.{signed_zero+=1;}else{panic!("mismatch test={test} step={step} length={len} index={index} ch={ch}: expected={} actual={} error={} parameters={p:?}",expected[ch],out[ch],error);}}}frames+=1;}
   assert_eq!(a.active_voice_count(),b.active_voice_count(),"voices test={test} step={step}");
  }
  println!("test={test} frames={frames} max_error={max:e} signed_zero={signed_zero}");
 }
}
