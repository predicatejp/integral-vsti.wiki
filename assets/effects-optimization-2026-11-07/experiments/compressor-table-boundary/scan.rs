use std::io::{BufWriter,Write};
fn main(){
 let mut out=BufWriter::new(std::io::stdout().lock());
 writeln!(out,"method,threshold_db,peak,over_db,threshold_bits,peak_bits").unwrap();
 for n in 0..=100000 {
  let threshold=-60.+60.*n as f64/100000.;
  for method in ["draft","first"] {
   let lower=if method=="draft"{10_f64.powf(threshold/20.)}else{(threshold*(std::f64::consts::LOG2_10/20.)).exp2()};
   let peak=lower.next_up();
   let over=if method=="draft"{20.*peak.log10()-threshold}else{(20.*std::f64::consts::LOG10_E)*peak.ln()-threshold};
   if over<0. {writeln!(out,"{method},{threshold:.17e},{peak:.17e},{over:.17e},{:016x},{:016x}",threshold.to_bits(),peak.to_bits()).unwrap();}
  }
 }
}
