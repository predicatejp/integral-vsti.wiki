#[path="soft-base/mod.rs"] mod original;
#[path="soft-taylor/mod.rs"] mod candidate;
fn main(){
 let mut state=1_u64;let mut worst=0.0_f64;let mut worst_input=[0.;3];
 for scale in [0.0001,0.001,0.01,0.05,0.1,1.,10.,100.]{
 let mut scale_max=0.0_f64;let mut scale_input=[0.;3];
 for _ in 0..500000{ let mut v=[0.;3];state=state.wrapping_mul(6364136223846793005).wrapping_add(1);let center=((state>>11) as f64/9007199254740992.0*2.-1.)*16.;for x in &mut v{state=state.wrapping_mul(6364136223846793005).wrapping_add(1);*x=center+((state>>11) as f64/9007199254740992.0*2.-1.)*scale;}v.sort_by(f64::total_cmp);let[a,b,c]=v;let [ga,_,_,_]=original::eval(a);let[gb,_,_,_]=original::eval(b);let[gc,_,_,_]=original::eval(c);let error=(original::second(a,b,c,ga,gb,gc)-candidate::second(a,b,c,ga,gb,gc)).abs();if error>worst{worst=error;worst_input=v;}if error>scale_max{scale_max=error;scale_input=v;}}
 println!("scale={scale},scale_error={scale_max:.18e},max_error={worst:.18e},input={scale_input:?},worst={worst_input:?}");
 }
}