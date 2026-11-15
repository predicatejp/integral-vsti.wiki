#[path="before/soft.rs"] mod original;
#[path="after/soft.rs"] mod candidate;
fn main(){
 let mut seed=1_u64;let mut worst=0.0_f64;let mut worst_input=[0.;3];
 for scale in [0.0001,0.001,0.01,0.05,0.1,0.25,0.5,1.,10.,100.] {
  let mut max=0.0_f64;
  for _ in 0..500000 {
   let mut rnd=||{seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1);(seed>>11) as f64/9007199254740992.0*2.-1.};
   let center=rnd()*16.;let mut v=[center+rnd()*scale,center+rnd()*scale,center+rnd()*scale];v.sort_by(f64::total_cmp);let[a,b,c]=v;
   let (ga,gb,gc)=(original::eval(a)[0],original::eval(b)[0],original::eval(c)[0]);let reference=original::second(a,b,c,ga,gb,gc);
   let after=if c-a<candidate::SMALL_SPAN{candidate::small_second(a,b,c)}else{candidate::second(a,b,c,ga,gb,gc)};
   let error=(reference-after).abs();max=max.max(error);if error>worst{worst=error;worst_input=v;}
  }
  println!("scale={scale},scale_max={max:.18e},max_error={worst:.18e},input={worst_input:?}");
 }
 let mut errors=[0.0_f64;3];
 for i in 0..2000001 {let x=(i as f64/2000000.*2.-1.)*16.;let t=x.tanh();let d=1.-t*t;let [_,_,v,w]=candidate::eval(x);errors[0]=errors[0].max((v-t).abs());errors[1]=errors[1].max((v*w-t*d).abs());errors[2]=errors[2].max((w*(1.-3.*v*v)/30.-d*(1.-3.*t*t)/30.).abs());}
 println!("coefficient_max_errors={errors:?}");
 for x in [1e12,1e200,f64::MAX,-f64::MAX]{let output=candidate::small_second(x,x,x);println!("constant={x},output={output}");assert!(output.is_finite());}
}
