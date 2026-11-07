from pathlib import Path
import subprocess,json
D=Path(__file__).resolve().parent
s='#![allow(dead_code)]\n'+(D/'both/compressor.rs').read_text()
s+='''
fn main() {
 let mut ln_error=0.0_f64;let mut count=0_u64;
 for exponent in -12_i32..=1023 { for index in 0_u64..256 { for remainder in [0,1,1_u64<<42,1_u64<<43,3_u64<<42,(1_u64<<44)-1] {
  let bits=(((exponent+1023) as u64)<<52)|(index<<44)|remainder;
  let x=f64::from_bits(bits);assert!(x.is_finite()&&x>0.0);
  ln_error=ln_error.max((table_ln(x)-x.ln()).abs());count+=1;
 }}}
 let mut exp_relative=0.0_f64;let mut finite=true;
 for i in 0..=1_000_000 {
  let x=i as f64*0.001;
  let exact=(-x).exp2();let value=table_attenuation(x);
  exp_relative=exp_relative.max((value/exact-1.0).abs());finite &=value.is_finite()&&value>0.0&&value<=1.0;
 }
 assert!(ln_error<1.91e-6 && exp_relative<9.2e-7 && finite);
 assert_eq!(table_attenuation(0.0),1.0);
 let max_domain=(20.0*f64::MAX.log10()+60.0)*0.95*(std::f64::consts::LOG2_10/20.0);
 assert!(max_domain<1000.0);
 println!("{{\\"ln_grid\\":{count},\\"ln_max_absolute\\":{ln_error:.16e},\\"exp_grid\\":1000001,\\"exp_max_relative\\":{exp_relative:.16e},\\"largest_valid_reduction_exp2_argument\\":{max_domain},\\"finite_positive_at_most_one\\":{finite}}}");
}
'''
(D/'numeric.rs').write_text(s)
subprocess.run(['rustc','--edition=2024','-D','warnings','-C','opt-level=3',str(D/'numeric.rs'),'-o',str(D/'numeric')],check=True)
a=subprocess.check_output([str(D/'numeric')],text=True);(D/'numeric.json').write_text(a);print(a)
