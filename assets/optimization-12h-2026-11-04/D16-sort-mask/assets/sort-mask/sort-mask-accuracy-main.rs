use std::hint::black_box;
fn next(seed:&mut u64)->u64{*seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1);*seed}
fn random(seed:&mut u64)->f64{(next(seed)>>11)as f64/9007199254740992.0*2.-1.}
fn compare_sort(input:[(f64,f64);3]){let b=before::review_sort(black_box(input));let a=after::review_sort(black_box(input));for i in 0..3{assert_eq!(a[i].0.to_bits(),b[i].0.to_bits(),"field0 i={i} input_bits={:?} before_bits={:?} after_bits={:?}",input.map(|v|[v.0.to_bits(),v.1.to_bits()]),b.map(|v|[v.0.to_bits(),v.1.to_bits()]),a.map(|v|[v.0.to_bits(),v.1.to_bits()]));assert_eq!(a[i].1.to_bits(),b[i].1.to_bits(),"field1 i={i} input_bits={:?} before_bits={:?} after_bits={:?}",input.map(|v|[v.0.to_bits(),v.1.to_bits()]),b.map(|v|[v.0.to_bits(),v.1.to_bits()]),a.map(|v|[v.0.to_bits(),v.1.to_bits()]));}}
fn main(){
 let mut seed=31245;let mut sort_cases=0;
 let values=[0.,-0.,1.,-1.,f64::MIN_POSITIVE,-f64::MIN_POSITIVE,f64::from_bits(1),f64::from_bits(1u64<<63|1),f64::INFINITY,f64::NEG_INFINITY,f64::NAN,f64::from_bits(0x7ff0_0000_0000_0001),f64::from_bits(0xfff8_0000_0000_0123),f64::MAX,f64::MIN];
 for a in values{for b in values{for c in values{compare_sort([(a,f64::from_bits(next(&mut seed))),(b,f64::from_bits(next(&mut seed))),(c,f64::from_bits(next(&mut seed)))]);sort_cases+=1;}}}
 for _ in 0..1000000{compare_sort(std::array::from_fn(|_|(f64::from_bits(next(&mut seed)),f64::from_bits(next(&mut seed)))));sort_cases+=1;}
 let _mode=float_mode::FloatMode::flush_subnormals();let mut n=0_u64;let mut states=0_u64;
 for (bt,at) in [(before::ClipperType::None,after::ClipperType::None),(before::ClipperType::Soft,after::ClipperType::Soft),(before::ClipperType::Hard,after::ClipperType::Hard)]{
  let mut b=before::Distortion::new();let mut a=after::Distortion::new();
  for block in 0..100000 {
   if block%97==0{a.reset();b.reset();}
   let gain=10.0_f64.powf((random(&mut seed)+1.)*1.2);let bp=before::DistortionParameters{clipper:bt,gain,mix:1.};let ap=after::DistortionParameters{clipper:at,gain,mix:1.};
   let len=(block%65)as usize;let mut input=[[0.;2];64];let mut output=[[0.;2];64];let scale=black_box([1e-307,1e-6,0.01,0.4,1.,6.5,16.,1e6,1e100,1e150][block as usize%10]);
   for x in &mut input[..len]{let l=random(&mut seed)*scale;*x=[l,if block%5<3{l}else{random(&mut seed)*scale}];}
   a.process_samples(&input[..len],&mut output[..len],&ap);
   for (x,ao)in input[..len].iter().zip(&output[..len]){let bo=b.process_sample(*x,&bp);for ch in 0..2{assert!(bo[ch].is_finite()&&ao[ch].is_finite());assert_eq!(bo[ch].to_bits(),ao[ch].to_bits(),"block={block}");}n+=1;}
   assert_eq!(a.state_bits(),b.state_bits(),"state block={block}");states+=1;
  }
 }
 println!("sort_cases={sort_cases} stereo_frames={n} state_snapshots={states} all_bit_identical=true");
}
