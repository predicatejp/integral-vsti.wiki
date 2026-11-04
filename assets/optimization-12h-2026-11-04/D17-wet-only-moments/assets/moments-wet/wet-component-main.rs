fn next(seed:&mut u64)->u64{*seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1);*seed}
fn random(seed:&mut u64)->f64{(next(seed)>>11)as f64/9007199254740992.0*2.-1.}
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();let mut seed=781241;let mut b=before::Distortion::new();let mut a=after::Distortion::new();let mut max=0f64;let mut exact=0u64;let mut restored=0u64;let mut previous_valid=[true;2];
 for n in 0..2000000{
  if n%997==0{a.reset();b.reset();}
  let bt=[before::ClipperType::Soft,before::ClipperType::Hard,before::ClipperType::None][n/997%3];let at=[after::ClipperType::Soft,after::ClipperType::Hard,after::ClipperType::None][n/997%3];
  let gain=[1.,4.0_f64.next_down(),4.,4.0_f64.next_up(),3.9810717055349722,4.027170343254591,251.188643150958][n/13%7];let mix=[1.,1.0_f64.next_down(),0.,0.5][n/17%4];
  let scale=[0.09,1e-307,1e-6,0.4,1.,16.,1e6,1e100,1e150][n/31%9];let left=random(&mut seed)*scale;let input=[left,if n/19%3<2{left}else{random(&mut seed)*scale}];
  let bo=b.process_sample(input,&before::DistortionParameters{clipper:bt,gain,mix});let ao=a.process_sample(input,&after::DistortionParameters{clipper:at,gain,mix});
  for ch in 0..2{assert!(bo[ch].is_finite()&&ao[ch].is_finite());max=max.max((bo[ch]-ao[ch]).abs());if bt!=before::ClipperType::Soft||mix!=1.||gain>4.{assert_eq!(ao[ch].to_bits(),bo[ch].to_bits());exact+=1;}else{assert!((bo[ch]-ao[ch]).abs()<1.5e-6);}}
  let sb=b.state_bits();let sa=a.state_bits();assert_eq!(sa[..4],sb[..4]);let valid=a.validity();for ch in 0..2{if valid[ch]{assert_eq!(sa[4+ch],sb[4+ch]);assert_eq!(sa[6+ch],sb[6+ch]);if !previous_valid[ch]{restored+=1;}}}previous_valid=valid;
 }
 println!("frames=2000000 exact_channel_samples={exact} restored_histories={restored} maximum_raw_wet_error={max:e}");
}
