#[path="soft-base/mod.rs"] mod soft;
fn sorted(x:f64,y:f64,z:f64)->f64 {
 let mut a=[x,y,z];a.sort_by(f64::total_cmp);let [a,b,c]=a;
 soft::second(a,b,c,soft::eval(a)[0],soft::eval(b)[0],soft::eval(c)[0])
}
fn secant(a:f64,b:f64)->f64 {
 let (a,b)=if a<=b{(a,b)}else{(b,a)};let d=b-a;
 if a>=16. {return (a+b)*0.5-16.+15.306852819440067;}
 if b<=-16. {return -(a+b)*0.5-16.+15.306852819440067;}
 if d<0.001 {let v=soft::eval((a+b)*0.5);return v[1]+v[3]*d*d/24.;}
 (soft::eval(b)[0]-soft::eval(a)[0])/d
}
fn main(){let mut seed=1_u64;
 for amplitude in [0.1,1.,10.,100.,1e3,1e4,1e5,1e6,1e9]{let mut errors=[0.0_f64;3];let mut inputs=[[0.;3];3];
 for _ in 0..500000 {let mut rnd=||{seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1);(seed>>11)as f64/9007199254740992.0*2.-1.};let x=rnd()*amplitude;let y=rnd()*amplitude;let z=if rnd()>0.{rnd()*amplitude}else{x+rnd()*0.1};let expected=sorted(x,y,z);let output=2.*(secant(x,y)-secant(y,z))/(x-z);
 for(i,threshold)in [0.05,0.005,0.001].iter().enumerate(){if (x-z).abs()>=*threshold {let err=(expected-output).abs();if err>errors[i]{errors[i]=err;inputs[i]=[x,y,z];}}}
 }
 println!("amplitude={amplitude},max_errors={errors:?},inputs={inputs:?}");}
}
