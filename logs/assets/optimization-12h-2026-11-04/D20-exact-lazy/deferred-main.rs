use std::hint::black_box;
fn next(seed:&mut u64)->u64{*seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1);*seed}
fn random(seed:&mut u64)->f64{(next(seed)>>11)as f64/9007199254740992.0*2.-1.}
fn compare(a:[f64;2],b:[f64;2],max:&mut f64,bits:&mut u64){for ch in 0..2{assert!(a[ch].is_finite()&&b[ch].is_finite(),"{a:?} {b:?}");*max=max.max((a[ch]-b[ch]).abs());*bits+=u64::from(a[ch].to_bits()!=b[ch].to_bits());}}
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();let mut seed=31245;let mut frames=0_u64;let mut states=0_u64;let mut max=0_f64;let mut bits=0_u64;let mut boundaries=0_u64;
 for (bt,at) in [(before::ClipperType::None,after::ClipperType::None),(before::ClipperType::Soft,after::ClipperType::Soft),(before::ClipperType::Hard,after::ClipperType::Hard)]{
  let mut b=before::Distortion::new();let mut a=after::Distortion::new();
  for block in 0..100000 {
   if block%97==0{a.reset();b.reset();}
   let gain=10.0_f64.powf((random(&mut seed)+1.)*1.2);let bp=before::DistortionParameters{clipper:bt,gain,mix:1.};let ap=after::DistortionParameters{clipper:at,gain,mix:1.};
   let len=(block%65)as usize;let mut input=[[0.;2];64];let mut output=[[0.;2];64];let scale=black_box([1e-307,1e-6,0.01,0.4,1.,6.5,16.,1e6,1e100,1e150][block as usize%10]);
   for x in &mut input[..len]{let l=random(&mut seed)*scale;*x=[l,if block%5<3{l}else{random(&mut seed)*scale}];}
   if block%2==0{a.process_samples(&input[..len],&mut output[..len],&ap);}else{for(x,y)in input[..len].iter().zip(&mut output[..len]){*y=a.process_sample(*x,&ap);}}
   for(x,ao)in input[..len].iter().zip(&output[..len]){let bo=b.process_sample(*x,&bp);compare(*ao,bo,&mut max,&mut bits);frames+=1;}
   assert_eq!(a.review_state(),b.review_state(),"state block={block}, {bt:?}");states+=1;
  }
 }
 let bp=before::DistortionParameters{clipper:before::ClipperType::Soft,gain:1.,mix:1.};let ap=after::DistortionParameters{clipper:after::ClipperType::Soft,gain:1.,mix:1.};
 for sign in [-1.,1.] { for center in (0..=1024).map(|i|i as f64/64.).chain([0.4,0.4_f64.next_up(),0.4_f64.next_down()]) {
  let v=[center.next_down()*sign,center*sign,center.next_up()*sign];
  for i in 0..3{for j in 0..3{for k in 0..3{
   let mut b=before::Distortion::new();let mut a=after::Distortion::new();
   for x in [v[i],v[j],v[k],v[k],v[k],1.,-1.,16.,-16.,0.,-0.] {let input=[black_box(x),black_box(-x)];compare(a.process_sample(input,&ap),b.process_sample(input,&bp),&mut max,&mut bits);assert_eq!(a.review_state(),b.review_state());frames+=1;boundaries+=1;}
  }}}
 }}
 println!("{{\"stereo_frames\":{frames},\"stream_state_snapshots\":{states},\"boundary_frames\":{boundaries},\"maximum_absolute_error\":{max},\"different_channel_bits\":{bits},\"reconstructed_f2_and_input_history_bit_identical\":true}}");
}
