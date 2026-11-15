#[path="before/src/distortion/soft.rs"] mod original;
#[path="after/src/distortion/soft.rs"] mod candidate;
fn main(){
 let vals=[-1e149,-1e100,-1e15,-100.,-16.,-8.,-6.5_f64.next_up(),-6.5,-6.5_f64.next_down(),0.,6.5_f64.next_down(),6.5,6.5_f64.next_up(),8.,16.,100.,1e15,1e100,1e149];
 let mut peak=0.0_f64; let mut worst=[0.;3];let mut count=0;
 for a in vals {for b in vals {for c in vals {if !(a<=b && b<=c){continue;}let g=[a,b,c].map(|x|original::eval(x)[0]);let r=original::second(a,b,c,g[0],g[1],g[2]);let y=candidate::second(a,b,c,g[0],g[1],g[2]);if !r.is_finite() {continue;}assert!(y.is_finite(),"{a} {b} {c}");count+=1;let e=(r-y).abs();if e>peak{peak=e;worst=[a,b,c];}}}}
 println!("count={count}, peak={peak:e}, input={worst:?}");
}