#![allow(dead_code)]
use std::io::{BufWriter,Write};
mod draft;mod first;mod ln;mod exp;mod both;mod float_mode;

trait Effect {
 fn calculate(threshold:f64,knee:f64,peak:f64)->(f64,f64);
}
macro_rules! implementation {($name:ident)=>{
 impl Effect for $name::Compressor {
  fn calculate(threshold:f64,knee:f64,peak:f64)->(f64,f64){
   let p=$name::CompressorParameters{enabled:true,threshold_db:threshold,ratio:20.,attack_ms:0.,release_ms:0.,knee_db:knee,makeup_db:0.,mix:1.};
   let mut effect=Self::new(p,48000.);
   let output=effect.process_sample([peak,peak])[0];
   (effect.diagnostic_reduction(),output)
  }
 }
};}
implementation!(draft);implementation!(first);implementation!(ln);implementation!(exp);implementation!(both);

struct Case {family:&'static str,threshold:f64,knee:f64,peak:f64}
fn main(){
 let knees=[0.,1e-12,1e-20,1e-50,1e-100,1e-200,1e-300,1e-308,6.];
 let mut cases=Vec::new();
 for threshold in [-60.,-48.,-36.,-24.,-18.,-12.,-6.,-3.,0.] {
  for knee in knees {
   let center=10_f64.powf(threshold/20.);
   for lower in [10_f64.powf((threshold-knee*0.5)/20.),((threshold-knee*0.5)*(std::f64::consts::LOG2_10/20.)).exp2()] {
    for peak in [lower.next_down(),lower,lower.next_up(),lower.next_up().next_up(),center,center.next_up()] {
     cases.push(Case{family:"fixed-threshold",threshold,knee,peak});
    }
   }
  }
 }
 for exponent in [-9_i32,-3,-1] {for index in [0_u64,1,2,17,63,127,191,254,255] {
  let midpoint=f64::from_bits((((exponent+1023)as u64)<<52)|(index<<44)|(1<<43));
  for threshold in [20.*midpoint.log10(),(20.*std::f64::consts::LOG10_E)*midpoint.ln()] {
   for threshold in [threshold.next_down(),threshold,threshold.next_up()] {
    for peak in [midpoint.next_down(),midpoint,midpoint.next_up()] {
     for knee in knees {cases.push(Case{family:"mantissa-midpoint",threshold,knee,peak});}
    }
   }
  }
 }}
 for line in include_str!("negative-native-over.csv").lines().skip(1) {
  let fields:Vec<_>=line.split(',').collect();
  let threshold=f64::from_bits(u64::from_str_radix(fields[4],16).unwrap());
  let peak=f64::from_bits(u64::from_str_radix(fields[5],16).unwrap());
  for knee in [1e-12,1e-100,1e-300] {cases.push(Case{family:"native-negative-over",threshold,knee,peak});}
 }
 let mut out=BufWriter::new(std::io::stdout().lock());
 writeln!(out,"flush,case,family,threshold_db,knee_db,peak,variant,reduction_db,output,gain,threshold_bits,knee_bits,peak_bits").unwrap();
 for flush in [false,true] {
  let _mode=float_mode::choose_flush(flush);
  for (id,c) in cases.iter().enumerate(){
   let results=[("draft",draft::Compressor::calculate(c.threshold,c.knee,c.peak)),("first",first::Compressor::calculate(c.threshold,c.knee,c.peak)),("ln",ln::Compressor::calculate(c.threshold,c.knee,c.peak)),("exp",exp::Compressor::calculate(c.threshold,c.knee,c.peak)),("both",both::Compressor::calculate(c.threshold,c.knee,c.peak))];
   for (name,(reduction,output)) in results {
    writeln!(out,"{flush},{id},{},{:.17e},{:.17e},{:.17e},{name},{reduction:.17e},{output:.17e},{:.17e},{:016x},{:016x},{:016x}",c.family,c.threshold,c.knee,c.peak,output/c.peak,c.threshold.to_bits(),c.knee.to_bits(),c.peak.to_bits()).unwrap();
   }
  }
 }
}
